-- Mentor Forever: class quests by level, the "Quests" tab. The chains live in the data module
-- (MentorForever_Data.ClassQuests), progress comes from the quest log (C_QuestLog). The tab registers through the
-- module interface, so a class only needs data to get its quests listed.
local _, ns = ...
local L, Util, Game = ns.L, ns.Util, ns.Game

local ClassQuests = {}
ns.ClassQuests = ClassQuests

-- Pure logic (tested without the game) ----------------------------------------
-- q = { done = function(id), on = function(id), complete = function(id) } answers questions about the quest log.

local function questIds(step)
  if type(step.quests) == "table" then return step.quests end
  return { step.quest }
end
ClassQuests.QuestIds = questIds

-- State of one step: "done", "turnin" (objectives finished), "active" (in the quest log) or "open";
-- second value: the quest ID that is in the log.
function ClassQuests.StepState(step, q)
  local ids = questIds(step)
  for _, id in ipairs(ids) do
    if q.done(id) then return "done", id end
  end
  for _, id in ipairs(ids) do
    if q.on(id) then return q.complete(id) and "turnin" or "active", id end
  end
  return "open"
end

-- States of all steps and the index of the next step (nil when the chain is done). A step that has started means
-- the earlier ones lie behind the player: breadcrumbs can be skipped and need not be flagged as completed.
function ClassQuests.Progress(chain, q)
  local states, ids = {}, {}
  for i, step in ipairs(chain.steps) do states[i], ids[i] = ClassQuests.StepState(step, q) end
  local later = false
  for i = #states, 1, -1 do
    if later then states[i] = "done" end
    if states[i] ~= "open" then later = true end
  end
  for i, s in ipairs(states) do
    if s ~= "done" then return states, i, ids end
  end
  return states, nil, ids
end

-- "done", "closed" (not available in Forever yet), "later" (level too low) or "now".
function ClassQuests.Status(chain, nextStep, level)
  if not nextStep then return "done" end
  if chain.closed then return "closed" end
  if level < chain.level then return "later" end
  return "now"
end

local function validChain(c)
  return type(c) == "table" and type(c.key) == "string" and type(c.class) == "string"
    and type(c.level) == "number" and type(c.steps) == "table" and #c.steps > 0
end

local function hasRace(c, race)
  if type(c.races) ~= "table" then return true end
  for _, r in ipairs(c.races) do
    if r == race then return true end
  end
  return false
end

-- Skyborne play on both factions, so a chain they share with one faction's races names that faction.
local function hasFaction(c, faction)
  return c.faction == nil or faction == nil or faction == "Neutral" or c.faction == faction
end

