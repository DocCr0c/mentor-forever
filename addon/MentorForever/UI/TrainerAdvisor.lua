-- Mentor Forever: trainer advisor.
-- While the trainer window is open (class or pet trainer), Mentor marks every ability per the active guide:
-- green learn, orange catch up, silver optional, red skip, gold learned, grey not available yet.
-- Blizzard's window is only added to (hooksecurefunc), never replaced. In combat the advisor does nothing.
local _, ns = ...
local L, Util, Game = ns.L, ns.Util, ns.Game

local Advisor = {}
ns.TrainerAdvisor = Advisor

-- Status -> border (Media/Frames), icon (Media/Icons) and text
Advisor.STATUS = {
  learn = { frame = "empfohlen", icon = "status-lernen", text = "STATUS_LEARN", color = "ff40c040" },
  catchup = { frame = "nachholen", icon = "status-nachholen", text = "STATUS_CATCHUP", color = "ffff9020" },
  optional = { frame = "optional", icon = "status-optional", text = "STATUS_OPTIONAL", color = "ffc0c8d0" },
  skip = { frame = "ueberspringen", icon = "status-ueberspringen", text = "STATUS_SKIP", color = "ffe04040" },
  learned = { frame = "gelernt", icon = "status-erledigt", text = "STATUS_LEARNED", color = "ffffd100" },
  locked = { frame = "gesperrt", icon = nil, text = "STATUS_UNAVAILABLE", color = "ff9d9d9d" },
}
-- Order for summary and purchase
Advisor.SUMMARY = { "learn", "catchup", "optional", "skip" }

-- Logic testable without the game --------------------------------------------

