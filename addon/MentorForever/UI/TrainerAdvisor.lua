-- Mentor Forever: Lehrer-Ratgeber.
-- Ist das Lehrerfenster offen (Klassen- oder Tierlehrer), markiert Mentor jede Fähigkeit nach dem aktiven Guide:
-- Grün erlernen, Orange nachholen, Silber optional, Rot überspringen, Gold erlernt, Grau noch nicht verfügbar.
-- Blizzards Fenster wird nur ergänzt (hooksecurefunc), nie ersetzt. Im Kampf tut der Ratgeber nichts.
local _, ns = ...
local L, Util, Game = ns.L, ns.Util, ns.Game

local Advisor = {}
ns.TrainerAdvisor = Advisor

-- Status → Rahmen (Media/Frames), Symbol (Media/Icons) und Text
Advisor.STATUS = {
  learn = { frame = "empfohlen", icon = "status-lernen", text = "STATUS_LEARN", color = "ff40c040" },
  catchup = { frame = "nachholen", icon = "status-nachholen", text = "STATUS_CATCHUP", color = "ffff9020" },
  optional = { frame = "optional", icon = "status-optional", text = "STATUS_OPTIONAL", color = "ffc0c8d0" },
  skip = { frame = "ueberspringen", icon = "status-ueberspringen", text = "STATUS_SKIP", color = "ffe04040" },
  learned = { frame = "gelernt", icon = "status-erledigt", text = "STATUS_LEARNED", color = "ffffd100" },
  locked = { frame = "gesperrt", icon = nil, text = "STATUS_UNAVAILABLE", color = "ff9d9d9d" },
}
-- Reihenfolge für Zusammenfassung und Kauf
Advisor.SUMMARY = { "learn", "catchup", "optional", "skip" }

-- Ohne Spiel prüfbare Logik ------------------------------------------------------

-- Verzeichnis eines Guides: Zauber-ID → { item, level, id }. Kommt ein Zauber mehrfach vor, gilt die erste Stufe.
-- field: "trainer" (Klassenlehrer, Standard) oder "petAbilities" (Tierlehrer).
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

-- Letzte Lehrer-Stufe des Guides, die man mit dieser Stufe schon erreicht hat (nil, wenn keine).
function Advisor.DueLevel(index, level)
  local due
  for _, lv in ipairs(index.levels) do
    if lv <= level then due = lv else break end
  end
  return due
end

-- Status einer Fähigkeit beim Lehrer.
-- entry: Treffer aus BuildIndex oder nil (Guide sagt nichts). serviceType: "available", "unavailable", "used".
-- Gibt einen Schlüssel aus Advisor.STATUS zurück oder nil (keine Markierung).
-- petBlocked: Begleiter-Fähigkeit, für die das gerufene Tier noch zu jung ist; dann gesperrt, auch wenn das Spiel
-- sie anbietet (so kauft „Empfohlenes erlernen“ nichts, das man noch nicht beibringen kann).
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

-- Was „Empfohlenes erlernen“ kauft: alle verfügbaren learn/catchup, älteste Guide-Stufe zuerst, solange das Budget reicht.
-- services: Liste { index, status, level, cost }. Gibt (Auswahl, fehlender Betrag) zurück.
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

-- Zugriff auf das Spiel -----------------------------------------------------------

-- Midnight-Sperre: Im Kampf können Werte „geheim“ sein. Solche Werte behandelt Mentor wie „keine Auskunft“.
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

-- Indizes des aktiven Guides, neu gebaut, wenn der Guide wechselt.
-- Zwei Arten von Fenstern zeigen Begleiter-Fähigkeiten:
--  * Wildtierausbildung (Enum.TrainerType.Pet): der Jäger bringt dem Begleiter eine Fähigkeit bei, Kosten in
--    Ausbildungspunkten des Begleiters. „Erlernt“ heißt hier: der Begleiter kann es.
--  * Tierausbilder-NPC (in Forever ein normaler Lehrer, Kosten in Geld): der Jäger kauft die Fähigkeit, um sie
--    danach beibringen zu können. „Erlernt“ heißt hier: der Jäger hat sie gekauft.
-- Beim normalen Lehrer sucht Mentor deshalb erst in der Lehrerliste des Guides (trainer), dann in petAbilities.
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

