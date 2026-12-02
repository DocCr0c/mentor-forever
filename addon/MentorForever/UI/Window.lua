-- Mentor Forever: das Guide-Fenster. Verschiebbar, in der Größe änderbar, Position und Größe werden gespeichert.
-- Reiter: Jetzt (offene Aufgaben), Stufen (Stufenbuch 1–60), Makros, Tipps und für Jäger Zähmen mit zwei Ansichten:
-- „Fähigkeiten lernen“ (welches Tier welchen Begleiter-Rang lehrt) und „Besondere Tiere“ (seltene Tiere u. a.),
-- jeweils mit Ort, 3D-Vorschau und Ziel-Knopf. Abschaltbar über MentorForeverDB.tamingTab.
-- Oben rechts: Feedback, Lehrer finden, Optionen.
local _, ns = ...
local L = ns.L
local Util, Game, Tasks, W = ns.Util, ns.Game, ns.Tasks, ns.Widgets

local Window = {}
ns.Window = Window

local DEFAULT = { w = 440, h = 540 }
local TABS = { "now", "levels", "macros", "tips", "tame" }
local TAB_TEXT = { now = "WINDOW_TAB_NOW", levels = "WINDOW_TAB_LEVELS", macros = "WINDOW_TAB_MACROS", tips = "WINDOW_TAB_TIPS",
  tame = "WINDOW_TAB_TAMING" }
local TAB_WIDTH, TAB_GAP = 92, 4
local ICON = 28
local PAD = 8

local frame, content, scroll, rows, headers
local tasksCache = {}

-- Daten ---------------------------------------------------------------------

local function guide() return ns.activeGuide end

local function tasksFor(g)
  if not tasksCache[g] then tasksCache[g] = Tasks.Build(g) end
  return tasksCache[g]
end
function Window.ClearCache() wipe(tasksCache) end

local function talentInfo(t)
  local node = Game.TalentNode(t)
  local name = (node and node.name) or Util.Text(t.name)
  local icon = node and node.spellID and Game.SpellIcon(node.spellID)
  return name, icon, node
end

local function firstSpellIcon(body)
  local id = body and body:match("{spell:(%d+)}")
  return id and Game.SpellIcon(tonumber(id)) or nil
end

local function spellsLabel(ids)
  local parts = {}
  for i, id in ipairs(ids or {}) do parts[i] = Game.SpellLabel(id) end
  return table.concat(parts, ", ")
end

local DO_TEXT = { learn = "STATUS_LEARN", skip = "STATUS_SKIP", optional = "STATUS_OPTIONAL", info = "STATUS_INFO" }

-- Rahmen eines Eintrags im Stufenbuch nach den Farbvorgaben: Gold gelernt, Grün jetzt lernen, Orange nachholen,
-- Silber optional, Rot überspringen, Grau noch nicht verfügbar. Fällig ist, was auch „Jetzt“ zeigt
-- (Tasks.IsDue: bis zur eigenen Stufe); nachzuholen ist Fälliges unter der eigenen Stufe.
local function levelFrame(level, current, known, todo)
  if todo == "info" then return nil end
  if todo == "skip" then return "ueberspringen" end
  if known then return "gelernt" end
  if todo == "optional" then return "optional" end
  if not Tasks.IsDue(level, current) then return "gesperrt" end
  if level < current then return "nachholen" end
  return "empfohlen"
end
Window.LevelFrame = levelFrame

