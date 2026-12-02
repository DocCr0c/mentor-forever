-- Mentor: builds per-level tasks from a guide and ticks them off automatically.
-- Mentor reads from the game whether a task is done (spell known, talent rank, macro present). The player may
-- also tick a task off by hand (Tasks.SetChecked), e.g. a spell they skip on purpose.
local _, ns = ...
local Tasks = {}
ns.Tasks = Tasks

-- Keys: p:<level> talent point, t:<level> trainer, a:<level> pet abilities, m:<macro>, i:<item ID> key item
function Tasks.Build(g)
  local out = {}
  local byKey = {}
  for _, t in ipairs(g.talents or {}) do byKey[t.key] = t end
  local trainerAt, petAt = {}, {}
  for _, lv in ipairs(g.trainer or {}) do trainerAt[lv.level] = lv end
  for _, lv in ipairs(g.petAbilities or {}) do petAt[lv.level] = lv end
  local function learnItems(lv)
    local learn = {}
    for _, it in ipairs(lv and lv.items or {}) do if it["do"] == "learn" then learn[#learn + 1] = it end end
    return learn
  end
  local macrosAt = {}
  for _, m in ipairs(g.macros or {}) do
    macrosAt[m.level] = macrosAt[m.level] or {}
    table.insert(macrosAt[m.level], m)
  end
  local itemsAt = {}
  for _, k in ipairs(g.keyItems or {}) do
    itemsAt[k.level] = itemsAt[k.level] or {}
    table.insert(itemsAt[k.level], k)
  end
  local counts = {}
  for level = 1, 60 do
    local key = level >= 10 and g.talentOrder and g.talentOrder[level - 9]
    if key and byKey[key] then
      counts[key] = (counts[key] or 0) + 1
      out[#out + 1] = { key = "p:" .. level, level = level, kind = "talent", talent = byKey[key], rank = counts[key] }
    end
    local learn = learnItems(trainerAt[level])
    if #learn > 0 then out[#out + 1] = { key = "t:" .. level, level = level, kind = "trainer", items = learn } end
    learn = learnItems(petAt[level])
    if #learn > 0 then out[#out + 1] = { key = "a:" .. level, level = level, kind = "pet", items = learn } end
    for _, m in ipairs(macrosAt[level] or {}) do
      out[#out + 1] = { key = "m:" .. m.key, level = level, kind = "macro", macro = m }
    end
    for _, k in ipairs(itemsAt[level] or {}) do
      out[#out + 1] = { key = "i:" .. k.item, level = level, kind = "item", keyItem = k }
    end
  end
  return out
end

-- Is something from the guide with this level due yet? Only what fits the player's level: everything up to and
-- including the player's level, nothing above (also below level 10). Same for the "Now" tab and the level book.
function Tasks.IsDue(taskLevel, level)
  return type(taskLevel) == "number" and type(level) == "number" and taskLevel <= level
end

-- Due tasks up to the player's level. A replaced macro drops out as soon as its replacement is due.
function Tasks.Due(g, tasks, level)
  local replacedBy = {}
  -- Several macros may replace the same one; the earliest replacement counts.
  for _, m in ipairs(g.macros or {}) do
    local r = m.replaces and replacedBy[m.replaces]
    if m.replaces and (not r or (tonumber(m.level) or 0) < (tonumber(r.level) or 0)) then replacedBy[m.replaces] = m end
  end
  local out = {}
  for _, t in ipairs(tasks) do
    if Tasks.IsDue(t.level, level) then
      local r = t.kind == "macro" and replacedBy[t.macro.key]
      if not (r and Tasks.IsDue(r.level, level)) then out[#out + 1] = t end
    end
  end
  return out
end

-- How a task checks its spells: pet abilities via petKnown, everything else via spellKnown.
local function knownCheck(t, state)
  if t.kind == "pet" then return state.petKnown end
  return state.spellKnown
end

-- State of a task: "done", "open" or "unknown" (the game gives no answer).
-- state: { level, spellKnown(id) -> true/false/nil, petKnown(id) -> true/nil, talentRank(talent) -> number/nil,
--          macroExists(macro) -> true/false/nil, macroOnBar(macro) -> true/false/nil,
--          petLevel (level of the summoned pet or nil), petNeed(id) -> required pet level or nil }
-- Pet tasks also have "teach" (bought, still to teach), "petlevel" (pet still too young)
-- and "nopet" (no pet summoned).
-- A macro only counts as done once it is created and on an action bar. Created but not on a bar, it stays
-- open (the window then offers "Drag to bar"). Without an answer about the bars, "created" counts.
function Tasks.Status(t, state)
  if t.kind == "talent" then
    local r = state.talentRank and state.talentRank(t.talent)
    if r == nil then return "unknown" end
    return r >= t.rank and "done" or "open"
  elseif t.kind == "pet" then
    -- Two steps: buy from the pet trainer (petBought), then teach the pet (petKnown).
    -- Both only work once the pet has the required level (Tasks.PetWaiting). Without a summoned pet
    -- Mentor knows neither its level nor what it already knows: status "nopet".
    local missing, teach, waiting = Tasks.MissingSpells(t, state), Tasks.ToTeach(t, state), Tasks.PetWaiting(t, state)
    if #missing == 0 and #teach == 0 and #waiting == 0 then return "done" end
    if state.petLevel == nil and state.petNeed then return "nopet" end
    if #missing > 0 then return "unknown" end
    if #teach > 0 then return "teach" end
    return "petlevel"
  elseif t.kind == "trainer" then
    local unknown = false
    local known = knownCheck(t, state)
    for _, it in ipairs(t.items) do
      for _, id in ipairs(it.spells or {}) do
        local k = known and known(id)
        if k == false then return "open" end
        if k == nil then unknown = true end
      end
    end
    return unknown and "unknown" or "done"
  elseif t.kind == "item" then
    local have = state.hasItem and state.hasItem(t.keyItem.item)
    if have == nil then return "unknown" end
    return have and "done" or "open"
  elseif t.kind == "macro" then
    local e = state.macroExists and state.macroExists(t.macro)
    if e == nil then return "unknown" end
    if not e then return "open" end
    local bar = state.macroOnBar and state.macroOnBar(t.macro)
    if bar == false then return "open" end
    return "done"
  end
  return "unknown"
end

-- Ticks set by hand: MentorForeverCharDB.checked[guide ID][task key] = true (rule S1: nil means none).
local function checkedFor(g, create)
  local char = MentorForeverCharDB
  local id = type(g) == "table" and g.id
  if not (char and id) then return nil end
  if type(char.checked) ~= "table" then
    if not create then return nil end
    char.checked = {}
  end
  if type(char.checked[id]) ~= "table" then
    if not create then return nil end
    char.checked[id] = {}
  end
  return char.checked[id]
end

function Tasks.IsChecked(g, t)
  local c = checkedFor(g)
  return c ~= nil and type(t) == "table" and c[t.key] == true
end

function Tasks.SetChecked(g, t, on)
  local c = checkedFor(g, on)
  if c and type(t) == "table" and t.key then c[t.key] = on and true or nil end
end

-- Open due tasks, oldest first. Tasks without an answer count as open; tasks ticked off by hand do not.
-- Second result: the due tasks ticked off by hand that the game does not report as done yet.
-- A tick on a task the game reports as done is no longer needed and is removed.
function Tasks.Open(g, tasks, state)
  local out, checked = {}, {}
  for _, t in ipairs(Tasks.Due(g, tasks, state.level)) do
    local s = Tasks.Status(t, state)
    t.status = s
    if s == "done" then
      if Tasks.IsChecked(g, t) then Tasks.SetChecked(g, t, false) end
    elseif Tasks.IsChecked(g, t) then checked[#checked + 1] = t
    else out[#out + 1] = t end
  end
  return out, checked
end

-- Is the pet's level high enough for this pet ability? true if the game gives no answer
-- (no pet out or required level unknown): then the "nopet" status or the game itself decides.
local function petReady(id, state)
  local need = state.petNeed and state.petNeed(id)
  if type(need) ~= "number" or type(state.petLevel) ~= "number" then return true, need end
  return need <= state.petLevel, need
end

-- Single spells of a trainer task that are still missing (for the "still to learn" display).
-- For pet abilities: not bought yet (neither bought nor taught to the pet) and already available for the
-- pet's level. Tasks.PetWaiting returns what waits for a higher pet level.
function Tasks.MissingSpells(t, state)
  local out = {}
  local known = knownCheck(t, state)
  for _, it in ipairs(t.items or {}) do
    for _, id in ipairs(it.spells or {}) do
      local have = known and known(id) == true
      if not have and t.kind == "pet" and state.petBought then have = state.petBought(id) == true end
      if not have and (t.kind ~= "pet" or petReady(id, state)) then out[#out + 1] = id end
    end
  end
  return out
end

-- Pet abilities the hunter has already bought but not yet taught to the pet
-- (only those the pet is old enough for).
function Tasks.ToTeach(t, state)
  local out = {}
  if t.kind ~= "pet" or not state.petBought then return out end
  for _, it in ipairs(t.items or {}) do
    for _, id in ipairs(it.spells or {}) do
      if state.petBought(id) == true and not (state.petKnown and state.petKnown(id) == true)
        and petReady(id, state) then
        out[#out + 1] = id
      end
    end
  end
  return out
end

-- Pet abilities of a task the pet is still too young for (not taught yet).
-- Returns (list of spell IDs, lowest required pet level); empty without a pet or without level data.
function Tasks.PetWaiting(t, state)
  local out, minNeed = {}, nil
  if t.kind ~= "pet" then return out end
  for _, it in ipairs(t.items or {}) do
    for _, id in ipairs(it.spells or {}) do
      local knows = state.petKnown and state.petKnown(id) == true
      local ready, need = petReady(id, state)
      if not knows and not ready then
        out[#out + 1] = id
        if not minNeed or need < minNeed then minNeed = need end
      end
    end
  end
  return out, minNeed
end

-- Everything the guide says about one level (for the level book).
function Tasks.Level(g, level)
  local res = { level = level, trainer = {}, pet = {}, macros = {}, tips = {}, items = {} }
  local key = level >= 10 and g.talentOrder and g.talentOrder[level - 9]
  if key then
    local n = 0
    for i = 1, level - 9 do if g.talentOrder[i] == key then n = n + 1 end end
    for _, t in ipairs(g.talents or {}) do if t.key == key then res.talent = t; res.rank = n end end
  end
  for _, lv in ipairs(g.trainer or {}) do if lv.level == level then res.trainer = lv.items end end
  for _, lv in ipairs(g.petAbilities or {}) do if lv.level == level then res.pet = lv.items end end
  for _, m in ipairs(g.macros or {}) do if m.level == level then res.macros[#res.macros + 1] = m end end
  for _, tp in ipairs(g.tips or {}) do if tp.level == level then res.tips[#res.tips + 1] = tp end end
  for _, k in ipairs(g.keyItems or {}) do if k.level == level then res.items[#res.items + 1] = k end end
  return res
end