-- Ersatzweg ohne Zauber-ID: Name und Rang wie im Lehrerfenster („Arkaner Schuss“, „Rang 2“).
local function nameKey(name, rank)
  return Game.NormName(name) .. "|" .. tostring(rank or ""):gsub("%D", "")
end
Advisor.NameKey = nameKey

local function byName(index, c)
  local now = GetTime and GetTime() or 0
  -- Fehlen noch Namen (Spiel lädt sie nach), höchstens einmal je Sekunde neu aufbauen.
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

-- Sucht einen Eintrag im Index eines Feldes: erst über die Zauber-ID, dann über Name und Rang.
local function lookup(field, id, name, rank)
  local index, c = indexFor(field)
  if not index then return nil end
  local entry = id and index.byId[id]
  if not entry and name then entry = byName(index, c)[nameKey(name, rank)] end
  return entry, index
end
Advisor.Lookup = lookup

-- „Große Ausdauer (Rang 1)“ → „Große Ausdauer“, „1“. Ohne Rang nur der Name.
function Advisor.SplitRank(text)
  if type(text) ~= "string" then return nil end
  local name, rank = text:match("^(.-)%s*%((.-)%)%s*$")
  if name and rank and rank:match("%d") then return name, rank end
  return text, nil
end

-- Zauber-ID einer Fähigkeit beim Lehrer, aus dem Tooltip-Datensatz des Spiels.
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

-- Erfüllte Voraussetzungen einer Begleiter-Fähigkeit („Benötigt: Große Ausdauer (Rang 1)“ in Weiß): dann ist dieser
-- Rang schon erlernt, auch wenn das Spiel ihn in der Liste ausblendet. remember: Game.RememberPetBought beim
-- Tierausbilder, Game.RememberPetAbility in der Wildtierausbildung.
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

-- Alles, was der Ratgeber zu einer Fähigkeit beim Lehrer weiß, oder nil.
-- pet: true, wenn der Eintrag aus petAbilities stammt; shop: true beim Tierausbilder-NPC (Kosten in Geld).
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
  -- Fällig richtet sich nach der eigenen Stufe (die Stufen im Guide sind Spielerstufen). Begleiter-Fähigkeiten
  -- brauchen zusätzlich die Begleiterstufe aus dem Datenmodul; ist das gerufene Tier zu jung, bleiben sie gesperrt.
  local petNeed, petHave
  if pet then
    petNeed, petHave = Game.PetAbilityLevel(entry.id), Game.PetLevel()
    if not (petNeed and petHave and petNeed > petHave) then petNeed, petHave = nil, nil end
  end
  local status = Advisor.Classify(entry, serviceType, Advisor.DueLevel(gi, Game.Level()), petNeed ~= nil)
  -- Was das Spiel als erlernt zeigt, merkt sich Mentor für die Aufgabenliste (das Spiel verrät es sonst nicht sicher).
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

-- Alle Fähigkeiten in der aktuellen Liste des Lehrers (wie gefiltert), nur solche, zu denen der Guide etwas sagt.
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

-- Ist das gerade ein Tierausbilder-NPC (Begleiter-Fähigkeiten gegen Geld)? Für die gemerkten Lehrerorte.
function Advisor.IsPetShop()
  for _, svc in ipairs(Advisor.Services()) do if svc.shop then return true end end
  return false
end

-- Wildtierausbildung (Fenster des Begleiters, kein NPC)?
function Advisor.IsBeastTraining() return trainerType() == "pet" end

-- Für /mentor debug: Lehrertyp und wie viele Einträge Mentor erkannt hat.
function Advisor.DebugLine()
  if not (ClassTrainerFrame and ClassTrainerFrame:IsShown()) then return "-" end
  local n, pet = 0, 0
  for _, svc in ipairs(Advisor.Services()) do n = n + 1; if svc.pet then pet = pet + 1 end end
  local total = GetNumTrainerServices and tonumber(plain(GetNumTrainerServices())) or 0
  return ("%s, %d/%d erkannt, davon %d Begleiter"):format(trainerType(), n, total, pet)
