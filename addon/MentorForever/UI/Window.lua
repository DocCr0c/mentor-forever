-- Mentor Forever: the guide window. Movable and resizable; position and size are saved.
-- Tabs: Now (open tasks), Levels (level book 1–60), Playstyle (UI/Playstyle.lua), Macros, Tips, plus the tabs
-- modules register through the module interface (Core/Modules.lua), e.g. "Taming" from the hunter module.
-- Top right: Feedback, Find trainer, Options.
local _, ns = ...
local L = ns.L
local Util, Game, Tasks, W = ns.Util, ns.Game, ns.Tasks, ns.Widgets

local Window = {}
ns.Window = Window

local DEFAULT = { w = 440, h = 540 }
local TABS = { "now", "levels", "playstyle", "macros", "tips" }
local TAB_TEXT = { now = "WINDOW_TAB_NOW", levels = "WINDOW_TAB_LEVELS", playstyle = "WINDOW_TAB_PLAYSTYLE",
  macros = "WINDOW_TAB_MACROS", tips = "WINDOW_TAB_TIPS" }
local TAB_WIDTH, TAB_GAP = 92, 4
local TAB_MIN_WIDTH, TAB_ROW_HEIGHT = 72, 26
local HEADER_LINE = 14 -- height of one header line; with one line the tabs start at -54 as before
local ICON = 28
local PAD = 8
local CHECK_SIZE = 24

local frame, content, scroll, rows, headers
local tasksCache = {}

-- Data -----------------------------------------------------------------------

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

