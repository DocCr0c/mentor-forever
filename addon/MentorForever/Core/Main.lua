-- Mentor Forever: startup, game events and commands (/mentor, /mf).
local ADDON, ns = ...
local L = ns.L
local Util, Game = ns.Util, ns.Game

local DEFAULTS_DB = { language = "auto", guides = {}, talentMap = {}, minimap = { angle = 200, hide = false },
  openOnLevelUp = false, tab = "now", trainersSeen = {} }
local DEFAULTS_CHAR = {}

-- Set the character's active guide (built-in or imported)
-- Once per new edition: tell the player in chat that one exists; the chosen edition stays active.
local function announceEdition(g)
  local newer = g and ns.Guides.NewerEdition(g)
  local char = MentorForeverCharDB
  if not (newer and char) then return end
  char.seenEdition = char.seenEdition or {}
  local e = ns.Guides.Edition(newer)
  if char.seenEdition[newer.id] == e then return end
  char.seenEdition[newer.id] = e
  Util.Print(L.GUIDE_NEW_EDITION, e, ns.Guides.FormatDate(newer.updated), ns.Guides.Edition(g))
end

function ns.SelectGuide()
  ns.activeGuide = ns.Guides.ForRace(ns.Guides.Active(Game.Class()), Game.Race())
  announceEdition(ns.activeGuide)
  if ns.Window then ns.Window.ClearCache(); ns.Window.Refresh(true) end
  if ns.Minimap then ns.Minimap.Update() end
end

local function loadClassModule()
  local ok, reason = ns.Guides.LoadClassModule(Game.Class())
  ns.moduleProblem, ns.moduleMissing = nil, nil
  if not ok and reason == "MISSING" and ns.Guides.SHIPPED[Game.Class()] then
    -- The module belongs to the download but is not installed (deleted or a broken update).
    ns.moduleMissing = ns.Guides.MODULES[Game.Class()]
  elseif not ok and reason ~= "none" and reason ~= "combat" and reason ~= "MISSING" then
    ns.moduleProblem = ns.Guides.MODULES[Game.Class()]
  end
  ns.moduleWaitingForCombat = (reason == "combat")
  if ns.Guides.rejected then
    for _, r in ipairs(ns.Guides.rejected) do Util.Print(L.GUIDE_REJECTED, tostring(r.id)) end
    ns.Guides.rejected = nil
  end
end