end

local function active()
  if not enabled() or Game.InCombat() then return false end
  if not ns.activeGuide then return false end
  return trainerType() ~= "profession"
end

-- Markierung an einer Zeile des Lehrerfensters ----------------------------------------

local function colored(status)
  local st = Advisor.STATUS[status]
  return "|c" .. st.color .. L[st.text] .. "|r"
end

-- Was der Guide für eine Fähigkeit vorsieht, unabhängig davon, ob sie gerade gesperrt ist (für gesperrte Zeilen).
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

-- Kurzer Status hinter der Zeile: „Erlernen · Stufe 12“, bei gesperrten Zeilen der geplante Status.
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

-- Markierung je Zeile: Rahmen, farbiger Schein (gut sichtbar auf Forevers dunklem Fenster) und ein kleines
-- Statussymbol an der oberen linken Ecke des Zaubersymbols. Das Status-Wort mit Stufe steht im Tooltip; als Text in
-- der Zeile lag es über „Benötigt: …“ (Spieltest). In einer eigenen Tabelle statt als Feld an Blizzards Knöpfen,
-- damit nichts davon fremde Werte berührt.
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
  local size = (icon and icon:GetWidth() or 36) * 2 -- Rahmen-Leinwand ist doppelt so groß wie das Symbol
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

-- Zeile im Tooltip der Fähigkeit: was der Guide will, in einem Satz, dazu der Hinweis aus dem Guide.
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

-- Zusammenfassung oben und Knopf „Empfohlenes erlernen“ unten ---------------------------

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

-- Fehlbetrag für die Meldung: Geld als Münzen, Ausbildungspunkte als Zahl.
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

-- Kauft die Auswahl in einem Klick. Von hinten nach vorn, damit sich die Nummern der übrigen Einträge nicht verschieben.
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

  -- Zusammenfassung: kleine Statussymbole mit Anzahl, links neben dem Filter. Worte stehen im Tooltip.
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

  -- Knopf links neben „Ausbilden“, im Stil der Mentor-Symbole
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
    if GameTooltip:IsOwned(self) then C_Timer.After(0.3, function() if self:IsMouseOver() then buttonTooltip(self) end end) end
  end)
  ui.button = btn
  return ui
end

-- Zusammenfassung und Knopf an den Stand der Liste anpassen.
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
  -- Bei Berufslehrern steht dort Blizzards Fortschrittsbalken; der Ratgeber ist dann ohnehin aus.
  local statusBar = ClassTrainerStatusBar and ClassTrainerStatusBar:IsShown()
  ui.summary:SetShown(shown and not statusBar)
  ui.button:SetShown(#services > 0)
  local picked = Advisor.PickPurchases(services, budget())
  ui.button:SetEnabled(#picked > 0)
  ui.button.symbol:SetDesaturated(#picked == 0)
end

-- Alle sichtbaren Zeilen neu markieren (nach Guide-Wechsel oder Einstellung).
function Advisor.Refresh()
  local frame = ClassTrainerFrame
  if not frame or not frame:IsShown() then return end
  if type(frame.ScrollBox) == "table" and frame.ScrollBox.ForEachFrame then
    pcall(frame.ScrollBox.ForEachFrame, frame.ScrollBox, function(button) decorate(button) end)
  end
  decorate(frame.skillStepButton)
  Advisor.UpdateFrame()
end

-- Haken in Blizzards Lehrerfenster, sobald es geladen ist ------------------------------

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
    C_Timer.After(0, Advisor.Refresh)
  elseif event == "UNIT_PET_TRAINING_POINTS" or event == "PLAYER_MONEY" then
    if ClassTrainerFrame and ClassTrainerFrame:IsShown() then Advisor.UpdateFrame() end
  end
end)
for _, e in ipairs({ "ADDON_LOADED", "PLAYER_LOGIN", "TRAINER_SHOW", "UNIT_PET_TRAINING_POINTS", "PLAYER_MONEY" }) do
  pcall(events.RegisterEvent, events, e)
end