-- Herkunft einer Begleiter-Fähigkeit: Tierlehrer oder Zähmen (mit den ersten Tieren aus den Zähm-Daten),
-- Begleiterstufe, Ausbildungspunkte, Familien. Leer, wenn das Datenmodul fehlt oder den Rang nicht kennt.
local function petSource(id)
  local Data = ns.Data
  local info = Data and Data.PetAbility(id)
  if not info then return "" end
  local parts = {}
  if info.source == "trainer" then
    parts[#parts + 1] = L.PET_FROM_TRAINER
  elseif info.source == "tame" then
    local names = {}
    for i, e in ipairs(Data.PetAbilityTamers(id)) do
      if i > 3 then break end
      local lv = (e.minLevel == e.maxLevel or not e.maxLevel) and tostring(e.minLevel) or (e.minLevel .. "–" .. e.maxLevel)
      local name = Data.NpcName(e.npc) or (e.name and e.name.enUS) or ("#" .. e.npc)
      names[#names + 1] = L.PET_TAMER:format(name, Data.MapName(e.map), lv)
    end
    parts[#parts + 1] = #names > 0 and L.PET_FROM_TAMING:format(table.concat(names, "; ")) or L.PET_FROM_TAMING_NONE
  end
  if info.petLevel then parts[#parts + 1] = L.PET_LEVEL_TP:format(info.petLevel, info.tp or 0) end
  local fams = info.families or info.notFamilies
  if fams then
    local n = {}
    for i, f in ipairs(fams) do n[i] = Data.FamilyName(f) end
    parts[#parts + 1] = (info.families and L.PET_ONLY_FAMILIES or L.PET_NOT_FAMILIES):format(table.concat(n, ", "))
  end
  if info.check then parts[#parts + 1] = "|cffff9020" .. L.PET_CHECK .. "|r" end
  return table.concat(parts, " · ")
end

Window.PetSource = petSource

local function macroError(why, m)
  if why == "taken" and m then return L.TOOL_ERR_TAKEN:format(Game.MacroName(m)) end
  local key = ({ combat = "MACRO_ERR_COMBAT", loading = "MACRO_ERR_LOADING", toolong = "MACRO_ERR_TOOLONG", full = "MACRO_ERR_FULL" })[why]
  return L[key or "MACRO_ERR_API"]
end

local function macroAction(m, g)
  return function()
    local idx, why = Game.EnsureMacro(m, g)
    if idx then Util.Print(L.MACRO_DONE, Game.MacroName(m)) else Util.Print(macroError(why, m)) end
    Window.Refresh()
  end
end

local function macroDrag(m, g)
  return function()
    local idx, why = Game.PickupMacro(m, g)
    if not idx then Util.Print(macroError(why, m)) end
  end
end

-- Hinweis, wenn ein eigenes Makro des Spielers schon den Namen eines Guide-Makros trägt (Mentor fasst es nicht an).
local function takenHint(m, g)
  if not Game.MacroTaken(m, g) then return nil end
  return "|cffff9020" .. L.TOOL_ERR_TAKEN:format(Game.MacroName(m)) .. "|r"
end

local function addLine(text, line)
  if not line or line == "" then return text end
  if not text or text == "" then return line end
  return text .. "\n" .. line
end

-- „Ab Begleiterstufe 12. Dein Begleiter ist Stufe 11.“ für Begleiter-Fähigkeiten, die auf die Tierstufe warten.
local function petWaitLine(need, have)
  return "|cffaaaaaa" .. L.PET_WAIT_LEVEL:format(need, have) .. "|r"
end

-- Einträge für einen Reiter. Jeder Eintrag: { header = text } oder
-- { icon, frame, title, detail, action = { text, func }, drag = func, tooltip = { … } }
local build = {}

-- frameSlug: „naechster-schritt“ für die erste offene Aufgabe, „empfohlen“ für weitere auf der eigenen Stufe,
-- „nachholen“ für Aufgaben früherer Stufen.
local function taskEntry(t, g, frameSlug)
  local e = { frame = frameSlug }
  if t.kind == "talent" then
    local name, icon = talentInfo(t.talent)
    e.icon = icon or ns.Media("icon", "talentpunkt")
    e.title = L.TASK_TALENT:format(name, t.rank, t.talent.max)
    e.detail = Util.Text(t.talent.note)
  elseif t.kind == "trainer" then
    e.icon = ns.Media("icon", "lehrer")
    e.title = L.TASK_TRAINER
    local missing = Tasks.MissingSpells(t, Game.State())
    e.detail = spellsLabel(#missing > 0 and missing or nil)
    local notes = {}
    for _, it in ipairs(t.items) do if it.note then notes[#notes + 1] = Util.Text(it.note) end end
    if #notes > 0 then e.detail = (e.detail ~= "" and (e.detail .. "\n") or "") .. table.concat(notes, " ") end
    e.action = { L.BTN_FIND_TRAINER, function() ns.Trainers.FindAndMark("class") end }
  elseif t.kind == "pet" then
    e.icon = ns.Media("icon", "lehrer")
    local state = Game.State()
    local missing = Tasks.MissingSpells(t, state)
    local teach = Tasks.ToTeach(t, state)
    local waiting, need = Tasks.PetWaiting(t, state)
    local lines = {}
    if t.status == "nopet" then
      -- Kein Begleiter gerufen: Mentor kennt seine Stufe nicht und schickt nicht zum Tierausbilder.
      e.title = L.TASK_PET
      lines[1] = spellsLabel(missing)
      lines[2] = "|cffaaaaaa" .. L.PET_CALL_HINT .. "|r"
    elseif #missing > 0 then
      -- Schritt 1: beim Tierausbilder kaufen
      e.title = L.TASK_PET
      lines[1] = spellsLabel(missing)
      for _, it in ipairs(t.items) do if it.note then lines[#lines + 1] = Util.Text(it.note) end end
      e.action = { L.BTN_FIND_PET_TRAINER, function() ns.Trainers.FindAndMark("pet") end }
    elseif #teach > 0 then
      -- Schritt 2: gekauft, dem Begleiter in der Wildtierausbildung beibringen
      e.title = L.TASK_PET_TEACH
      lines[1] = spellsLabel(teach)
      lines[2] = L.PET_TEACH_HINT
    else
      -- Alles Übrige wartet auf eine höhere Stufe des Begleiters: grau, ohne Knopf.
      e.title = L.TASK_PET
      e.frame = "gesperrt"
    end
    if #waiting > 0 and need and state.petLevel then
      lines[#lines + 1] = spellsLabel(waiting) .. "\n" .. petWaitLine(need, state.petLevel)
    end
    e.detail = table.concat(lines, "\n")
  elseif t.kind == "macro" then
    local m = t.macro
    e.icon = (type(m.icon) == "number" and m.icon) or firstSpellIcon(m.body) or ns.Media("icon", "makro")
    e.detail = Util.Text(m.note)
    e.drag = macroDrag(m, g)
    local taken = takenHint(m, g)
    if taken then e.detail = addLine(e.detail, taken) end
    if Game.MacroExists(m) then
      -- Angelegt, aber noch auf keiner Aktionsleiste: Aufgabe bleibt, Knopf hängt das Makro an den Mauszeiger.
      e.title = L.TASK_MACRO_PLACE:format(Game.MacroName(m))
      e.action = { L.MACRO_PICKUP, e.drag }
      e.tooltip = { Game.MacroName(m), L.MACRO_PICKUP_HINT }
    else
      e.title = L.TASK_MACRO:format(Game.MacroName(m))
      e.action = { L.MACRO_CREATE, macroAction(m, g) }
      e.tooltip = { Game.MacroName(m), L.MACRO_DRAG_HINT }
    end
  end
  if t.status == "unknown" then
    local hint = t.kind == "pet" and L.WINDOW_PET_UNKNOWN_HINT or L.WINDOW_UNKNOWN_HINT
    e.detail = (e.detail ~= "" and (e.detail .. "\n") or "") .. "|cffaaaaaa" .. hint .. "|r"
  end
  return e
end

local function currentTip(g, level)
  local best
  for _, tp in ipairs(g.tips or {}) do
    if tp.level >= level and (not best or tp.level < best.level) then best = tp end
  end
  return best
end

function build.now(g, out)
  local state = Game.State()
  local level = state.level
  local open = Tasks.Open(g, tasksFor(g), state)
  local now, catch, waiting = {}, {}, {}
  for _, t in ipairs(open) do
    if t.status == "petlevel" then waiting[#waiting + 1] = t
    elseif t.level >= level then now[#now + 1] = t
    else catch[#catch + 1] = t end
  end
  if #now == 0 and #catch == 0 then
    out[#out + 1] = { icon = ns.Media("icon", "status-erledigt"), frame = "gelernt", title = L.WINDOW_ALL_DONE:format(level) }
  end
  if #now > 0 then
    out[#out + 1] = { header = L.WINDOW_NEXT }
    for i, t in ipairs(now) do out[#out + 1] = taskEntry(t, g, i == 1 and "naechster-schritt" or "empfohlen") end
  end
  -- Hinweise ohne Abhaken auf der eigenen Stufe (z. B. Klassenquest)
  local info = Tasks.Level(g, level)
  for _, it in ipairs(info.trainer) do
    if it["do"] == "info" then
      out[#out + 1] = { icon = ns.Media("icon", "lehrer"), title = L.STATUS_INFO, detail = Util.Text(it.note) }
    end
  end
  if #catch > 0 then
    out[#out + 1] = { header = L.WINDOW_CATCHUP }
    for _, t in ipairs(catch) do out[#out + 1] = taskEntry(t, g, "nachholen") end
  end
  -- Begleiter-Fähigkeiten, für die das Tier noch zu jung ist: grau, damit niemand umsonst zum Tierausbilder läuft.
  if #waiting > 0 then
    out[#out + 1] = { header = L.WINDOW_PET_WAITING }
    for _, t in ipairs(waiting) do out[#out + 1] = taskEntry(t, g, "gesperrt") end
  end
  local tip = currentTip(g, level)
  if tip then
    out[#out + 1] = { header = L.WINDOW_TIP }
    out[#out + 1] = { icon = ns.Media("icon", "tipp"), detail = Util.Text(tip.text) }
  end
end

function build.levels(g, out)
  local state = Game.State()
  for level = 1, 60 do
    local lv = Tasks.Level(g, level)
    if lv.talent or #lv.trainer > 0 or #lv.pet > 0 or #lv.macros > 0 or #lv.tips > 0 then
      local head = L.LEVEL_HEADER:format(level)
      if level == state.level then head = head .. "  |cff7fd17f(" .. L.LEVEL_CURRENT .. ")|r" end
      out[#out + 1] = { header = head, level = level }
      if lv.talent then
        local name, icon = talentInfo(lv.talent)
        local r = state.talentRank(lv.talent)
        out[#out + 1] = { icon = icon or ns.Media("icon", "talentpunkt"), frame = levelFrame(level, state.level, r and r >= lv.rank, "learn"),
          title = L.LEVEL_TALENT:format(name, lv.rank, lv.talent.max), detail = Util.Text(lv.talent.note) }
      end
      for _, it in ipairs(lv.trainer) do
        local known = true
        for _, id in ipairs(it.spells or {}) do if Game.SpellKnown(id) ~= true then known = false end end
        local frameSlug = levelFrame(level, state.level, known, it["do"])
        local first = it.spells and it.spells[1]
        local detail = L[DO_TEXT[it["do"]]]
        if it.note then detail = detail .. " · " .. Util.Text(it.note) end
        out[#out + 1] = { icon = (first and Game.SpellIcon(first)) or ns.Media("icon", "lehrer"), frame = frameSlug,
          title = first and spellsLabel(it.spells) or L.STATUS_INFO, detail = detail, spell = first }
      end
      for _, it in ipairs(lv.pet) do
        local known, need = true, nil
        for _, id in ipairs(it.spells or {}) do
          if Game.PetAbilityKnown(id) ~= true then
            known = false
            local n = state.petNeed and state.petNeed(id)
            if n and (not need or n > need) then need = n end
          end
        end
        local frameSlug = levelFrame(level, state.level, known, it["do"])
        -- Fällig nach der eigenen Stufe, aber der Begleiter ist noch zu jung: grau mit Hinweis.
        local petWait = not known and need and state.petLevel and need > state.petLevel
          and (frameSlug == "empfohlen" or frameSlug == "nachholen")
        if petWait then frameSlug = "gesperrt" end
        local first = it.spells and it.spells[1]
        local detail = L.PET_PREFIX .. " · " .. L[DO_TEXT[it["do"]]]
        local src = first and petSource(first) or ""
        if src ~= "" then detail = detail .. "\n" .. src end
        if petWait then detail = detail .. "\n" .. petWaitLine(need, state.petLevel) end
        if it.note then detail = detail .. "\n" .. Util.Text(it.note) end
        out[#out + 1] = { icon = (first and Game.SpellIcon(first)) or ns.Media("icon", "lehrer"), frame = frameSlug,
          title = first and spellsLabel(it.spells) or L.STATUS_INFO, detail = detail, spell = first }
      end
      for _, m in ipairs(lv.macros) do
        out[#out + 1] = { icon = firstSpellIcon(m.body) or ns.Media("icon", "makro"), title = L.TASK_MACRO:format(Game.MacroName(m)),
          detail = addLine(Util.Text(m.note), takenHint(m, g)), drag = macroDrag(m, g), tooltip = { Game.MacroName(m), L.MACRO_DRAG_HINT } }
      end
      for _, tp in ipairs(lv.tips) do
        out[#out + 1] = { icon = ns.Media("icon", "tipp"), detail = Util.Text(tp.text) }
      end
    end
  end
end

function build.macros(g, out)
  local list = {}
  for _, m in ipairs(g.macros or {}) do list[#list + 1] = m end
  table.sort(list, function(a, b) if a.level ~= b.level then return a.level < b.level end return a.key < b.key end)
  for _, m in ipairs(list) do
    local exists = Game.MacroExists(m)
    local detail = L.MACRO_FROM_LEVEL:format(m.level)
    if m.replaces then
      for _, o in ipairs(g.macros) do if o.key == m.replaces then detail = detail .. " · " .. L.MACRO_REPLACES:format(Game.MacroName(o)) end end
    end
    if m.note then detail = detail .. "\n" .. Util.Text(m.note) end
    detail = addLine(detail, takenHint(m, g))
    -- Angelegt und auf der Leiste: erledigt (Knopf aktualisiert). Angelegt, nicht auf der Leiste: Knopf „Auf Leiste ziehen“.
    local placed = exists and Game.MacroOnBar(m) ~= false
    local action
    if exists and not placed then action = { L.MACRO_PICKUP, macroDrag(m, g) }
    else action = { exists and L.MACRO_UPDATE or L.MACRO_CREATE, macroAction(m, g) } end
    if exists and not placed then detail = detail .. "\n|cffff9020" .. L.MACRO_NOT_ON_BAR .. "|r" end
    out[#out + 1] = { icon = (type(m.icon) == "number" and m.icon) or firstSpellIcon(m.body) or ns.Media("icon", "makro"),
      frame = placed and "gelernt" or (exists and "nachholen" or "empfohlen"),
      title = Game.MacroName(m), detail = detail, action = action,
      drag = macroDrag(m, g), tooltip = { Game.MacroName(m), (exists and not placed) and L.MACRO_PICKUP_HINT or L.MACRO_DRAG_HINT } }
  end
  build.tools(out)
end

-- Mentor-Werkzeuge: Funktionen des Addons als Makro für die Aktionsleiste (siehe Core/ToolMacros.lua).
function build.tools(out)
  local TM = ns.ToolMacros
  if not TM then return end
  out[#out + 1] = { header = L.TOOL_HEADER }
  for _, t in ipairs(TM.Available(Game.Class())) do
    local exists = TM.Exists(t)
    local function report(idx, why, m)
      if idx then Util.Print(L.MACRO_DONE, Game.MacroName(m))
      elseif why == "taken" then Util.Print(L.TOOL_ERR_TAKEN, Game.MacroName(m))
      else Util.Print(macroError(why)) end
    end
    out[#out + 1] = { icon = t.icon, frame = exists and "gelernt" or nil, title = L[t.title],
      detail = L[t.hint] .. "\n|cffaaaaaa" .. t.body .. "|r",
      action = { exists and L.MACRO_UPDATE or L.MACRO_CREATE, function() report(TM.Ensure(t)); Window.Refresh() end },
      drag = function() local idx, why, m = TM.Pickup(t); if not idx then report(idx, why, m) end end,
      tooltip = { L[t.title], L.MACRO_DRAG_HINT } }
  end
end

function build.tips(g, out)
  for _, n in ipairs(g.notes or {}) do
    out[#out + 1] = { icon = ns.Media("icon", "tipp"), title = Util.Text(n.title), detail = Util.Text(n.text) }
  end
  if g.tips and #g.tips > 0 then
    out[#out + 1] = { header = L.WINDOW_TAB_LEVELS }
    for _, tp in ipairs(g.tips) do
      out[#out + 1] = { icon = ns.Media("icon", "tipp"), title = L.LEVEL_HEADER:format(tp.level), detail = Util.Text(tp.text) }
    end
  end
end

-- Zähmen: besondere Tiere aus MentorForever_Data.TamingSpecial (Logik in UI/MapPins.lua)

-- Reiter „Zähmen“ nur für Jäger und nur, solange er nicht abgeschaltet ist (Standard an).
function Window.TamingEnabled()
  if Game.Class() ~= "HUNTER" or not ns.MapPins then return false end
  return not (MentorForeverDB and MentorForeverDB.tamingTab == false)
end

function Window.SetTamingEnabled(on)
  if MentorForeverDB then MentorForeverDB.tamingTab = on and true or false end
  if not on and Window.tab == "tame" then Window.tab = "now" end
  Window.Refresh(true)
end

local function tabVisible(t)
  if t == "tame" then return Window.TamingEnabled() end
  return true
end

local function placeText(e)
  local map, x, y = ns.MapPins.BestSpot(e)
  if not map then return "" end
  return ("%s %.1f, %.1f"):format(ns.Data.MapName(map), x * 100, y * 100)
end

local function tameEntry(e)
  local MapPins = ns.MapPins
  local family, icon = MapPins.FamilyName(e.family)
  local tooHigh = MapPins.TooHigh(e)
  local head = { MapPins.LevelText(e), family }
  if tooHigh then head[1] = "|cffff4040" .. head[1] .. "|r" end
  local lines = { table.concat(head, " · "), placeText(e) }
  local tags = MapPins.TagsText(e)
  if tags ~= "" then lines[#lines + 1] = tags end
  if e.note then lines[#lines + 1] = MapPins.NoteText(e) end
  local abilities = MapPins.AbilitiesText(e)
  if abilities then lines[#lines + 1] = abilities end
  if not e.verified then lines[#lines + 1] = "|cffaaaaaa" .. L.TRAINER_UNVERIFIED .. "|r" end
  return { icon = icon or ns.Media("icon", "zaehm-ort"), frame = tooHigh and "gesperrt" or "empfohlen",
    title = MapPins.CreatureName(e), detail = table.concat(lines, "\n"), preview = e, place = placeText(e),
    action = { L.BTN_WAYPOINT, function()
      local map, x, y = MapPins.BestSpot(e)
      if map then MapPins.SetWaypoint(map, x, y, e) end
    end } }
end

local function specialEntries(out)
  local list, why = ns.MapPins.SpecialList()
  if not list then
    out[#out + 1] = { detail = why == "combat" and L.TAMING_ERR_COMBAT or L.TRAINER_ERR_DATA }
    return
  end
  local level = Game.Level()
  local now, later = {}, {}
  for _, e in ipairs(list) do
    if e.minLevel <= level then now[#now + 1] = e else later[#later + 1] = e end
  end
  -- Jetzt zähmbar: die eigene Stufe zuerst; später: die nächsten zuerst
  table.sort(now, function(a, b) if a.minLevel ~= b.minLevel then return a.minLevel > b.minLevel end return a.npc < b.npc end)
  table.sort(later, function(a, b) if a.minLevel ~= b.minLevel then return a.minLevel < b.minLevel end return a.npc < b.npc end)
  if #now > 0 then
    out[#out + 1] = { header = L.TAMING_NOW }
    for _, e in ipairs(now) do out[#out + 1] = tameEntry(e) end
  end
  if #later > 0 then
    out[#out + 1] = { header = L.TAMING_LATER }
    for _, e in ipairs(later) do out[#out + 1] = tameEntry(e) end
  end
  if #list == 0 then out[#out + 1] = { detail = L.TAMING_EMPTY } end
end

-- Ein Rang einer Begleiter-Fähigkeit mit dem besten Tier, das ihn beim Zähmen lehrt.
local function rankEntry(p, level)
  local MapPins = ns.MapPins
  local known = Game.PetAbilityKnown(p.spell) == true
  local tamer = MapPins.BestTamer(p.spell)
  local lines = { L.PET_RANK_FROM_LEVEL:format(p.level or 1) }
  local src = Window.PetSource(p.spell)
  if src ~= "" then lines[#lines + 1] = src end
  local e = { icon = Game.SpellIcon(p.spell) or ns.Media("icon", "begleiter"), spell = p.spell,
    title = Game.SpellLabel(p.spell),
    frame = known and "gelernt" or ((p.level or 1) <= level and "empfohlen" or "gesperrt") }
  if tamer then
    local place = placeText(tamer)
    lines[#lines + 1] = L.PET_BEST_TAMER:format(MapPins.CreatureName(tamer), place)
    if MapPins.TooHigh(tamer) then lines[#lines + 1] = "|cffff4040" .. L.MAP_PIN_TOO_HIGH:format(tamer.minLevel) .. "|r" end
    if not tamer.verified then lines[#lines + 1] = "|cffaaaaaa" .. L.TRAINER_UNVERIFIED .. "|r" end
    e.preview, e.place = tamer, place
    e.action = { L.BTN_WAYPOINT, function()
      local map, x, y = MapPins.BestSpot(tamer)
      if map then MapPins.SetWaypoint(map, x, y, tamer) end
    end }
  end
  e.detail = table.concat(lines, "\n")
  return e
end

-- Je Fähigkeit der beste Rang bis zur eigenen Stufe und der nächste Rang. Nur Ränge, die es durch Zähmen gibt.
local function learnEntries(out)
  local ok, why = ns.MapPins.Load()
  local d = ok and ns.Data.Load()
  if not d or type(d.PetAbilities) ~= "table" then
    out[#out + 1] = { detail = why == "combat" and L.TAMING_ERR_COMBAT or L.TRAINER_ERR_DATA }
    return
  end
  local level = Game.Level()
  local byName = {}
  for _, p in ipairs(d.PetAbilities) do
    if type(p) == "table" and p.source == "tame" and type(p.spell) == "number" and type(p.name) == "string" then
      byName[p.name] = byName[p.name] or {}
      table.insert(byName[p.name], p)
    end
  end
  local now, nextRanks = {}, {}
  for _, ranks in pairs(byName) do
    table.sort(ranks, function(a, b) return (a.rank or 0) < (b.rank or 0) end)
    local best, nxt
    for _, p in ipairs(ranks) do
      if (p.level or 1) <= level then best = p elseif not nxt then nxt = p end
    end
    if best then now[#now + 1] = best end
    if nxt then nextRanks[#nextRanks + 1] = nxt end
  end
  local function byLevelDesc(a, b) if a.level ~= b.level then return (a.level or 0) > (b.level or 0) end return a.name < b.name end
  local function byLevelAsc(a, b) if a.level ~= b.level then return (a.level or 0) < (b.level or 0) end return a.name < b.name end
  table.sort(now, byLevelDesc)
  table.sort(nextRanks, byLevelAsc)
  if #now > 0 then
    out[#out + 1] = { header = L.PET_LEARN_NOW }
    for _, p in ipairs(now) do out[#out + 1] = rankEntry(p, level) end
  end
  if #nextRanks > 0 then
    out[#out + 1] = { header = L.PET_LEARN_NEXT }
    for _, p in ipairs(nextRanks) do out[#out + 1] = rankEntry(p, level) end
  end
end

-- Ansicht im Reiter „Zähmen“: "learn" (Standard) oder "special", gespeichert in MentorForeverDB.tameView.
function Window.TameView()
  local v = MentorForeverDB and MentorForeverDB.tameView
  return v == "special" and "special" or "learn"
end

function Window.SetTameView(v)
  if MentorForeverDB then MentorForeverDB.tameView = v end
  Window.Refresh(true)
end

function build.tame(_, out)
  local view = Window.TameView()
  local other = view == "learn" and "special" or "learn"
  local name = { learn = L.TAMING_VIEW_LEARN, special = L.TAMING_VIEW_SPECIAL }
  out[#out + 1] = { icon = ns.Media("icon", view == "learn" and "begleiter" or "zaehm-ort"), title = name[view],
    detail = view == "learn" and L.TAMING_LEARN_INTRO or L.TAMING_INTRO,
    action = { name[other], function() Window.SetTameView(other) end }, actionWidth = 130 }
  if view == "learn" then learnEntries(out) else specialEntries(out) end
end

-- Zeilen ------------------------------------------------------------------

local function newRow()
  local r = CreateFrame("Button", nil, content)
  r:RegisterForClicks("LeftButtonUp")
  r:RegisterForDrag("LeftButton")
  r.hl = r:CreateTexture(nil, "HIGHLIGHT")
  r.hl:SetAllPoints()
  r.hl:SetColorTexture(1, 1, 1, 0.06)
  r.icon = r:CreateTexture(nil, "ARTWORK")
  r.icon:SetSize(ICON, ICON)
  r.icon:SetPoint("TOPLEFT", PAD, -4)
  r.frame = r:CreateTexture(nil, "OVERLAY")
  r.frame:SetSize(ICON * 2, ICON * 2)
  r.frame:SetPoint("CENTER", r.icon)
  -- Bewegter Rahmen (Flipbook aus Media/Flipbooks), falls der Client Animationen vom Typ FlipBook kennt
  r.anim = r.frame:CreateAnimationGroup()
  r.anim:SetLooping("REPEAT")
  local ok, flip = pcall(r.anim.CreateAnimation, r.anim, "FlipBook")
  r.flip = ok and flip or nil
  r.title = r:CreateFontString(nil, "OVERLAY", "GameFontNormal")
  r.title:SetJustifyH("LEFT")
  r.title:SetWordWrap(true)
  r.detail = r:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
  r.detail:SetJustifyH("LEFT")
  r.detail:SetWordWrap(true)
  r.action = W.Button(r, "", 96, 170)
  r.action:SetHeight(20)
  r:SetScript("OnDragStart", function(self) if self.dragFunc then self.dragFunc() end end)
  r:SetScript("OnClick", function(self) if self.dragFunc then self.dragFunc() end end)
  r:SetScript("OnEnter", function(self)
    if self.preview and ns.ModelPreview then
      ns.ModelPreview.Show(frame, self.preview, self.place)
    elseif self.spell then
      GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
      if GameTooltip.SetSpellByID then GameTooltip:SetSpellByID(self.spell) end
      GameTooltip:Show()
    elseif self.tip then
      GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
      for i, line in ipairs(self.tip) do
        if i == 1 then GameTooltip:SetText(line, 1, 1, 1, 1, true) else GameTooltip:AddLine(line, nil, nil, nil, true) end
      end
      GameTooltip:Show()
    end
  end)
  r:SetScript("OnLeave", function()
    GameTooltip_Hide()
    if ns.ModelPreview then ns.ModelPreview.Hide() end
  end)
  return r
end

local function newHeader()
  local h = CreateFrame("Frame", nil, content)
  h.text = h:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
  h.text:SetPoint("BOTTOMLEFT", PAD, 4)
  h.text:SetJustifyH("LEFT")
  h.line = h:CreateTexture(nil, "ARTWORK")
  h.line:SetHeight(1)
  h.line:SetPoint("BOTTOMLEFT", PAD, 0)
  h.line:SetPoint("BOTTOMRIGHT", -PAD, 0)
  h.line:SetColorTexture(1, 0.82, 0, 0.35)
  return h
end

-- Rahmen setzen: bewegt, wenn es für den Rahmen ein Flipbook gibt, sonst stehend.
local function setFrame(r, slug)
  r.anim:Stop()
  r.frame:SetTexCoord(0, 1, 0, 1)
  local fb = slug and r.flip and ns.Media("flipbook", slug)
  local spec = fb and ns.MediaReady and ns.MediaReady.flipbook and ns.MediaReady.flipbook[slug]
  if spec then
    r.frame:SetTexture(fb)
    r.flip:SetFlipBookRows(spec.rows)
    r.flip:SetFlipBookColumns(spec.columns)
    r.flip:SetFlipBookFrames(spec.frames)
    r.flip:SetDuration(spec.duration)
    r.frame:Show()
    r.anim:Play()
    return
  end
  local fr = slug and ns.Media("frame", slug)
  if fr then r.frame:SetTexture(fr); r.frame:Show() else r.frame:Hide() end
end

local function render(entries)
  local width = scroll:GetWidth()
  if not width or width < 50 then return end
  content:SetWidth(width)
  local y, ri, hi = 0, 0, 0
  local scrollTo
  for _, e in ipairs(entries) do
    if e.header then
      hi = hi + 1
      local h = headers[hi] or newHeader(); headers[hi] = h
      h:ClearAllPoints()
      h:SetPoint("TOPLEFT", 0, -y)
      h:SetSize(width, 28)
      h.text:SetText(e.header)
      h:Show()
      if e.level and ns.Game.Level() == e.level then scrollTo = y end
      y = y + 30
    else
      ri = ri + 1
      local r = rows[ri] or newRow(); rows[ri] = r
      r:ClearAllPoints()
      r:SetPoint("TOPLEFT", 0, -y)
      local hasAction = e.action ~= nil
      -- Knopftext zuerst setzen: Der Knopf passt seine Breite dem Text an, der Text daneben richtet sich danach.
      -- e.actionWidth ist die Mindestbreite des Knopfes (Standard 96).
      if hasAction then
        r.action.minWidth = e.actionWidth or 96
        r.action.maxWidth = math.max(170, r.action.minWidth)
        r.action:SetText(e.action[1])
      end
      local textLeft = PAD + ICON + 10
      local textWidth = width - textLeft - PAD - (hasAction and (r.action:GetWidth() + 8) or 0)
      r.icon:SetTexture(e.icon or ns.Media("icon", "mentor"))
      setFrame(r, e.frame)
      r.title:ClearAllPoints()
      r.title:SetPoint("TOPLEFT", textLeft, -4)
      r.title:SetWidth(textWidth)
      r.title:SetText(e.title or "")
      local th = (e.title and e.title ~= "") and r.title:GetStringHeight() or 0
      r.detail:ClearAllPoints()
      r.detail:SetPoint("TOPLEFT", textLeft, -4 - th - (th > 0 and 2 or 0))
      r.detail:SetWidth(textWidth)
      r.detail:SetText(e.detail or "")
      local dh = (e.detail and e.detail ~= "") and r.detail:GetStringHeight() or 0
      local h = math.max(ICON + 8, th + dh + 12)
      r:SetSize(width, h)
      if hasAction then
        r.action:SetScript("OnClick", e.action[2])
        r.action:ClearAllPoints()
        r.action:SetPoint("TOPRIGHT", -PAD, -4)
        r.action:Show()
      else
        r.action:Hide()
      end
      r.dragFunc = e.drag
      r.spell = e.spell
      r.tip = e.tooltip
      r.preview, r.place = e.preview, e.place
      r:Show()
      y = y + h + 2
    end
  end
  for i = ri + 1, #rows do rows[i].anim:Stop(); rows[i]:Hide() end
  for i = hi + 1, #headers do headers[i]:Hide() end
  content:SetHeight(math.max(y, 1))
  return scrollTo
end

-- Aufbau -------------------------------------------------------------------

local function savePosition()
  local db = MentorForeverDB
  if not db or not frame then return end
  local point, _, relPoint, x, y = frame:GetPoint(1)
  db.window = db.window or {}
  db.window.point, db.window.relPoint, db.window.x, db.window.y = point, relPoint, x, y
  db.window.w, db.window.h = frame:GetWidth(), frame:GetHeight()
end

local function restorePosition()
  local p = MentorForeverDB and MentorForeverDB.window or {}
  frame:ClearAllPoints()
  frame:SetSize(p.w or DEFAULT.w, p.h or DEFAULT.h)
  if p.point then frame:SetPoint(p.point, UIParent, p.relPoint or p.point, p.x or 0, p.y or 0)
  else frame:SetPoint("CENTER", UIParent, "CENTER", 260, 40) end
end

local function setTab(name)
  Window.tab = name
  if MentorForeverDB then MentorForeverDB.tab = name end
  for _, t in ipairs(TABS) do
    local b = frame.tabs[t]
    if t == name then b:LockHighlight() else b:UnlockHighlight() end
  end
  Window.Refresh(true)
end

-- Reiter nebeneinander; mit fünf Reitern werden sie schmaler, damit sie ins Fenster passen.
local function layoutTabs()
  local shown = {}
  for _, t in ipairs(TABS) do
    if tabVisible(t) then shown[#shown + 1] = t else frame.tabs[t]:Hide() end
  end
  local avail = (frame:GetWidth() or DEFAULT.w) - 24
  local w = math.min(TAB_WIDTH, math.floor((avail - TAB_GAP * (#shown - 1)) / #shown))
  local prev
  for _, t in ipairs(shown) do
    local b = frame.tabs[t]
    b:ClearAllPoints()
    -- Feste Breite für W.Button: Der Text wird bei Bedarf kleiner oder gekürzt, der Knopf nicht breiter.
    b.minWidth, b.maxWidth = w, w
    W.FitButton(b)
    if prev then b:SetPoint("LEFT", prev, "RIGHT", TAB_GAP, 0) else b:SetPoint("TOPLEFT", 12, -54) end
    b:Show()
    prev = b
  end
end

local function create()
  frame = CreateFrame("Frame", "MentorForeverFrame", UIParent, "BasicFrameTemplateWithInset")
  frame:SetFrameStrata("MEDIUM")
  frame:SetClampedToScreen(true)
  frame:SetMovable(true)
  frame:SetResizable(true)
  frame:SetResizeBounds(340, 280, 1000, 1000)
  frame:EnableMouse(true)
  frame:RegisterForDrag("LeftButton")
  frame:SetScript("OnDragStart", frame.StartMoving)
  frame:SetScript("OnDragStop", function(self) self:StopMovingOrSizing(); savePosition() end)
  tinsert(UISpecialFrames, "MentorForeverFrame")

  frame.titleText = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
  frame.titleText:SetPoint("TOP", 0, -5)
  frame.logo = frame:CreateTexture(nil, "OVERLAY")
  frame.logo:SetSize(18, 18)
  frame.logo:SetPoint("RIGHT", frame.titleText, "LEFT", -4, 0)

  frame.sub = frame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
  frame.sub:SetPoint("TOPLEFT", 14, -32)
  frame.sub:SetPoint("RIGHT", -40, 0)
  frame.sub:SetJustifyH("LEFT")
  frame.gear = CreateFrame("Button", nil, frame)
  frame.gear:SetSize(20, 20)
  frame.gear:SetPoint("TOPRIGHT", -12, -30)
  frame.gear:SetNormalTexture("Interface\\Buttons\\UI-OptionsButton")
  frame.gear:SetScript("OnClick", function() if ns.Settings then ns.Settings.Open() end end)
  W.Tooltip(frame.gear, function() return { L.WINDOW_SETTINGS } end)
  -- Lehrer finden: Linksklick Klassenlehrer, Rechtsklick Tierlehrer (Jäger)
  frame.trainer = CreateFrame("Button", nil, frame)
  frame.trainer:SetSize(20, 20)
  frame.trainer:SetPoint("RIGHT", frame.gear, "LEFT", -6, 0)
  frame.trainer:RegisterForClicks("LeftButtonUp", "RightButtonUp")
  frame.trainer.icon = frame.trainer:CreateTexture(nil, "ARTWORK")
  frame.trainer.icon:SetAllPoints()
  frame.trainer:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
  frame.trainer:SetScript("OnClick", function(_, btn) ns.Trainers.FindAndMark(btn == "RightButton" and "pet" or "class") end)
  W.Tooltip(frame.trainer, function()
    local lines = { L.BTN_FIND_TRAINER, L.TRAINER_FIND_LEFT }
    if Game.Class() == "HUNTER" then lines[#lines + 1] = L.TRAINER_FIND_RIGHT end
    return lines
  end)
  -- Feedback: Fenster mit Links zum Kopieren und Infoblock (UI/Feedback.lua)
  frame.feedback = CreateFrame("Button", nil, frame)
  frame.feedback:SetSize(20, 20)
  frame.feedback:SetPoint("RIGHT", frame.trainer, "LEFT", -6, 0)
  frame.feedback.icon = frame.feedback:CreateTexture(nil, "ARTWORK")
  frame.feedback.icon:SetAllPoints()
  frame.feedback:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
  frame.feedback:SetScript("OnClick", function() if ns.FeedbackUI then ns.FeedbackUI.Toggle() end end)
  W.Tooltip(frame.feedback, function() return { L.FEEDBACK_BUTTON, L.FEEDBACK_TOOLTIP } end)
  frame.sub:SetPoint("RIGHT", frame.feedback, "LEFT", -6, 0)

  frame.tabs = {}
  for _, t in ipairs(TABS) do
    local b = W.Button(frame, L[TAB_TEXT[t]], TAB_WIDTH)
    b:SetScript("OnClick", function() setTab(t) end)
    frame.tabs[t] = b
  end

  scroll = CreateFrame("ScrollFrame", nil, frame, "UIPanelScrollFrameTemplate")
  scroll:SetPoint("TOPLEFT", 10, -82)
  scroll:SetPoint("BOTTOMRIGHT", -30, 12)
  content = CreateFrame("Frame", nil, scroll)
  content:SetSize(1, 1)
  scroll:SetScrollChild(content)
  rows, headers = {}, {}

  local grip = CreateFrame("Button", nil, frame)
  grip:SetSize(16, 16)
  grip:SetPoint("BOTTOMRIGHT", -4, 4)
  grip:SetNormalTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Up")
  grip:SetHighlightTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Highlight")
  grip:SetPushedTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Down")
  grip:SetScript("OnMouseDown", function() frame:StartSizing("BOTTOMRIGHT") end)
  grip:SetScript("OnMouseUp", function() frame:StopMovingOrSizing(); savePosition(); Window.Refresh(true) end)

  frame:SetScript("OnSizeChanged", function() Window.Refresh() end)
  frame:SetScript("OnShow", function() Window.Refresh(true) end)
  frame:SetScript("OnHide", function() if ns.ModelPreview then ns.ModelPreview.Hide() end end)
  frame:Hide()
  restorePosition()
  Window.tab = (MentorForeverDB and MentorForeverDB.tab) or "now"
end

-- Einträge eines Reiters für den aktiven Guide (auch für Tests).
function Window.Entries(tab)
  local g = guide()
  local entries = {}
  if tab == "tame" then
    build.tame(g, entries) -- braucht keinen Guide
  elseif not g then
    local msg = L.WINDOW_NO_GUIDE
    if ns.moduleProblem then msg = L.WINDOW_MODULE_OFF:format(ns.moduleProblem) .. "\n\n" .. msg end
    entries[1] = { icon = ns.Media("icon", "mentor"), detail = msg, action = { L.WINDOW_SETTINGS, function() ns.Settings.Open() end } }
  else
    build[tab or "now"](g, entries)
  end
  return entries
end

-- Neu zeichnen. Ohne „now“ höchstens fünfmal je Sekunde.
local pending
function Window.Refresh(now)
  if not frame or not frame:IsShown() then return end
  if not now then
    if pending then return end
    pending = true
    C_Timer.After(0.2, function() pending = false; Window.Refresh(true) end)
    return
  end
  if not tabVisible(Window.tab or "now") then Window.tab = "now" end
  layoutTabs()
  frame.titleText:SetText(L.WINDOW_TITLE)
  frame.logo:SetTexture(ns.Media("icon", "mentor"))
  frame.trainer.icon:SetTexture(ns.Media("icon", "lehrer-finden"))
  frame.feedback.icon:SetTexture(ns.Media("icon", "feedback"))
  for _, t in ipairs(TABS) do
    frame.tabs[t]:SetText(L[TAB_TEXT[t]])
    if t == Window.tab then frame.tabs[t]:LockHighlight() else frame.tabs[t]:UnlockHighlight() end
  end
  local g = guide()
  frame.sub:SetText(L.WINDOW_HEADER:format(Game.Level(), Game.ClassName() or "") .. (g and ("  ·  " .. Util.Text(g.title)) or ""))
  local scrollTo = render(Window.Entries(Window.tab))
  if Window.tab == "levels" and Window.jumpToLevel and scrollTo then
    Window.jumpToLevel = false
    C_Timer.After(0, function() scroll:SetVerticalScroll(math.min(scrollTo, scroll:GetVerticalScrollRange())) end)
  end
end

function Window.Toggle()
  if not frame then create() end
  if frame:IsShown() then frame:Hide() else Window.jumpToLevel = true; frame:Show() end
end

function Window.Show(tab)
  if not frame then create() end
  if tab then Window.tab = tab end
  Window.jumpToLevel = true
  frame:Show()
  Window.Refresh(true)
end

function Window.ResetPosition()
  if MentorForeverDB then MentorForeverDB.window = nil end
  if frame then restorePosition() end
end

function Window.IsShown() return frame and frame:IsShown() or false end

-- Anzahl offener Aufgaben, z. B. für den Knopf an der Minikarte
function Window.OpenCount()
  local g = guide()
  if not g then return 0 end
  return #Tasks.Open(g, tasksFor(g), Game.State())
end