-- Level-up summary in chat
local function levelSummary(level)
  local g = ns.activeGuide
  if not g then return end
  local info = ns.Tasks.Level(g, level)
  local parts = {}
  if info.talent then
    local node = Game.TalentNode(info.talent)
    parts[#parts + 1] = L.LEVELUP_TALENT:format((node and node.name) or Util.Text(info.talent.name))
  end
  local learn = {}
  for _, it in ipairs(info.trainer) do
    if it["do"] == "learn" then for _, id in ipairs(it.spells or {}) do learn[#learn + 1] = Game.SpellLabel(id) end end
  end
  if #learn > 0 then parts[#parts + 1] = L.LEVELUP_TRAINER:format(table.concat(learn, ", ")) end
  for _, m in ipairs(info.macros) do parts[#parts + 1] = L.LEVELUP_MACRO:format(Game.MacroName(m)) end
  Util.Print(L.LEVELUP_SUMMARY, level, #parts > 0 and table.concat(parts, "; ") or L.LEVELUP_NOTHING)
end

-- Remember trainers as soon as one is spoken to (for "find trainer"; profession trainers are marked and
-- skipped there)
local function rememberTrainer()
  local Advisor = ns.TrainerAdvisor
  -- Beast Training is the pet's window, not a trainer with a location.
  if Advisor and Advisor.IsBeastTraining() then return end
  local trade = (IsTradeskillTrainer and IsTradeskillTrainer()) and true or nil
  local services = Advisor and Advisor.Services() or {}
  local shop = false
  for _, svc in ipairs(services) do if svc.shop then shop = true end end
  -- The window lists something, but no spell of the guide: perhaps a weapon master or riding trainer
  -- (Trainers.Remember decides). Without a guide nothing can be matched, so that says nothing.
  local unsure = ns.activeGuide ~= nil and Advisor ~= nil and Advisor.NumListed() > 0 and #services == 0
  ns.Trainers.Remember(shop and "pet" or "class", trade, unsure)
end

-- Dump the talent tree from the game, to match guides against it
local function talentScan()
  local list = Game.ReadTalents()
  if not list then Util.Print(L.TALENTS_SCAN_NONE); return end
  Game.MarkOddTalentNodes(list)
  local lines = { "nodeID;treeID;spellID;rank;max;posX;posY;name;odd" }
  for _, t in ipairs(list) do
    lines[#lines + 1] = table.concat({ t.nodeID, t.treeID or "", t.spellID or "", t.rank or 0, t.max or 0,
      t.posX or "", t.posY or "", t.name or "", t.odd and "odd" or "" }, ";")
  end
  local g = ns.activeGuide
  if g then
    lines[#lines + 1] = ""
    lines[#lines + 1] = "guideKey;nodeID;name"
    for _, t in ipairs(g.talents or {}) do
      local n = Game.TalentNode(t)
      lines[#lines + 1] = table.concat({ t.key, n and n.nodeID or "-", Util.Text(t.name) }, ";")
    end
  end
  ns.Widgets.ShowCopy(L.TALENTS_SCAN_TITLE, table.concat(lines, "\n"), nil, talentScan)
end

local function debugInfo()
  local talents = Game.ReadTalents()
  local lines = {
    "Mentor Forever " .. tostring(ns.VERSION),
    "Client: " .. tostring(GetBuildInfo and table.concat({ GetBuildInfo() }, " / ") or "?"),
    "Locale: " .. tostring(GetLocale and GetLocale())
      .. ", Mentor: " .. tostring(ns.GetLanguage and ns.GetLanguage() or Util.LanguageCode()),
    "Class: " .. tostring(Game.Class()) .. ", Level: " .. tostring(Game.Level()),
    "Guide: " .. tostring(ns.activeGuide and ns.activeGuide.id or "-"),
    "Builtin: " .. tostring(#ns.Guides.builtin) .. ", Imported: " .. tostring((function() local n = 0
      for _ in pairs(MentorForeverDB.guides or {}) do n = n + 1 end return n end)()),
    "Module problem: " .. tostring(ns.moduleProblem or ns.moduleMissing or "-")
      .. ", modules: " .. ns.Modules.Summary(),
    "C_Traits: " .. tostring(C_Traits ~= nil) .. ", talents read: " .. tostring(talents and #talents or 0),
    "Spell API: C_SpellBook.IsSpellKnown " .. tostring(C_SpellBook and C_SpellBook.IsSpellKnown ~= nil)
      .. ", IsSpellInSpellBook " .. tostring(C_SpellBook and C_SpellBook.IsSpellInSpellBook ~= nil)
      .. ", DoesSpellExist " .. tostring(C_Spell and C_Spell.DoesSpellExist ~= nil),
    "Media ready: " .. tostring(ns.MediaReady ~= nil),
    "Trainer: " .. tostring(ns.TrainerAdvisor and ns.TrainerAdvisor.DebugLine() or "-"),
    "Pet bought: " .. tostring((function() local n = 0
        for _ in pairs(MentorForeverCharDB.petBought or {}) do n = n + 1 end return n end)())
      .. ", pet known: " .. tostring((function() local n = 0
        for _ in pairs(Game.PetLearnedList(false) or {}) do n = n + 1 end return n end)())
      .. ", pet level: " .. tostring(Game.PetLevel() or "-"),
  }
  if ns.GetMissingTexts then
    local ok, missing = pcall(ns.GetMissingTexts)
    if ok and type(missing) == "table" then lines[#lines + 1] = "Missing texts: " .. tostring(#missing) end
  end
  local g = ns.activeGuide
  if g then
    local open = ns.Tasks.Open(g, ns.Tasks.Build(g), Game.State())
    local keys = {}
    for _, t in ipairs(open) do keys[#keys + 1] = t.key .. "=" .. tostring(t.status) end
    lines[#lines + 1] = "Open: " .. table.concat(keys, " ")
    local macros = {}
    for _, m in ipairs(g.macros or {}) do
      local who, idx = Game.MacroOwnerInfo(m, g)
      if who ~= "missing" then macros[#macros + 1] = tostring(m.key) .. "=" .. who .. "@" .. tostring(idx) end
    end
    lines[#lines + 1] = "Macros: " .. (#macros > 0 and table.concat(macros, " ") or "-")
  end
  ns.Widgets.ShowCopy(L.DEBUG_TITLE, table.concat(lines, "\n"), nil, debugInfo)
end

-- Commands
SLASH_MENTORFOREVER1 = "/mentor"
SLASH_MENTORFOREVER2 = "/mf"
SlashCmdList.MENTORFOREVER = function(msg)
  local cmd = strtrim((msg or ""):lower())
  if cmd == "" then ns.Window.Toggle()
  elseif cmd == "import" or cmd == "importieren" then ns.Import.Open()
  elseif cmd == "optionen" or cmd == "options" or cmd == "config" or cmd == "einstellungen" then ns.Settings.Open()
  elseif cmd == "talente" or cmd == "talents" or cmd == "scan" then talentScan()
  -- rule T1: German command aliases, typed by players, not shown
  elseif cmd == "feedback" or cmd == "rückmeldung" or cmd == "rueckmeldung" then ns.FeedbackUI.Open() -- rule T1
  elseif cmd == "debug" then debugInfo()
  elseif cmd == "reset" then ns.Window.ResetPosition(); Util.Print(L.RESET_DONE)
  elseif cmd == "stufen" or cmd == "levels" then ns.Window.Show("levels")
  elseif cmd == "makros" or cmd == "macros" then ns.Window.Show("macros")
  elseif cmd == "spielweise" or cmd == "playstyle" or cmd == "gear" then ns.Window.Show("playstyle")
  elseif cmd == "lehrer" or cmd == "trainer" then ns.Trainers.FindAndMark("class")
  elseif cmd == "tierlehrer" or cmd == "pettrainer" or cmd == "pet" then ns.Trainers.FindAndMark("pet")
  elseif not ns.Modules.RunCommand(cmd) then Util.Print(L.SLASH_HELP) end
end

-- Events
local events = CreateFrame("Frame")
local function on(event) pcall(events.RegisterEvent, events, event) end

local refreshPending
local function refreshSoon()
  if refreshPending then return end
  refreshPending = true
  C_Timer.After(0.5, function()
    refreshPending = false
    Game.InvalidateTalents()
    if ns.Window then ns.Window.Refresh(true) end
    if ns.Minimap then ns.Minimap.Update() end
  end)
end

events:SetScript("OnEvent", function(self, event, arg1)
  if event == "ADDON_LOADED" then
    -- Blizzard's world map can load late; then the map providers of modules are attached.
    if arg1 == "Blizzard_WorldMap" then ns.Modules.AttachProviders(); return end
    if arg1 ~= ADDON then return end
    MentorForeverDB = Util.Defaults(type(MentorForeverDB) == "table" and MentorForeverDB or {}, DEFAULTS_DB)
    MentorForeverCharDB = Util.Defaults(type(MentorForeverCharDB) == "table" and MentorForeverCharDB or {},
      DEFAULTS_CHAR)
    ns.Migrate.Run(MentorForeverDB, MentorForeverCharDB)
    if ns.SetLanguage then pcall(ns.SetLanguage, MentorForeverDB.language or "auto") end
    if ns.OnLanguageChanged then
      ns.OnLanguageChanged(function()
        if ns.Window then ns.Window.Refresh(true) end
        if ns.Settings then ns.Settings.Refresh() end
        if ns.Import then ns.Import.Refresh() end
        if ns.Widgets then ns.Widgets.RefreshCopy() end
      end)
    end
  elseif event == "PLAYER_LOGIN" then
    loadClassModule()
    ns.SelectGuide()
    ns.Settings.Init()
    ns.Minimap.Update()
  elseif event == "PLAYER_REGEN_ENABLED" then
    if ns.moduleWaitingForCombat then loadClassModule(); ns.SelectGuide() end
    refreshSoon()
  elseif event == "PLAYER_LEVEL_UP" then
    local level = tonumber(arg1)
    C_Timer.After(1, function()
      if level then levelSummary(level) end
      if MentorForeverDB.openOnLevelUp and not Game.InCombat() then ns.Window.Show("now") end
      refreshSoon()
    end)
  elseif event == "TRAINER_SHOW" then
    pcall(rememberTrainer)
  elseif event == "ACTIONBAR_SLOT_CHANGED" or event == "UPDATE_MACROS" then
    if event == "UPDATE_MACROS" then Game.ForgetMissingMacros() end
    Game.InvalidateActionBars()
    refreshSoon()
  elseif event == "ZONE_CHANGED_NEW_AREA" or event == "ZONE_CHANGED" or event == "ZONE_CHANGED_INDOORS" then
    -- Directions to the trainer: move the marker on after a ship, zeppelin or portal
    if ns.Travel and ns.Travel.active then pcall(ns.Travel.Update) end
  elseif event == "UNIT_LEVEL" or event == "UNIT_PET" then
    -- Pet summoned, dismissed or levelled up: pet tasks depend on its level.
    if arg1 == "pet" or arg1 == "player" then refreshSoon() end
  elseif event == "SPELL_DATA_LOAD_RESULT" then
    if Game.SpellDataArrived(arg1) then refreshSoon() end
  else
    refreshSoon()
  end
end)

on("ADDON_LOADED")
on("PLAYER_LOGIN")
on("PLAYER_LEVEL_UP")
on("PLAYER_REGEN_ENABLED")
on("SPELLS_CHANGED")
on("LEARNED_SPELL_IN_SKILL_LINE")
on("TRAIT_CONFIG_UPDATED")
on("TRAIT_NODE_CHANGED")
on("PLAYER_TALENT_UPDATE")
on("UPDATE_MACROS")
on("ACTIONBAR_SLOT_CHANGED")
on("SPELL_DATA_LOAD_RESULT")
on("TRAINER_SHOW")
on("ZONE_CHANGED_NEW_AREA")
on("ZONE_CHANGED")
on("ZONE_CHANGED_INDOORS")
on("UNIT_PET")
on("UNIT_LEVEL")