-- The chains for a class, race and faction ("Alliance", "Horde"; nil: any), lowest level first.
function ClassQuests.ForPlayer(chains, class, race, faction)
  local out = {}
  for _, c in ipairs(type(chains) == "table" and chains or {}) do
    if validChain(c) and c.class == class and hasRace(c, race) and hasFaction(c, faction) then out[#out + 1] = c end
  end
  table.sort(out, function(a, b)
    if a.level ~= b.level then return a.level < b.level end
    return a.key < b.key
  end)
  return out
end

-- Game access ----------------------------------------------------------------

local function data()
  local d, why = ns.Data.Load()
  if not d then return nil, why end
  if type(d.ClassQuests) ~= "table" or type(d.ClassQuests.Chains) ~= "table" then return nil, "missing" end
  return d
end

local function askLog(fn, id)
  return C_QuestLog and Util.Try(C_QuestLog[fn], id) == true
end

-- The quest log of the character (C_QuestLog, documented for Forever).
ClassQuests.Log = {
  done = function(id) return askLog("IsQuestFlaggedCompleted", id) end,
  on = function(id) return askLog("IsOnQuest", id) end,
  complete = function(id) return askLog("IsComplete", id) or askLog("ReadyForTurnIn", id) end,
}

-- NPCs: a number is an NPC ID (trainer list first, then Npcs and Taming), a string a key in Npcs.
local npcIndex
local function npcInfo(d, ref)
  local cq = d.ClassQuests
  if type(ref) == "string" then return type(cq.Npcs) == "table" and cq.Npcs[ref] or nil end
  if type(ref) ~= "number" then return nil end
  if not npcIndex then
    npcIndex = {}
    for _, t in ipairs(d.Trainers or {}) do
      if type(t) == "table" and type(t.npc) == "number" and not npcIndex[t.npc] then npcIndex[t.npc] = t end
    end
    for _, n in pairs(cq.Npcs or {}) do
      if type(n) == "table" and type(n.npc) == "number" and not npcIndex[n.npc] then npcIndex[n.npc] = n end
    end
  end
  return npcIndex[ref]
end

-- A beast to tame may have spots in Taming.lua; those win over an entry without a place.
local tamingIndex
local function tamingPlace(d, npc)
  if type(npc) ~= "number" then return nil end
  if not tamingIndex then
    tamingIndex = {}
    for _, e in ipairs(d.Taming or {}) do
      if type(e) == "table" and type(e.npc) == "number" then tamingIndex[e.npc] = e end
    end
  end
  local e = tamingIndex[npc]
  if not e then return nil end
  local p = type(e.spots) == "table" and e.spots[1] or e
  return p.map, p.x, p.y
end

local function place(d, info)
  if not info then return nil end
  local map, x, y = info.map, info.x, info.y
  if not (x and y) then
    local tm, tx, ty = tamingPlace(d, info.npc)
    if tm then map, x, y = tm, tx, ty end
  end
  return map, x, y
end

local function placeText(map, x, y)
  if type(map) ~= "number" then return nil end
  if ns.Data.ValidPlace(map, x, y) then return ("%s %.1f, %.1f"):format(ns.Data.MapName(map), x * 100, y * 100) end
  return ns.Data.MapName(map)
end

-- A name the game could not give: the English name from the data, marked as such on other clients.
local function fallbackName(name)
  if not name then return nil end
  if Util.LanguageCode() == "en" then return name end
  return L.CLASSQUEST_NAME_EN:format(name)
end

local function npcName(info)
  if not info then return "?" end
  return (type(info.npc) == "number" and ns.Data.NpcName(info.npc)) or fallbackName(info.name and info.name.enUS)
    or "?"
end

-- Quest and item data Mentor asked the game for: each ID once ("waiting", then "done"). Only an answer for one of
-- them redraws the tab, so an ID the client cannot load does not redraw it over and over (rule P1).
local requested = { quest = {}, item = {} }
local function request(kind, id, fn)
  if requested[kind][id] then return end
  requested[kind][id] = "waiting"
  Util.Try(fn, id)
end

-- For QUEST_DATA_LOAD_RESULT / ITEM_DATA_LOAD_RESULT: true if Mentor was waiting for exactly this ID.
function ClassQuests.DataArrived(kind, id)
  local t = requested[kind]
  if not (t and t[id] == "waiting") then return false end
  t[id] = "done"
  return true
end

local function questName(step, id)
  local title = C_QuestLog and Util.Try(C_QuestLog.GetTitleForQuestID, id)
  if type(title) == "string" and title ~= "" then return title end
  if C_QuestLog then request("quest", id, C_QuestLog.RequestLoadQuestByID) end
  return fallbackName(step.name and step.name.enUS) or ("#" .. tostring(id))
end

local function itemName(id)
  local name = C_Item and Util.Try(C_Item.GetItemNameByID, id)
  if type(name) == "string" and name ~= "" then return name end
  if C_Item then request("item", id, C_Item.RequestLoadItemDataByID) end
  return L.CLASSQUEST_ITEM_ID:format(id)
end

-- Objective lines from the game while the quest is in the log, with progress; nil otherwise.
local function objectives(id)
  local list = C_QuestLog and Util.Try(C_QuestLog.GetQuestObjectives, id)
  if type(list) ~= "table" or #list == 0 then return nil end
  local lines = {}
  for _, o in ipairs(list) do
    if type(o) == "table" and type(o.text) == "string" and o.text ~= "" then
      lines[#lines + 1] = (o.finished and "|cff7fd17f" or "") .. o.text .. (o.finished and "|r" or "")
    end
  end
  return #lines > 0 and table.concat(lines, "\n") or nil
end

local function itemsText(items)
  local parts = {}
  for _, it in ipairs(items) do
    if type(it) == "table" and type(it.id) == "number" then
      parts[#parts + 1] = L.CLASSQUEST_ITEM_COUNT:format(it.count or 1, itemName(it.id))
    end
  end
  return table.concat(parts, ", ")
end

-- What to do now and where: text, NPC info for the waypoint.
local function stepTask(d, step, state, id)
  local giver, turnin = npcInfo(d, step.giver), npcInfo(d, step.turnin or step.giver)
  if state == "turnin" then return L.CLASSQUEST_TURNIN:format(npcName(turnin)), turnin end
  if state == "active" then
    local tame = npcInfo(d, step.tame)
    local goal = objectives(id)
    if not goal then
      if tame then goal = L.CLASSQUEST_TAME:format(npcName(tame))
      elseif type(step.items) == "table" then goal = L.CLASSQUEST_ITEMS:format(itemsText(step.items))
      elseif step.kill then goal = L.CLASSQUEST_KILL
      else goal = L.CLASSQUEST_TALK:format(npcName(turnin)) end
    end
    if tame and place(d, tame) then return goal, tame end
    if not (tame or step.items or step.kill) then return goal, turnin end
    return goal, nil
  end
  if type(step.startItem) == "number" then return L.CLASSQUEST_START_ITEM:format(itemName(step.startItem)), nil end
  if giver and step.giver then return L.CLASSQUEST_ACCEPT:format(npcName(giver)), giver end
  return L.CLASSQUEST_TALK:format(npcName(turnin)), turnin
end

local function checkNote(d, chain, step)
  if chain.check or step.check then return true end
  for _, ref in ipairs({ step.giver, step.turnin, step.tame }) do
    local info = npcInfo(d, ref)
    if info and info.check then return true end
  end
  return false
end

local STEP_ICON = { done = "status-erledigt", next = "status-lernen", open = "plan-leveln" }

local function stepEntry(d, chain, status, i, nextStep, states, ids)
  local step, state = chain.steps[i], states[i]
  local id = ids[i] or questIds(step)[1]
  local isNext = i == nextStep
  local e = { title = questName(step, id) }
  if state == "done" then
    e.icon, e.frame, e.detail = ns.Media("icon", STEP_ICON.done), "gelernt", L.CLASSQUEST_DONE
    return e
  end
  local text, target = stepTask(d, step, state, id)
  local lines = { text }
  if step.fromTrainer then lines[#lines + 1] = L.CLASSQUEST_FROM_TRAINER end
  if step.dungeon then lines[#lines + 1] = L.CLASSQUEST_DUNGEON end
  if type(step.rewards) == "table" and #step.rewards > 0 then
    local names = {}
    for _, r in ipairs(step.rewards) do names[#names + 1] = itemName(r) end
    lines[#lines + 1] = L.CLASSQUEST_REWARDS:format(table.concat(names, ", "))
  end
  local map, x, y = place(d, target)
  local where = placeText(map, x, y)
  if where then lines[#lines + 1] = where end
  if checkNote(d, chain, step) then lines[#lines + 1] = "|cffaaaaaa" .. L.TRAINER_UNVERIFIED .. "|r" end
  e.detail = table.concat(lines, "\n")
  e.icon = ns.Media("icon", isNext and STEP_ICON.next or STEP_ICON.open)
  if isNext then e.frame = status == "now" and "naechster-schritt" or "gesperrt" end
  if ns.Data.ValidPlace(map, x, y) then
    local title = npcName(target)
    -- A new target replaces an older "Find trainer" route, so reaching a trainer later does not clear this marker.
    e.action = { L.BTN_WAYPOINT, function() ns.Travel.GoTo(map, x, y, title) end }
  end
  return e
end

local function chainTitle(chain)
  for _, step in ipairs(chain.steps) do
    for _, id in ipairs(questIds(step)) do
      if id == chain.title then return questName(step, id) end
    end
  end
  return questName(chain.steps[1], questIds(chain.steps[1])[1])
end

-- Tab -------------------------------------------------------------------------

-- Chains the player unfolded in this session (chain key -> true); folded again after a reload.
ClassQuests.unfolded = {}

-- Visible when the data module has chains for the player's class. Cached per class once the data is loaded.
local visibleFor = {}
function ClassQuests.Visible()
  local class = Game.Class()
  if not class then return false end
  if visibleFor[class] ~= nil then return visibleFor[class] end
  local d = data()
  if not d then return false end
  local found = false
  for _, c in ipairs(d.ClassQuests.Chains) do
    if validChain(c) and c.class == class then found = true; break end
  end
  visibleFor[class] = found
  return found
end

function ClassQuests.Build(out, q)
  out[#out + 1] = { icon = ns.Media("icon", "plan-leveln"), title = L.CLASSQUEST_TITLE, detail = L.CLASSQUEST_INTRO }
  local d, why = data()
  if not d then
    out[#out + 1] = { detail = why == "combat" and L.TAMING_ERR_COMBAT or L.TRAINER_ERR_DATA }
    return
  end
  local faction = UnitFactionGroup and UnitFactionGroup("player") or nil
  local chains = ClassQuests.ForPlayer(d.ClassQuests.Chains, Game.Class(), Game.Race(), faction)
  if #chains == 0 then
    out[#out + 1] = { detail = L.CLASSQUEST_NONE }
    return
  end
  q = q or ClassQuests.Log
  local level = Game.Level()
  local finished = {}
  for _, chain in ipairs(chains) do
    local states, nextStep, ids = ClassQuests.Progress(chain, q)
    local status = ClassQuests.Status(chain, nextStep, level)
    if status == "done" then
      finished[#finished + 1] = chain
    else
      out[#out + 1] = { header = L.CLASSQUEST_HEADER:format(chain.level, chainTitle(chain)) }
      -- Chains for later levels or not open yet stay folded: one line with the quest count, the steps on demand.
      local folded = status ~= "now" and not ClassQuests.unfolded[chain.key]
      if status ~= "now" then
        local e = { frame = "gesperrt", detail = L.CLASSQUEST_FROM_LEVEL:format(chain.level),
          icon = ns.Media("icon", "stufenaufstieg") }
        if status == "closed" then
          e.icon = ns.Media("icon", "status-ueberspringen")
          e.detail = "|cffaaaaaa" .. L.CLASSQUEST_CLOSED:format(chain.closed.date or "?") .. "|r"
        end
        e.detail = e.detail .. "\n" .. L.CLASSQUEST_STEP_COUNT:format(#chain.steps)
        e.action = { folded and L.CLASSQUEST_SHOW_STEPS or L.CLASSQUEST_HIDE_STEPS, function()
          ClassQuests.unfolded[chain.key] = folded or nil
          ns.Window.Refresh(true)
        end }
        out[#out + 1] = e
      end
      if not folded then
        for i = 1, #chain.steps do out[#out + 1] = stepEntry(d, chain, status, i, nextStep, states, ids) end
      end
    end
  end
  if #finished > 0 then
    out[#out + 1] = { header = L.CLASSQUEST_FINISHED }
    for _, chain in ipairs(finished) do
      out[#out + 1] = { icon = ns.Media("icon", STEP_ICON.done), frame = "gelernt", title = chainTitle(chain),
        detail = L.CLASSQUEST_CHAIN_DONE:format(chain.level) }
    end
  end
end

-- Quest log changes and names that arrive later redraw the tab while it is open (Window.Refresh is throttled).
local events = CreateFrame("Frame")
events:SetScript("OnEvent", function(_, event, id)
  if event == "QUEST_DATA_LOAD_RESULT" and not ClassQuests.DataArrived("quest", id) then return end
  if event == "ITEM_DATA_LOAD_RESULT" and not ClassQuests.DataArrived("item", id) then return end
  if ns.Window and ns.Window.IsShown() and ns.Window.tab == "quests" then ns.Window.Refresh() end
end)
for _, e in ipairs({ "QUEST_ACCEPTED", "QUEST_TURNED_IN", "QUEST_REMOVED", "QUEST_LOG_UPDATE",
  "QUEST_DATA_LOAD_RESULT", "ITEM_DATA_LOAD_RESULT" }) do
  pcall(events.RegisterEvent, events, e)
end

local function openTab()
  if ClassQuests.Visible() then ns.Window.Show("quests") else Util.Print(L.CLASSQUEST_NONE) end
end

ns.RegisterModule({
  name = "classquests",
  api = 1,
  version = ns.VERSION,
  tabs = { { key = "quests", text = "WINDOW_TAB_QUESTS", visible = ClassQuests.Visible,
    build = function(out) ClassQuests.Build(out) end } },
  -- rule T1: German command alias, typed by players, not shown
  commands = { { words = { "quests", "quest", "klassenquests" }, run = openTab } }, -- rule T1
})
