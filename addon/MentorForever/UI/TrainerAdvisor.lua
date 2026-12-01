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
function Advisor.Classify(entry, serviceType, dueLevel)
  if not entry then return nil end
  local what = entry.item["do"]
  if what == "info" then return nil end
  if serviceType == "used" then return "learned" end
  if what == "skip" then return "skip" end
  if serviceType == "unavailable" then return "locked" end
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

-- Index des aktiven Guides für diesen Lehrer, neu gebaut, wenn der Guide wechselt.
-- Beim Tierlehrer zählen die Begleiter-Fähigkeiten (petAbilities), sonst die Lehrerliste (trainer).
local caches = {}
local cache = {}
local function guideIndex()
  local g = ns.activeGuide
  if not g then return nil end
  local field = trainerType() == "pet" and "petAbilities" or "trainer"
  cache = caches[field] or {}
  caches[field] = cache
  if cache.guide ~= g then
    cache.guide = g
    cache.index = Advisor.BuildIndex(g, field)
    cache.byName = nil
  end
  return cache.index
end

-- Stufe, nach der sich „fällig“ richtet: beim Tierlehrer die des Begleiters (ohne Begleiter die eigene).
local function dueFor()
  if trainerType() == "pet" then return Game.PetLevel() or Game.Level() end
  return Game.Level()
end

-- Ersatzweg ohne Zauber-ID: Name und Rang wie im Lehrerfenster („Arkaner Schuss“, „Rang 2“).
local function nameKey(name, rank)
  return Game.NormName(name) .. "|" .. tostring(rank or ""):gsub("%D", "")
end

local function byName(index)
  local now = GetTime and GetTime() or 0
  -- Fehlen noch Namen (Spiel lädt sie nach), höchstens einmal je Sekunde neu aufbauen.
  if cache.byName and (cache.byNameComplete or now - (cache.byNameTime or 0) < 1) then return cache.byName end
  cache.byNameTime = now
  local map, complete = {}, true
  for id, entry in pairs(index.byId) do
    local name = Game.SpellName(id)
    if name then map[nameKey(name, Game.SpellRank(id))] = entry else complete = false end
  end
  cache.byName, cache.byNameComplete = map, complete
  return map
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

-- Alles, was der Ratgeber zu einer Fähigkeit beim Lehrer weiß, oder nil.
function Advisor.Service(index)
  local gi = guideIndex()
  if not gi or not GetTrainerServiceInfo then return nil end
  local ok, name, serviceType, _, _, subText = pcall(GetTrainerServiceInfo, index)
  if not ok then return nil end
  name, serviceType, subText = plain(name), plain(serviceType), plain(subText)
  if not name or not serviceType then return nil end
  local id = serviceSpellID(index)
  local entry = id and gi.byId[id]
  if not entry then entry = byName(gi)[nameKey(name, subText)] end
  if not entry then return nil end
  local status = Advisor.Classify(entry, serviceType, Advisor.DueLevel(gi, dueFor()))
  -- Was der Tierlehrer als erlernt zeigt, merkt sich Mentor für die Aufgabenliste (das Spiel verrät es sonst nicht sicher).
  if serviceType == "used" and trainerType() == "pet" then Game.RememberPetAbility(entry.id) end
  local cost = 0
  if GetTrainerServiceCost then
    local okc, c = pcall(GetTrainerServiceCost, index)
    cost = okc and tonumber(plain(c)) or 0
  end
  return { index = index, name = name, spellID = id, serviceType = serviceType, status = status,
    level = entry.level, item = entry.item, cost = cost }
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

-- Rahmen je Zeile. In einer eigenen Tabelle statt als Feld an Blizzards Knöpfen, damit nichts davon fremde Werte berührt.
local marks = setmetatable({}, { __mode = "k" })
function Advisor.Mark(button) return marks[button] end

local function decorate(button)
  if type(button) ~= "table" then return end
  local mark = marks[button]
  local index = button.GetID and button:GetID()
  local s = active() and index and index > 0 and Advisor.Service(index) or nil
  local st = s and s.status and Advisor.STATUS[s.status]
  local path = st and ns.Media("frame", st.frame)
  if not path then
    if mark then mark:Hide() end
    return
  end
  if not mark then
    mark = button:CreateTexture(nil, "OVERLAY", nil, 7)
    marks[button] = mark
  end
  local icon = type(button.icon) == "table" and button.icon or nil
  local size = (icon and icon:GetWidth() or 36) * 2 -- Rahmen-Leinwand ist doppelt so groß wie das Symbol
  mark:SetSize(size, size)
  mark:ClearAllPoints()
  mark:SetPoint("CENTER", icon or button, "CENTER", 0, 0)
  mark:SetTexture(path)
  mark:Show()
end
Advisor.Decorate = decorate

-- Zeile im Tooltip der Fähigkeit: Status, Hinweis aus dem Guide, Stufe im Guide.
local function addTooltip(tooltip, index)
  if not active() or not tooltip or not index then return end
  local s = Advisor.Service(index)
  if not s then return end
  tooltip:AddLine(" ")
  if s.status then
    tooltip:AddLine(L.ADDON_NAME .. ": " .. colored(s.status))
  else
    tooltip:AddLine(L.ADDON_NAME, 1, 0.82, 0)
  end
  local note = s.item.note and Util.Text(s.item.note) or ""
  if note ~= "" then tooltip:AddLine(note, 1, 1, 1, true) end
  tooltip:AddLine(L.TRAINER_ADVICE_GUIDE_LEVEL:format(s.level), 0.7, 0.7, 0.7)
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