-- Index of a guide: spell ID -> { item, level, id }. If a spell appears more than once, the first level wins.
-- field: "trainer" (class trainer, default) or "petAbilities" (pet trainer).
function Advisor.BuildIndex(g, field)
  local byId, levels = {}, {}
  for _, lv in ipairs(g and g[field or "trainer"] or {}) do
    if type(lv.level) == "number" then
      levels[#levels + 1] = lv.level
      for _, it in ipairs(lv.items or {}) do
        for _, id in ipairs(it.spells or {}) do
          if not byId[id] then byId[id] = { item = it, level = lv.level, id = id } end
        end
      end
    end
  end
  table.sort(levels)
  return { byId = byId, levels = levels }
end

-- Last trainer level of the guide already reached at this level (nil if none).
function Advisor.DueLevel(index, level)
  local due
  for _, lv in ipairs(index.levels) do
    if lv <= level then due = lv else break end
  end
  return due
end

-- Status of an ability at the trainer.
-- entry: match from BuildIndex or nil (guide says nothing). serviceType: "available", "unavailable", "used".
-- Returns a key from Advisor.STATUS or nil (no marker).
-- petBlocked: pet ability the summoned pet is still too young for; then locked even if the game
-- offers it (so "Learn recommended" buys nothing that cannot be taught yet).
function Advisor.Classify(entry, serviceType, dueLevel, petBlocked)
  if not entry then return nil end
  local what = entry.item["do"]
  if what == "info" then return nil end
  if serviceType == "used" then return "learned" end
  if what == "skip" then return "skip" end
  if serviceType == "unavailable" or petBlocked then return "locked" end
  if what == "optional" then return "optional" end
  if what == "learn" then
    if dueLevel and entry.level < dueLevel then return "catchup" end
    return "learn"
  end
  return nil
end

-- What "Learn recommended" buys: all available learn/catchup, oldest guide level first, while the budget lasts.
-- services: list { index, status, level, cost }. Returns (selection, missing amount).
function Advisor.PickPurchases(services, budget)
  local wanted = {}
  for _, s in ipairs(services) do
    if s.status == "learn" or s.status == "catchup" then wanted[#wanted + 1] = s end
  end
  table.sort(wanted, function(a, b)
    if a.level ~= b.level then return a.level < b.level end
    return a.index < b.index
  end)
  local picked, spent, missing = {}, 0, 0
  for _, s in ipairs(wanted) do
    local cost = s.cost or 0
    if spent + cost <= budget then
      picked[#picked + 1] = s
      spent = spent + cost
    else
      missing = missing + cost
    end
  end
  if missing > 0 then missing = spent + missing - budget end
  return picked, missing, spent
end

-- Game access ------------------------------------------------------------------

-- Midnight restriction: in combat values can be "secret". Mentor treats such values as "unknown".
local function plain(v)
  if v ~= nil and issecretvalue and issecretvalue(v) then return nil end
  return v
end

local function enabled()
  return not (MentorForeverDB and MentorForeverDB.trainerAdvisor == false)
end

local function trainerType()
  if C_Trainer and C_Trainer.GetTrainerType and Enum and Enum.TrainerType then
    local ok, t = pcall(C_Trainer.GetTrainerType)
    if ok then
      t = plain(t)
      if t == Enum.TrainerType.Pet then return "pet" end
      if t == Enum.TrainerType.Tradeskills then return "profession" end
      return "class"
    end
  end
  if IsTradeskillTrainer and IsTradeskillTrainer() then return "profession" end
  return "class"
end

-- Indexes of the active guide, rebuilt when the guide changes.
-- Two kinds of windows show pet abilities:
--  * Beast Training (Enum.TrainerType.Pet): the hunter teaches the pet an ability, cost in the pet's
--    training points. "Learned" here means: the pet knows it.
--  * Pet trainer NPC (a normal trainer in Forever, cost in money): the hunter buys the ability so it can
--    be taught afterwards. "Learned" here means: the hunter has bought it.
-- That is why at a normal trainer Mentor first looks in the guide's trainer list (trainer), then in petAbilities.
local caches = {}
local function indexFor(field)
  local g = ns.activeGuide
  if not g then return nil end
  local c = caches[field] or {}
  caches[field] = c
  if c.guide ~= g then
    c.guide = g
    c.index = Advisor.BuildIndex(g, field)
    c.byName = nil
  end
  return c.index, c
end

-- Fallback without spell ID: name and rank as in the trainer window ("Arcane Shot", "Rank 2").
local function nameKey(name, rank)
  return Game.NormName(name) .. "|" .. tostring(rank or ""):gsub("%D", "")
end
Advisor.NameKey = nameKey

local function byName(index, c)
  local now = GetTime and GetTime() or 0
  -- If names are still missing (the game loads them later), rebuild at most once per second.
  if c.byName and (c.byNameComplete or now - (c.byNameTime or 0) < 1) then return c.byName end
  c.byNameTime = now
  local map, complete = {}, true
  for id, entry in pairs(index.byId) do
    local name = Game.SpellName(id)
    if name then map[nameKey(name, Game.SpellRank(id))] = entry else complete = false end
  end
  c.byName, c.byNameComplete = map, complete
  return map
end

-- Finds an entry in a field's index: first by spell ID, then by name and rank.
local function lookup(field, id, name, rank)
  local index, c = indexFor(field)
  if not index then return nil end
  local entry = id and index.byId[id]
  if not entry and name then entry = byName(index, c)[nameKey(name, rank)] end
  return entry, index
end
Advisor.Lookup = lookup

-- "Great Stamina (Rank 1)" -> "Great Stamina", "1". Without a rank only the name.
function Advisor.SplitRank(text)
  if type(text) ~= "string" then return nil end
  local name, rank = text:match("^(.-)%s*%((.-)%)%s*$")
  if name and rank and rank:match("%d") then return name, rank end
  return text, nil
end

-- Spell ID of an ability at the trainer, from the game's tooltip data.
local function serviceSpellID(index)
  if not (C_TooltipInfo and C_TooltipInfo.GetTrainerService) then return nil end
  local ok, data = pcall(C_TooltipInfo.GetTrainerService, index)
  if not ok or type(data) ~= "table" then return nil end
  local id = plain(data.id)
  if type(id) ~= "number" then return nil end
  local spellType = Enum and Enum.TooltipDataType and Enum.TooltipDataType.Spell
  local kind = plain(data.type)
  if spellType and kind ~= nil and kind ~= spellType then return nil end
  return id
end

-- Met requirements of a pet ability ("Requires: Great Stamina (Rank 1)" in white): then this rank
-- is already learned, even if the game hides it in the list. remember: Game.RememberPetBought at the
-- pet trainer, Game.RememberPetAbility in Beast Training.
local function rememberPetRequirements(index, remember)
  if not (GetTrainerServiceNumAbilityReq and GetTrainerServiceAbilityReq) then return end
  local ok, n = pcall(GetTrainerServiceNumAbilityReq, index)
  n = ok and tonumber(plain(n)) or 0
  for i = 1, n do
    local okr, ability, has = pcall(GetTrainerServiceAbilityReq, index, i)
    ability, has = okr and plain(ability), okr and plain(has)
    if ability and has then
      local name, rank = Advisor.SplitRank(ability)
      local entry = lookup("petAbilities", nil, name, rank)
      if entry then remember(entry.id) end
    end
  end
end

-- Everything the advisor knows about an ability at the trainer, or nil.
-- pet: true if the entry comes from petAbilities; shop: true at the pet trainer NPC (cost in money).
function Advisor.Service(index)
  if not ns.activeGuide or not GetTrainerServiceInfo then return nil end
  local ok, name, serviceType, _, _, subText = pcall(GetTrainerServiceInfo, index)
  if not ok then return nil end
  name, serviceType, subText = plain(name), plain(serviceType), plain(subText)
  if not name or not serviceType then return nil end
  local id = serviceSpellID(index)
  local kind = trainerType()
  local entry, gi, pet, shop
  if kind == "pet" then
    entry, gi = lookup("petAbilities", id, name, subText)
    pet = true
  else
    entry, gi = lookup("trainer", id, name, subText)
    if not entry and Game.Class() == "HUNTER" then
      entry, gi = lookup("petAbilities", id, name, subText)
      pet, shop = entry ~= nil, entry ~= nil
    end
  end
  if not entry then return nil end
  -- Due depends on the player's level (guide levels are player levels). Pet abilities also
  -- need the pet level from the data module; if the summoned pet is too young, they stay locked.
  local petNeed, petHave
  if pet then
    petNeed, petHave = Game.PetAbilityLevel(entry.id), Game.PetLevel()
    if not (petNeed and petHave and petNeed > petHave) then petNeed, petHave = nil, nil end
  end
  local status = Advisor.Classify(entry, serviceType, Advisor.DueLevel(gi, Game.Level()), petNeed ~= nil)
  -- Mentor remembers what the game shows as learned for the task list (the game does not reliably say otherwise).
  if serviceType == "used" and kind == "pet" then Game.RememberPetAbility(entry.id) end
  if serviceType == "used" and shop then Game.RememberPetBought(entry.id) end
  if shop then rememberPetRequirements(index, Game.RememberPetBought)
  elseif kind == "pet" then rememberPetRequirements(index, Game.RememberPetAbility) end
  local cost = 0
  if GetTrainerServiceCost then
    local okc, c = pcall(GetTrainerServiceCost, index)
    cost = okc and tonumber(plain(c)) or 0
  end
  return { index = index, name = name, spellID = id, serviceType = serviceType, status = status,
    level = entry.level, item = entry.item, cost = cost, pet = pet, shop = shop, petNeed = petNeed, petHave = petHave }
end

-- All abilities in the trainer's current list (as filtered), only those the guide says something about.
-- How many entries the trainer window lists (with its current filter), recognised or not.
function Advisor.NumListed()
  return GetNumTrainerServices and tonumber(plain(GetNumTrainerServices())) or 0
end

function Advisor.Services()
  local out = {}
  if not GetNumTrainerServices then return out end
  local n = tonumber(plain(GetNumTrainerServices())) or 0
  for i = 1, n do
    local s = Advisor.Service(i)
    if s then out[#out + 1] = s end
  end
  return out
end

-- Remembers the price of every spell the trainer shows (money trainers only, not Beast Training with its
-- training points). Feeds the gold preview (Core/Switch.lua): no data file has trainer prices.
function Advisor.RecordPrices()
  if trainerType() == "pet" or not (GetNumTrainerServices and GetTrainerServiceCost) then return 0 end
  local n, count = tonumber(plain(GetNumTrainerServices())) or 0, 0
  for i = 1, n do
    local id = serviceSpellID(i)
    local ok, c = pcall(GetTrainerServiceCost, i)
    c = ok and tonumber(plain(c)) or nil
    if id and c and c > 0 then ns.Switch.RememberPrice(id, c); count = count + 1 end
  end
  return count
end

-- Is this a pet trainer NPC (pet abilities for money)? For the remembered trainer locations.
function Advisor.IsPetShop()
  for _, svc in ipairs(Advisor.Services()) do if svc.shop then return true end end
  return false
end

-- Beast Training (the pet's window, no NPC)?
function Advisor.IsBeastTraining() return trainerType() == "pet" end

-- For /mentor debug: trainer type and how many entries Mentor recognised.
function Advisor.DebugLine()
  if not (ClassTrainerFrame and ClassTrainerFrame:IsShown()) then return "-" end
  local n, pet = 0, 0
  for _, svc in ipairs(Advisor.Services()) do n = n + 1; if svc.pet then pet = pet + 1 end end
  local total = GetNumTrainerServices and tonumber(plain(GetNumTrainerServices())) or 0
  return ("%s, %d/%d recognised, %d of them pet abilities"):format(trainerType(), n, total, pet)
end

local function active()
  if not enabled() or Game.InCombat() then return false end
  if not ns.activeGuide then return false end
  return trainerType() ~= "profession"
end

-- Marker on a row of the trainer window ---------------------------------------------

local function colored(status)
  local st = Advisor.STATUS[status]
  return "|c" .. st.color .. L[st.text] .. "|r"
end

-- What the guide plans for an ability, whether or not it is locked right now (for locked rows).
local function plannedStatus(svc)
  local what = svc.item and svc.item["do"]
  if what == "learn" then return "learn" end
  if what == "optional" then return "optional" end
  if what == "skip" then return "skip" end
  return nil
end
Advisor.PlannedStatus = plannedStatus

local function rgb(hex)
  return tonumber(hex:sub(3, 4), 16) / 255, tonumber(hex:sub(5, 6), 16) / 255, tonumber(hex:sub(7, 8), 16) / 255
end

-- Short status after the row: "Learn · Level 12", for locked rows the planned status.
function Advisor.StatusWord(svc)
  if not svc or not svc.status then return nil end
  local key = svc.status
  if key == "locked" then key = plannedStatus(svc) end
  if not key then return nil end
  local st = Advisor.STATUS[key]
  local word = L[st.text]
  if key == "learn" or key == "catchup" or key == "optional" or svc.status == "locked" then
    word = word .. " · " .. L.TRAINER_LEVEL_SHORT:format(svc.level)
  end
  return "|c" .. st.color .. word .. "|r", key
end

-- Marker per row: border, coloured glow (easy to see on Forever's dark window) and a small
-- status icon at the top left corner of the spell icon. The status word with level is in the tooltip; as text in
-- the row it covered "Requires: …" (playtest). Kept in a table of our own instead of fields on Blizzard's buttons
-- so none of it touches foreign values.
local marks = setmetatable({}, { __mode = "k" })
function Advisor.Mark(button) return marks[button] and marks[button].frame end
function Advisor.Badge(button) return marks[button] and marks[button].badge end

local function hideMark(mark)
  if not mark then return end
  mark.frame:Hide(); mark.glow:Hide(); mark.badge:Hide()
end

local function decorate(button)
  if type(button) ~= "table" then return end
  local mark = marks[button]
  local index = button.GetID and button:GetID()
  local svc = active() and index and index > 0 and Advisor.Service(index) or nil
  local locked = svc and svc.status == "locked"
  local key = svc and svc.status
  if locked then key = plannedStatus(svc) end
  local st = key and Advisor.STATUS[key]
  local path = st and ns.Media("frame", st.frame)
  if not path then hideMark(mark); return end
  if not mark then
    mark = {
      frame = button:CreateTexture(nil, "OVERLAY", nil, 7),
      glow = button:CreateTexture(nil, "OVERLAY", nil, 6),
      badge = button:CreateTexture(nil, "OVERLAY", nil, 7),
    }
    mark.glow:SetBlendMode("ADD")
    marks[button] = mark
  end
  local icon = type(button.icon) == "table" and button.icon or nil
  local size = (icon and icon:GetWidth() or 36) * 2 -- border canvas is twice the size of the icon
  for _, tex in ipairs({ mark.frame, mark.glow }) do
    tex:SetSize(size, size)
    tex:ClearAllPoints()
    tex:SetPoint("CENTER", icon or button, "CENTER", 0, 0)
  end
  mark.frame:SetTexture(path)
  mark.frame:SetAlpha(locked and 0.6 or 1)
  mark.frame:Show()
  local glow = ns.Media("glow", "schein")
  if glow then
    mark.glow:SetTexture(glow)
    mark.glow:SetVertexColor(rgb(st.color))
    mark.glow:SetAlpha(locked and 0.35 or 0.9)
    mark.glow:Show()
  else
    mark.glow:Hide()
  end
  local badge = st.icon and ns.Media("iconSmall", st.icon)
  mark.badge:ClearAllPoints()
  mark.badge:SetSize(16, 16)
  mark.badge:SetPoint("CENTER", icon or button, "TOPLEFT", 2, -2)
  if badge then mark.badge:SetTexture(badge) end
  mark.badge:SetAlpha(locked and 0.6 or 1)
  mark.badge:SetShown(badge ~= nil)
end
Advisor.Decorate = decorate

-- Line in the ability's tooltip: what the guide wants, in one sentence, plus the note from the guide.
function Advisor.TooltipLine(svc)
  local s = svc.status
  if s == "learn" then return L.TRAINER_TIP_LEARN:format(svc.level) end
  if s == "catchup" then return L.TRAINER_TIP_CATCHUP:format(svc.level) end
  if s == "optional" then return L.TRAINER_TIP_OPTIONAL:format(svc.level) end
  if s == "skip" then return L.TRAINER_TIP_SKIP end
  if s == "learned" then return L.TRAINER_TIP_LEARNED end
  if s == "locked" then
    if svc.petNeed and svc.petHave then return L.PET_WAIT_LEVEL:format(svc.petNeed, svc.petHave) end
    local planned = plannedStatus(svc)
    if planned == "skip" then return L.TRAINER_TIP_SKIP end
    if planned then return L.TRAINER_TIP_LOCKED:format(L[Advisor.STATUS[planned].text], svc.level) end
  end
  return nil
end

local function addTooltip(tooltip, index)
  if not active() or not tooltip or not index then return end
  local svc = Advisor.Service(index)
  if not svc then return end
  tooltip:AddLine(" ")
  local word = Advisor.StatusWord(svc)
  if word then
    tooltip:AddLine(L.ADDON_NAME .. ": " .. word)
  else
    tooltip:AddLine(L.ADDON_NAME, 1, 0.82, 0)
  end
  local line = Advisor.TooltipLine(svc)
  if line then tooltip:AddLine(line, 1, 1, 1, true) end
  local note = svc.item.note and Util.Text(svc.item.note) or ""
  if note ~= "" then tooltip:AddLine(note, 0.8, 0.8, 0.8, true) end
  tooltip:Show()
end
Advisor.AddTooltip = addTooltip

-- Summary at the top and "Learn recommended" button at the bottom -----------------------

local ui

local function budget()
  if trainerType() == "pet" then
    if C_PetInfo and C_PetInfo.GetPetTrainingPoints then
      local ok, total, used = pcall(C_PetInfo.GetPetTrainingPoints)
      if ok then return math.max((tonumber(plain(total)) or 0) - (tonumber(plain(used)) or 0), 0) end
    end
    return 0
  end
  return tonumber(plain(GetMoney and GetMoney())) or 0
end

local function formatCost(amount)
  if trainerType() == "pet" then return L.TRAINER_POINTS_AMOUNT:format(amount) end
  if C_CurrencyInfo and C_CurrencyInfo.GetCoinTextureString then return C_CurrencyInfo.GetCoinTextureString(amount) end
  return tostring(amount)
end

-- Missing amount for the message: money as coins, training points as a number.
local function missingText(amount)
  if trainerType() == "pet" then return tostring(amount) end
  return formatCost(amount)
end

local function notEnough()
  return trainerType() == "pet" and L.TRAINER_NOT_ENOUGH_POINTS or L.TRAINER_NOT_ENOUGH_MONEY
end

local function counts(services)
  local c = {}
  for _, s in ipairs(services) do
    if s.serviceType == "available" and s.status then c[s.status] = (c[s.status] or 0) + 1 end
  end
  return c
end

local function summaryTooltip(owner)
  local services = Advisor.Services()
  local c = counts(services)
  GameTooltip:SetOwner(owner, "ANCHOR_BOTTOMRIGHT")
  GameTooltip:SetText(L.ADDON_NAME, 1, 0.82, 0)
  local any = false
  for _, key in ipairs(Advisor.SUMMARY) do
    if (c[key] or 0) > 0 then
      any = true
      GameTooltip:AddDoubleLine(colored(key), tostring(c[key]), 1, 1, 1, 1, 1, 1)
    end
  end
  if not any then GameTooltip:AddLine(L.TRAINER_NOTHING, 1, 1, 1, true) end
  GameTooltip:Show()
end

local function buttonTooltip(owner)
  local services = Advisor.Services()
  local picked, missing, spent = Advisor.PickPurchases(services, budget())
  GameTooltip:SetOwner(owner, "ANCHOR_TOP")
  GameTooltip:SetText(L.BTN_LEARN_RECOMMENDED, 1, 0.82, 0)
  GameTooltip:AddLine(L.TRAINER_LEARN_RECOMMENDED_HINT, 1, 1, 1, true)
  if #picked == 0 and missing == 0 then
    local c = counts(services)
    GameTooltip:AddLine((c.optional or 0) > 0 and L.TRAINER_ONLY_OPTIONAL or L.TRAINER_NOTHING, 0.7, 0.7, 0.7, true)
  else
    GameTooltip:AddLine(" ")
    for _, s in ipairs(picked) do GameTooltip:AddLine(s.name, 1, 1, 1) end
    if spent > 0 then GameTooltip:AddDoubleLine(L.TRAINER_COST, formatCost(spent), 1, 0.82, 0, 1, 1, 1) end
    if missing > 0 then GameTooltip:AddLine(notEnough():format(missingText(missing)), 1, 0.3, 0.3, true) end
  end
  GameTooltip:Show()
end

-- Buys the selection in one click. Back to front so the indexes of the remaining entries do not shift.
function Advisor.LearnRecommended()
  if not active() then return end
  local picked, missing = Advisor.PickPurchases(Advisor.Services(), budget())
  if #picked == 0 then
    if missing > 0 then
      Util.Print(notEnough(), missingText(missing))
    else
      Util.Print(L.TRAINER_NOTHING)
    end
    return
  end
  table.sort(picked, function(a, b) return a.index > b.index end)
  local names = {}
  for _, s in ipairs(picked) do
    if BuyTrainerService then pcall(BuyTrainerService, s.index) end
    table.insert(names, 1, s.name)
  end
  Util.Print(L.TRAINER_BUYING, table.concat(names, ", "))
  if missing > 0 then Util.Print(notEnough(), missingText(missing)) end
end

local function createUI()
  local frame = ClassTrainerFrame
  if ui or not frame then return ui end
  ui = {}

  -- Summary: small status icons with counts, left of the filter. Words are in the tooltip.
  local sum = CreateFrame("Frame", nil, frame)
  sum:SetSize(150, 18)
  sum:SetPoint("TOPLEFT", frame, "TOPLEFT", 64, -37)
  sum:EnableMouse(true)
  sum:SetScript("OnEnter", summaryTooltip)
  sum:SetScript("OnLeave", function() GameTooltip:Hide() end)
  sum.parts = {}
  for i, key in ipairs(Advisor.SUMMARY) do
    local icon = sum:CreateTexture(nil, "ARTWORK")
    icon:SetSize(16, 16)
    icon:SetTexture(ns.Media("iconSmall", Advisor.STATUS[key].icon))
    local num = sum:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
    num:SetPoint("LEFT", icon, "RIGHT", 2, 0)
    sum.parts[i] = { key = key, icon = icon, num = num }
  end
  ui.summary = sum

  -- Button left of "Train", in the style of the Mentor icons
  local btn = CreateFrame("Button", nil, frame)
  btn:SetSize(22, 22)
  btn:SetPoint("RIGHT", frame.TrainButton or ClassTrainerTrainButton, "LEFT", -6, 0)
  btn.symbol = btn:CreateTexture(nil, "ARTWORK")
  btn.symbol:SetAllPoints()
  btn.symbol:SetTexture(ns.Media("icon", "empfohlenes-lernen"))
  btn:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
  btn:SetScript("OnEnter", buttonTooltip)
  btn:SetScript("OnLeave", function() GameTooltip:Hide() end)
  btn:SetScript("OnClick", function(self)
    Advisor.LearnRecommended()
    if GameTooltip:IsOwned(self) then
      C_Timer.After(0.3, function() if self:IsMouseOver() then buttonTooltip(self) end end)
    end
  end)
  ui.button = btn
  return ui
end

-- Match summary and button to the state of the list.
function Advisor.UpdateFrame()
  if not ClassTrainerFrame then return end
  createUI()
  if not ui then return end
  local services = active() and Advisor.Services() or {}
  local c = counts(services)
  local x, shown = 0, false
  for _, p in ipairs(ui.summary.parts) do
    local n = c[p.key] or 0
    if n > 0 then
      p.icon:ClearAllPoints()
      p.icon:SetPoint("LEFT", ui.summary, "LEFT", x, 0)
      p.num:SetText(n)
      p.icon:Show(); p.num:Show()
      x = x + 16 + 2 + (p.num:GetStringWidth() or 8) + 8
      shown = true
    else
      p.icon:Hide(); p.num:Hide()
    end
  end
  -- At profession trainers Blizzard's progress bar is there; the advisor is off then anyway.
  local statusBar = ClassTrainerStatusBar and ClassTrainerStatusBar:IsShown()
  ui.summary:SetShown(shown and not statusBar)
  ui.button:SetShown(#services > 0)
  local picked = Advisor.PickPurchases(services, budget())
  ui.button:SetEnabled(#picked > 0)
  ui.button.symbol:SetDesaturated(#picked == 0)
  if ns.Modules then ns.Modules.TrainerWindow() end
end

-- Re-mark all visible rows (after a guide change or setting).
function Advisor.Refresh()
  local frame = ClassTrainerFrame
  if not frame or not frame:IsShown() then return end
  if type(frame.ScrollBox) == "table" and frame.ScrollBox.ForEachFrame then
    pcall(frame.ScrollBox.ForEachFrame, frame.ScrollBox, function(button) decorate(button) end)
  end
  decorate(frame.skillStepButton)
  Advisor.UpdateFrame()
end

-- Hook into Blizzard's trainer window once it has loaded -----------------------------

local hooked
local function hook()
  if hooked or not ClassTrainerFrame_InitServiceButton then return end
  hooked = true
  hooksecurefunc("ClassTrainerFrame_InitServiceButton", function(button) decorate(button) end)
  if GameTooltip and GameTooltip.SetTrainerService then
    hooksecurefunc(GameTooltip, "SetTrainerService", addTooltip)
  end
  if ClassTrainerFrame_Update then
    hooksecurefunc("ClassTrainerFrame_Update", function() Advisor.UpdateFrame() end)
  end
  if ClassTrainerFrame and ClassTrainerFrame.HookScript then
    ClassTrainerFrame:HookScript("OnShow", function() Advisor.UpdateFrame() end)
  end
end
Advisor.Hook = hook

local events = CreateFrame("Frame")
events:SetScript("OnEvent", function(self, event, arg1)
  if event == "ADDON_LOADED" then
    if arg1 == "Blizzard_TrainerUI" then hook() end
    if hooked then self:UnregisterEvent("ADDON_LOADED") end
  elseif event == "PLAYER_LOGIN" then
    hook()
  elseif event == "TRAINER_SHOW" then
    hook()
    C_Timer.After(0, function() Advisor.RecordPrices(); Advisor.Refresh() end)
  elseif event == "CONFIRM_TALENT_WIPE" then
    -- Cost of a talent reset as the game asks for it (arg1 in copper). Whether Forever sends it: to be checked.
    local cost = tonumber(plain(arg1))
    if cost and cost >= 0 and MentorForeverDB then MentorForeverDB.respecCost = cost end
  elseif event == "UNIT_PET_TRAINING_POINTS" or event == "PLAYER_MONEY" then
    if ClassTrainerFrame and ClassTrainerFrame:IsShown() then Advisor.UpdateFrame() end
  end
end)
for _, e in ipairs({ "ADDON_LOADED", "PLAYER_LOGIN", "TRAINER_SHOW", "UNIT_PET_TRAINING_POINTS", "PLAYER_MONEY",
  "CONFIRM_TALENT_WIPE" }) do
  pcall(events.RegisterEvent, events, e)
end