-- Border of an entry in the level book per the colour scheme: gold learned, green learn now, orange catch up,
-- silver optional, red skip, grey not available yet. Due is whatever "Now" shows as well
-- (Tasks.IsDue: up to the player's level); catch-up is anything due below the player's level.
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

-- Source of a pet ability: pet trainer or taming (with the first beasts from the taming data),
-- pet level, training points, families. Empty if the data module is missing or does not know the rank.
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
      local lv = (e.minLevel == e.maxLevel or not e.maxLevel) and tostring(e.minLevel)
        or (e.minLevel .. "–" .. e.maxLevel)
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

-- Family name of the summoned pet if that family cannot learn the pet ability (spell ID), else nil (1.10.7).
-- UnitCreatureFamily gives the name in the client language, as Data.FamilyName does for the data keys.
local function petFamilyCannot(id)
  local Data = ns.Data
  local fam = UnitCreatureFamily and UnitCreatureFamily("pet")
  local info = fam and Data and Data.PetAbility(id)
  local list = info and (info.families or info.notFamilies)
  if not list then return nil end
  local listed = false
  for _, f in ipairs(list) do
    if Data.FamilyName(f) == fam then listed = true end
  end
  if listed == (info.families == nil) then return fam end
  return nil
end
Window.PetFamilyCannot = petFamilyCannot

local function macroError(why, m)
  if why == "taken" and m then return L.TOOL_ERR_TAKEN:format(Game.MacroName(m)) end
  local key = ({ combat = "MACRO_ERR_COMBAT", loading = "MACRO_ERR_LOADING", toolong = "MACRO_ERR_TOOLONG",
    full = "MACRO_ERR_FULL" })[why]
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

-- Note when one of the player's own macros already has the name of a guide macro (Mentor does not touch it).
local function takenHint(m, g)
  if not Game.MacroTaken(m, g) then return nil end
  return "|cffff9020" .. L.TOOL_ERR_TAKEN:format(Game.MacroName(m)) .. "|r"
end

local function addLine(text, line)
  if not line or line == "" then return text end
  if not text or text == "" then return line end
  return text .. "\n" .. line
end

-- "From pet level 12. Your pet is level 11." for pet abilities waiting on the pet's level.
local function petWaitLine(need, have)
  return "|cffaaaaaa" .. L.PET_WAIT_LEVEL:format(need, have) .. "|r"
end

-- Gold line for trainer spells: "About 1g 20s (prices from your trainer visits), you have 85s", plus how
-- many prices Mentor does not know yet. Empty without any spells.
local function goldLine(ids)
  if not ids or #ids == 0 then return "" end
  local Switch = ns.Switch
  local total, unknown = Switch.Cost(ids, Switch.Price)
  local line
  if unknown == #ids then
    line = L.SWITCH_PRICES_UNKNOWN
  else
    line = L.TRAINER_GOLD_ABOUT:format(Util.Money(total), Util.Money(GetMoney and GetMoney() or 0))
    if unknown > 0 then line = line .. " " .. L.TRAINER_GOLD_SOME_UNKNOWN:format(unknown) end
  end
  return "|cffaaaaaa" .. line .. "|r"
end

-- Item name for a key item, with the ID until the game has loaded the name.
local function itemLabel(k)
  return Game.ItemName(k.item) or L.SWITCH_ITEM_ID:format(k.item)
end

-- Entries for a tab. Each entry: { header = text } or
-- { icon, frame, title, detail, action = { text, func }, drag = func, tooltip = { … }, item = itemID }
local build = {}

-- frameSlug: "naechster-schritt" for the first open task, "empfohlen" for others at the player's level,
-- "nachholen" for tasks from earlier levels.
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
    e.detail = addLine(e.detail, goldLine(missing))
    e.action = { L.BTN_FIND_TRAINER, function() ns.Trainers.FindAndMark("class") end }
  elseif t.kind == "item" then
    local k = t.keyItem
    e.icon = Game.ItemIcon(k.item) or ns.Media("icon", "ausruestung")
    e.title = L.TASK_ITEM:format(itemLabel(k))
    e.detail = Util.Text(k.why)
  elseif t.kind == "pet" then
    e.icon = ns.Media("icon", "lehrer")
    local state = Game.State()
    local missing = Tasks.MissingSpells(t, state)
    local teach = Tasks.ToTeach(t, state)
    local waiting, need = Tasks.PetWaiting(t, state)
    local lines = {}
    if t.status == "nopet" then
      -- No pet summoned: Mentor does not know its level and does not send the player to the pet trainer.
      e.title = L.TASK_PET
      lines[1] = spellsLabel(missing)
      lines[2] = "|cffaaaaaa" .. L.PET_CALL_HINT .. "|r"
    elseif #missing > 0 then
      -- Step 1: buy at the pet trainer
      e.title = L.TASK_PET
      lines[1] = spellsLabel(missing)
      for _, it in ipairs(t.items) do if it.note then lines[#lines + 1] = Util.Text(it.note) end end
      e.action = { L.BTN_FIND_PET_TRAINER, function() ns.Trainers.FindAndMark("pet") end }
    elseif #teach > 0 then
      -- Step 2: bought, teach it to the pet in Beast Training
      e.title = L.TASK_PET_TEACH
      lines[1] = spellsLabel(teach)
      lines[2] = L.PET_TEACH_HINT
    else
      -- Everything else waits for a higher pet level: grey, no button.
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
      -- Created but not on any action bar yet: the task stays, the button puts the macro on the cursor.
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

-- Adds the tick box to a task entry of the "Now" tab (ticking off by hand, Tasks.SetChecked).
local function checkable(e, t, g, on)
  e.check = { on = on, tip = on and L.CATCHUP_UNMARK_HINT or L.CATCHUP_MARK_HINT,
    title = on and L.CATCHUP_UNMARK or L.CATCHUP_MARK,
    func = function()
      Tasks.SetChecked(g, t, not on)
      Window.Refresh(true)
      if ns.Minimap and ns.Minimap.Update then ns.Minimap.Update() end
    end }
  return e
end

local function currentTip(g, level)
  local best
  for _, tp in ipairs(g.tips or {}) do
    if tp.level >= level and (not best or tp.level < best.level) then best = tp end
  end
  return best
end

-- Talent difference of the character from guide g at this level (Core/Switch.lua), nil without talent data.
function Window.TalentDiff(g, level)
  if not (g and g.talents and g.talentOrder) then return nil end
  local nodes = Game.TalentNodes()
  if not nodes then return nil end
  return ns.Switch.TalentDiff(g, level, nodes, function(t)
    local n = Game.TalentNode(t, g.class)
    return n and n.nodeID
  end)
end

-- "Reset: Name 3 -> 0, …" and "Per the guide: Name 0 -> 2, …" (at most six each, the rest as "+ n").
function Window.TalentDiffText(diff)
  local function list(entries, name)
    local parts = {}
    for i, e in ipairs(entries) do
      if i > 6 then parts[#parts + 1] = L.SWITCH_MORE:format(#entries - 6); break end
      parts[#parts + 1] = L.SWITCH_RANK_CHANGE:format(name(e), e.rank, e.target)
    end
    return table.concat(parts, ", ")
  end
  local lines = {}
  if #diff.off > 0 then
    lines[#lines + 1] = L.SWITCH_RESET:format(list(diff.off, function(e)
      return e.name or (e.talent and Util.Text(e.talent.name)) or "?"
    end))
  end
  if #diff.want > 0 then
    lines[#lines + 1] = L.SWITCH_GUIDE_WANTS:format(list(diff.want, function(e) return talentInfo(e.talent) end))
  end
  if diff.unknown > 0 then lines[#lines + 1] = "|cffaaaaaa" .. L.SWITCH_TALENTS_UNKNOWN:format(diff.unknown) .. "|r" end
  return table.concat(lines, "\n")
end

function build.now(g, out)
  -- Guide possibly out of date, newer edition, missing pinned edition: one hint each, at the very top.
  for _, text in ipairs(ns.Guides.Notices(g)) do
    out[#out + 1] = { icon = ns.Media("icon", "tipp"), detail = "|cffffd100" .. text .. "|r",
      action = { L.WINDOW_SETTINGS, function() ns.Settings.Open() end } }
  end
  local state = Game.State()
  local level = state.level
  local open, checked = Tasks.Open(g, tasksFor(g), state)
  local now, catch, waiting = {}, {}, {}
  for _, t in ipairs(open) do
    if t.status == "petlevel" then waiting[#waiting + 1] = t
    elseif t.level >= level then now[#now + 1] = t
    else catch[#catch + 1] = t end
  end
  if #now == 0 and #catch == 0 then
    out[#out + 1] = { icon = ns.Media("icon", "status-erledigt"), frame = "gelernt",
      title = L.WINDOW_ALL_DONE:format(level) }
  end
  -- Talents spent differently from the guide (talent advisor, point 28): what to reset, what the guide wants.
  local diff = Window.TalentDiff(g, level)
  if diff and diff.move > 0 then
    out[#out + 1] = { icon = ns.Media("icon", "umskillen"), frame = "nachholen",
      title = L.SWITCH_TALENTS_OFF:format(diff.move), detail = Window.TalentDiffText(diff) }
  end
  if #now > 0 then
    out[#out + 1] = { header = L.WINDOW_NEXT }
    for i, t in ipairs(now) do
      out[#out + 1] = checkable(taskEntry(t, g, i == 1 and "naechster-schritt" or "empfohlen"), t, g, false)
    end
  end
  -- Notes without a checkbox at the player's level (e.g. class quest)
  local info = Tasks.Level(g, level)
  for _, it in ipairs(info.trainer) do
    if it["do"] == "info" then
      out[#out + 1] = { icon = ns.Media("icon", "lehrer"), title = L.STATUS_INFO, detail = Util.Text(it.note) }
    end
  end
  if #catch > 0 then
    out[#out + 1] = { header = L.WINDOW_CATCHUP }
    for _, t in ipairs(catch) do out[#out + 1] = checkable(taskEntry(t, g, "nachholen"), t, g, false) end
  end
  -- Ticked off by hand: at the bottom, greyed, the tick can be taken back.
  if #checked > 0 then
    out[#out + 1] = { header = L.CATCHUP_CHECKED_HEADER }
    for _, t in ipairs(checked) do
      local e = checkable(taskEntry(t, g, "gelernt"), t, g, true)
      e.action, e.title = nil, "|cffaaaaaa" .. (e.title or "") .. "|r"
      out[#out + 1] = e
    end
  end
  -- Pet abilities the pet is still too young for: grey, so nobody walks to the pet trainer for nothing.
  if #waiting > 0 then
    out[#out + 1] = { header = L.WINDOW_PET_WAITING }
    for _, t in ipairs(waiting) do out[#out + 1] = taskEntry(t, g, "gesperrt") end
  end
  -- Gold for the next trainer visit, when nothing is due right now (point 29). Due visits show it in their task.
  local visit = ns.Switch.NextVisit(g, level, Game.SpellKnown, ns.Switch.Price)
  if visit and not visit.due then
    out[#out + 1] = { icon = ns.Media("icon", "lehrer"), frame = "gesperrt",
      title = L.TRAINER_NEXT_VISIT:format(visit.level), detail = goldLine(visit.ids) }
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
    if lv.talent or #lv.trainer > 0 or #lv.pet > 0 or #lv.macros > 0 or #lv.tips > 0 or #lv.items > 0 then
      local head = L.LEVEL_HEADER:format(level)
      if level == state.level then head = head .. "  |cff7fd17f(" .. L.LEVEL_CURRENT .. ")|r" end
      out[#out + 1] = { header = head, level = level }
      if lv.talent then
        local name, icon = talentInfo(lv.talent)
        local r = state.talentRank(lv.talent)
        out[#out + 1] = { icon = icon or ns.Media("icon", "talentpunkt"),
          frame = levelFrame(level, state.level, r and r >= lv.rank, "learn"),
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
        -- Due by the player's level, but the pet is still too young: grey with a note.
        local petWait = not known and need and state.petLevel and need > state.petLevel
          and (frameSlug == "empfohlen" or frameSlug == "nachholen")
        local first = it.spells and it.spells[1]
        -- The summoned pet's family cannot learn it: grey (not available) with a note.
        local cannot = not known and first and petFamilyCannot(first)
        if petWait or cannot then frameSlug = "gesperrt" end
        local detail = L.PET_PREFIX .. " · " .. L[DO_TEXT[it["do"]]]
        local src = first and petSource(first) or ""
        if src ~= "" then detail = detail .. "\n" .. src end
        if cannot then detail = detail .. "\n|cffff9020" .. L.PET_FAMILY_CANNOT:format(cannot) .. "|r" end
        if petWait then detail = detail .. "\n" .. petWaitLine(need, state.petLevel) end
        if it.note then detail = detail .. "\n" .. Util.Text(it.note) end
        out[#out + 1] = { icon = (first and Game.SpellIcon(first)) or ns.Media("icon", "lehrer"), frame = frameSlug,
          title = first and spellsLabel(it.spells) or L.STATUS_INFO, detail = detail, spell = first }
      end
      for _, m in ipairs(lv.macros) do
        out[#out + 1] = { icon = firstSpellIcon(m.body) or ns.Media("icon", "makro"),
          title = L.TASK_MACRO:format(Game.MacroName(m)),
          detail = addLine(Util.Text(m.note), takenHint(m, g)), drag = macroDrag(m, g),
          tooltip = { Game.MacroName(m), L.MACRO_DRAG_HINT } }
      end
      for _, k in ipairs(lv.items) do
        out[#out + 1] = { icon = Game.ItemIcon(k.item) or ns.Media("icon", "ausruestung"),
          frame = levelFrame(level, state.level, Game.HasItem(k.item) == true, "learn"),
          title = L.TASK_ITEM:format(itemLabel(k)), detail = Util.Text(k.why) }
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
  local level = Game.Level()
  for _, m in ipairs(list) do
    local exists = Game.MacroExists(m)
    local detail = L.MACRO_FROM_LEVEL:format(m.level)
    -- A macro that replaces an existing Mentor macro updates that one (same slot): button "Update", not "Create".
    local upgrade = false
    if m.replaces then
      for _, o in ipairs(g.macros) do
        if o.key == m.replaces then
          local there = Game.MacroExists(o) == true
          -- Not created yet: say so, or "replaces Traps" next to "Create" reads like a mistake (play test 1.10.1).
          detail = detail .. " · " .. (there and L.MACRO_REPLACES or L.MACRO_REPLACES_MISSING):format(Game.MacroName(o))
          upgrade = upgrade or there
        end
      end
    end
    if m.note then detail = detail .. "\n" .. Util.Text(m.note) end
    detail = addLine(detail, takenHint(m, g))
    -- Created and on the bar: done (button refreshed). Created but not on the bar: "Drag to bar" button.
    local placed = exists and Game.MacroOnBar(m) ~= false
    local action
    if exists and not placed then action = { L.MACRO_PICKUP, macroDrag(m, g) }
    else action = { (exists or upgrade) and L.MACRO_UPDATE or L.MACRO_CREATE, macroAction(m, g) } end
    if exists and not placed then detail = detail .. "\n|cffff9020" .. L.MACRO_NOT_ON_BAR .. "|r" end
    out[#out + 1] = {
      icon = (type(m.icon) == "number" and m.icon) or firstSpellIcon(m.body) or ns.Media("icon", "makro"),
      -- Macros for a later level: grey (its spells are not learned yet), creating it early still works.
      frame = placed and "gelernt" or (exists and "nachholen" or (m.level > level and "gesperrt" or "empfohlen")),
      dim = not exists and m.level > level,
      title = Game.MacroName(m), detail = detail, action = action,
      drag = macroDrag(m, g),
      tooltip = { Game.MacroName(m), (exists and not placed) and L.MACRO_PICKUP_HINT or L.MACRO_DRAG_HINT } }
  end
  build.tools(out)
end

-- Mentor tools: addon functions as macros for the action bar (see Core/ToolMacros.lua).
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

-- Playstyle: explanation, rotation, stat priority and gear list (built in UI/Playstyle.lua).
function build.playstyle(g, out)
  if ns.PlaystyleTab then ns.PlaystyleTab.Build(g, out) end
end

function build.tips(g, out)
  for _, n in ipairs(g.notes or {}) do
    out[#out + 1] = { icon = ns.Media("icon", "tipp"), title = Util.Text(n.title), detail = Util.Text(n.text) }
  end
  if g.tips and #g.tips > 0 then
    out[#out + 1] = { header = L.WINDOW_TAB_LEVELS }
    for _, tp in ipairs(g.tips) do
      out[#out + 1] = { icon = ns.Media("icon", "tipp"), title = L.LEVEL_HEADER:format(tp.level),
        detail = Util.Text(tp.text) }
    end
  end
end

-- Tabs of modules (module interface, e.g. "Taming" from the hunter module) ----------

local function moduleTab(t) return ns.Modules and ns.Modules.Tab(t) end

-- A tab of a module that is not loaded (e.g. a saved "tame" on another class) counts as hidden.
local function tabVisible(t)
  if TAB_TEXT[t] then return true end
  local m = moduleTab(t)
  return m ~= nil and (not m.visible or m.visible() == true)
end

-- Core tabs first, then the tabs of loaded modules in the order they registered.
local function allTabs()
  local out = {}
  for _, t in ipairs(TABS) do out[#out + 1] = t end
  for _, m in ipairs(ns.Modules and ns.Modules.tabs or {}) do out[#out + 1] = m.key end
  return out
end

local function tabText(t)
  local m = moduleTab(t)
  return L[m and m.text or TAB_TEXT[t]]
end

-- Rows -----------------------------------------------------------------------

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
  -- Animated border (flipbook from Media/Flipbooks), if the client knows animations of type FlipBook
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
  -- A little room between lines: wrapped lines and a grey line after them touched (play test 1.10.0).
  if r.detail.SetSpacing then r.detail:SetSpacing(2) end
  r.action = W.Button(r, "", 96, 170)
  r.action:SetHeight(20)
  -- Tick box for ticking a task off by hand ("Now" tab)
  r.check = CreateFrame("CheckButton", nil, r, "UICheckButtonTemplate")
  r.check:SetSize(CHECK_SIZE, CHECK_SIZE)
  r.check:SetScript("OnClick", function(self) if self.func then self.func() end end)
  W.Tooltip(r.check, function(self) return { self.tipTitle, self.tip } end)
  r:SetScript("OnDragStart", function(self) if self.dragFunc then self.dragFunc() end end)
  r:SetScript("OnClick", function(self)
    -- Item rows: shift-click links the item in chat, ctrl-click shows it in the dressing room (game standard).
    if self.item and Game.ItemLink and HandleModifiedItemClick then
      local link = Game.ItemLink(self.item)
      if link and HandleModifiedItemClick(link) then return end
    end
    if self.dragFunc then self.dragFunc() end
  end)
  r:SetScript("OnEnter", function(self)
    if self.preview and ns.ModelPreview then
      ns.ModelPreview.Show(frame, self.preview, self.place, self.previewName, self.previewIcon)
    elseif self.item then
      GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
      if GameTooltip.SetItemByID then GameTooltip:SetItemByID(self.item) end
      GameTooltip:Show()
    elseif self.spell then
      GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
      if GameTooltip.SetSpellByID then GameTooltip:SetSpellByID(self.spell) end
      GameTooltip:Show()
    elseif self.tip then
      GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
      for i, line in ipairs(self.tip) do
        if i == 1 then GameTooltip:SetText(line, 1, 1, 1, 1, true)
        else GameTooltip:AddLine(line, nil, nil, nil, true) end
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

-- Set the border: animated if there is a flipbook for it, otherwise static.
-- Text colours of a list row: title like GameFontNormal (gold), detail like GameFontHighlightSmall (white), grey.
local TITLE_COLOR, DETAIL_COLOR, DIM_COLOR = { 1, 0.82, 0 }, { 1, 1, 1 }, { 0.55, 0.55, 0.55 }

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
      -- Set the button text first: the button fits its width to the text, and the text next to it follows that.
      -- e.actionWidth is the button's minimum width (default 96).
      if hasAction then
        r.action.minWidth = e.actionWidth or 96
        r.action.maxWidth = math.max(170, r.action.minWidth)
        r.action:SetText(e.action[1])
      end
      local textLeft = PAD + ICON + 10
      local checkWidth = e.check and (CHECK_SIZE + 4) or 0
      local textWidth = width - textLeft - PAD - checkWidth - (hasAction and (r.action:GetWidth() + 8) or 0)
      r.icon:SetTexture(e.icon or ns.Media("icon", "mentor"))
      setFrame(r, e.frame)
      -- Not available yet (grey frame, or e.dim): grey icon, text and button, so it stands apart from what is due
      -- now (play test 1.10.1: the grey frame alone was not enough). The button still works.
      local dim = e.dim == true or (e.dim == nil and e.frame == "gesperrt")
      if r.icon.SetDesaturated then r.icon:SetDesaturated(dim) end
      r.icon:SetAlpha(dim and 0.6 or 1)
      r.title:SetTextColor(unpack(dim and DIM_COLOR or TITLE_COLOR))
      r.detail:SetTextColor(unpack(dim and DIM_COLOR or DETAIL_COLOR))
      r.action:SetAlpha(dim and 0.6 or 1)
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
      if e.check then
        r.check:ClearAllPoints()
        r.check:SetPoint("TOPRIGHT", -PAD + 4, -2)
        r.check:SetChecked(e.check.on == true)
        r.check.func, r.check.tip, r.check.tipTitle = e.check.func, e.check.tip, e.check.title
        r.check:Show()
      else
        r.check:Hide()
      end
      if hasAction then
        r.action:SetScript("OnClick", e.action[2])
        r.action:ClearAllPoints()
        r.action:SetPoint("TOPRIGHT", -PAD - checkWidth, -4)
        r.action:Show()
      else
        r.action:Hide()
      end
      r.dragFunc = e.drag
      r.spell = e.spell
      r.item = e.item
      r.tip = e.tooltip
      r.preview, r.place, r.previewName, r.previewIcon = e.preview, e.place, e.previewName, e.previewIcon
      r:Show()
      y = y + h + 2
    end
  end
  for i = ri + 1, #rows do rows[i].anim:Stop(); rows[i]:Hide() end
  for i = hi + 1, #headers do headers[i]:Hide() end
  content:SetHeight(math.max(y, 1))
  return scrollTo
end

-- Layout ---------------------------------------------------------------------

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
  -- Another tab starts at the top; the scroll frame is shared and would keep the old position.
  if name ~= Window.tab and scroll then scroll:SetVerticalScroll(0) end
  Window.tab = name
  if MentorForeverDB then MentorForeverDB.tab = name end
  Window.Refresh(true)
end

-- Tab buttons are made on demand, so tabs of modules that load after the window get one too.
local function tabButton(t)
  if not frame.tabs[t] then
    local b = W.Button(frame, tabText(t), TAB_WIDTH)
    b:SetScript("OnClick", function() setTab(t) end)
    frame.tabs[t] = b
  end
  return frame.tabs[t]
end

-- Tabs side by side, all the same width and font. They are as wide as the longest label needs (at least
-- TAB_WIDTH) as far as the window allows; below TAB_MIN_WIDTH they go into two rows. When the longest label does
-- not fit, all labels get the small font together (play test 1.10.0: one tab in a smaller font looked broken).
local function layoutTabs(top)
  local shown = {}
  for _, t in ipairs(allTabs()) do
    if tabVisible(t) then shown[#shown + 1] = t else tabButton(t):Hide() end
  end
  local avail = (frame:GetWidth() or DEFAULT.w) - 24
  local need = TAB_MIN_WIDTH
  for _, t in ipairs(shown) do need = math.max(need, W.NeededWidth(tabButton(t))) end
  local function widthFor(n) return math.floor((avail - TAB_GAP * (n - 1)) / n) end
  -- Too many tabs for one row (e.g. hunters with Taming and Pets): two rows, the list moves down.
  local perRow = #shown
  if #shown > 1 and widthFor(#shown) < TAB_MIN_WIDTH then perRow = math.ceil(#shown / 2) end
  local w = math.min(math.max(TAB_WIDTH, need), widthFor(perRow))
  local small = w < need
  local prev, rowStart
  for i, t in ipairs(shown) do
    local b = tabButton(t)
    b:ClearAllPoints()
    -- Fixed width for W.Button: the text gets smaller or truncated if needed, the button does not get wider.
    b.minWidth, b.maxWidth, b.smallFont = w, w, small
    W.FitButton(b)
    if i == 1 then b:SetPoint("TOPLEFT", 12, top); rowStart = b
    elseif (i - 1) % perRow == 0 then b:SetPoint("TOPLEFT", rowStart, "BOTTOMLEFT", 0, -2); rowStart = b
    else b:SetPoint("LEFT", prev, "RIGHT", TAB_GAP, 0) end
    b:Show()
    prev = b
  end
  if scroll then
    scroll:SetPoint("TOPLEFT", 10, top - 28 - (perRow < #shown and TAB_ROW_HEIGHT or 0))
  end
end

-- Header line: level, class, guide and its stamp. When it is too long for one line, the stamp moves to a second
-- line instead of breaking somewhere inside it. Returns where the tabs start (below the header).
local function layoutHeader(main, stamp)
  local sub = frame.sub
  local full = stamp and (main .. "  |cffaaaaaa(" .. stamp .. ")|r") or main
  sub:SetText(full)
  local width = sub:GetWidth() or 0
  if stamp and width > 0 and sub.GetUnboundedStringWidth and sub:GetUnboundedStringWidth() > width then
    sub:SetText(main .. "\n|cffaaaaaa(" .. stamp .. ")|r")
  end
  local h = math.max(HEADER_LINE, math.ceil(sub:GetStringHeight() or HEADER_LINE))
  return -(32 + h + 8)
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
  -- Find trainer: left click class trainer, right click pet trainer (hunters)
  frame.trainer = CreateFrame("Button", nil, frame)
  frame.trainer:SetSize(20, 20)
  frame.trainer:SetPoint("RIGHT", frame.gear, "LEFT", -6, 0)
  frame.trainer:RegisterForClicks("LeftButtonUp", "RightButtonUp")
  frame.trainer.icon = frame.trainer:CreateTexture(nil, "ARTWORK")
  frame.trainer.icon:SetAllPoints()
  frame.trainer:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
  frame.trainer:SetScript("OnClick", function(_, btn)
    ns.Trainers.FindAndMark(btn == "RightButton" and "pet" or "class")
  end)
  W.Tooltip(frame.trainer, function()
    local lines = { L.BTN_FIND_TRAINER, L.TRAINER_FIND_LEFT }
    if Game.Class() == "HUNTER" then lines[#lines + 1] = L.TRAINER_FIND_RIGHT end
    return lines
  end)
  -- Feedback: window with links to copy and info block (UI/Feedback.lua)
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
  for _, t in ipairs(TABS) do tabButton(t) end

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

-- Entries of a tab for the active guide (also for tests).
function Window.Entries(tab)
  local g = guide()
  local entries = {}
  local m = moduleTab(tab)
  if m then
    m.build(entries) -- module tabs need no guide
  elseif tab and not TAB_TEXT[tab] then
    return entries -- tab of a module that is not loaded
  elseif not g then
    local msg = L.WINDOW_NO_GUIDE
    if ns.moduleProblem then msg = L.WINDOW_MODULE_OFF:format(ns.moduleProblem) .. "\n\n" .. msg end
    if ns.moduleMissing then msg = L.WINDOW_MODULE_MISSING:format(ns.moduleMissing) .. "\n\n" .. msg end
    entries[1] = { icon = ns.Media("icon", "mentor"), detail = msg,
      action = { L.WINDOW_SETTINGS, function() ns.Settings.Open() end } }
  else
    build[tab or "now"](g, entries)
  end
  return entries
end

-- Redraw. Without "now" at most five times per second.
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
  frame.titleText:SetText(L.WINDOW_TITLE)
  frame.logo:SetTexture(ns.Media("icon", "mentor"))
  frame.trainer.icon:SetTexture(ns.Media("icon", "lehrer-finden"))
  frame.feedback.icon:SetTexture(ns.Media("icon", "feedback"))
  -- Labels first (the language may have changed), then the layout measures them.
  for _, t in ipairs(allTabs()) do
    local b = tabButton(t)
    b:SetText(tabText(t))
    if t == Window.tab then b:LockHighlight() else b:UnlockHighlight() end
  end
  local g = guide()
  local stamp = g and ns.Guides.StampText(g)
  layoutTabs(layoutHeader(L.WINDOW_HEADER:format(Game.Level(), Game.ClassName() or "")
    .. (g and ("  ·  " .. Util.Text(g.title)) or ""), stamp))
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

-- Number of open tasks, e.g. for the minimap button
function Window.OpenCount()
  local g = guide()
  if not g then return 0 end
  return #Tasks.Open(g, tasksFor(g), Game.State())
end
