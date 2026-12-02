-- Mentor Forever: logic of the playstyle part of a guide (1.7.0): which rotation, stat priority and gear group
-- apply at a level, and what the player already has of the recommended gear.
-- Pure functions: the game is passed in (owned(id) -> "equipped"/"bags"/"bank"/false/nil), see UI/Playstyle.lua.
local _, ns = ...
local Playstyle = {}
ns.Playstyle = Playstyle

-- Indexes of the entries in list that apply at level: all entries with the highest level <= level (several
-- entries share level 60 when a guide has two roles there). Empty below the first entry.
function Playstyle.Current(list, level)
  local best
  for _, e in ipairs(list or {}) do
    if type(e.level) == "number" and e.level <= level and (not best or e.level > best) then best = e.level end
  end
  local out = {}
  if not best then return out end
  for i, e in ipairs(list) do
    if e.level == best then out[#out + 1] = i end
  end
  return out
end

-- Set of the indexes from Current, for quick look-ups while drawing.
function Playstyle.CurrentSet(list, level)
  local set = {}
  for _, i in ipairs(Playstyle.Current(list, level)) do set[i] = true end
  return set
end

-- State of one gear entry:
--   "equipped"  the recommended item is worn
--   "alt"       an alternative is worn (good enough)
--   "better"    the player wears something at least as good in the slot (only with better, see WornBetterFor)
--   "bags"      the recommended item or an alternative is in the bags or the bank, but not worn
--   "missing"   none of them
--   "unknown"   the game gave no answer
-- Second value: the item ID the state is about. better(it) is optional and answers the worn item ID or nil.
function Playstyle.ItemState(it, owned, better)
  local main = owned(it.item)
  if main == "equipped" then return "equipped", it.item end
  local carried = (main == "bags" or main == "bank") and it.item or nil
  local unknown = main == nil
  for _, id in ipairs(it.alt or {}) do
    local s = owned(id)
    if s == "equipped" then return "alt", id end
    if (s == "bags" or s == "bank") and not carried then carried = id end
    if s == nil then unknown = true end
  end
  local worn = better and better(it)
  if worn then return "better", worn end
  if carried then return "bags", carried end
  if unknown then return "unknown", it.item end
  return "missing", it.item
end

-- How many entries of a gear group are covered (recommended item, alternative or something at least as good worn),
-- and how many there are. better as in ItemState (optional).
function Playstyle.GroupSummary(grp, owned, better)
  local have, total = 0, 0
  for _, it in ipairs(grp.items or {}) do
    total = total + 1
    local s = Playstyle.ItemState(it, owned, better)
    if s == "equipped" or s == "alt" or s == "better" then have = have + 1 end
  end
  return have, total
end

-- Gear entries of the current group(s) that belong to an inventory slot (1 head ... 18 ranged).
function Playstyle.SlotEntries(ps, level, slot)
  local out = {}
  if type(ps) ~= "table" then return out end
  for _, i in ipairs(Playstyle.Current(ps.gear, level)) do
    local grp = ps.gear[i]
    for _, it in ipairs(grp.items or {}) do
      for _, s in ipairs(ns.Format.GEAR_SLOTS[it.slot] or {}) do
        if s == slot then out[#out + 1] = { item = it, group = grp }; break end
      end
    end
  end
  return out
end

local function listed(it, id)
  if it.item == id then return true end
  for _, a in ipairs(it.alt or {}) do
    if a == id then return true end
  end
  return false
end

-- Is the worn item at least as good as every recommendation for its slot? Then Mentor does not suggest a weaker
-- one (play test 1.10.0: a gun for level 5 suggested over a better bow for level 11). atLeast(worn, recommended)
-- compares two item IDs and answers true, false or nil (unknown, e.g. item not loaded yet; counts as not better).
function Playstyle.WornIsBetter(entries, equippedId, atLeast)
  if not (equippedId and atLeast) or #entries == 0 then return false end
  for _, e in ipairs(entries) do
    if listed(e.item, equippedId) or atLeast(equippedId, e.item.item) ~= true then return false end
  end
  return true
end

-- Item ID the player wears in a slot of the gear entry when it is not the entry or an alternative but at least as
-- good (atLeast as in WornIsBetter), else nil. equipped(slot) answers the worn item ID or nil. Play test 1.10.2: the
-- slot hid its recommendation for a better bow, but the summary still counted it as missing (0/2).
function Playstyle.WornBetterFor(it, equipped, atLeast)
  if not (equipped and atLeast) then return nil end
  for _, slot in ipairs(ns.Format.GEAR_SLOTS[it.slot] or {}) do
    local id = equipped(slot)
    if id and not listed(it, id) and atLeast(id, it.item) == true then return id end
  end
  return nil
end

-- Mark of one slot in the character frame:
--   "bis"      the worn item is recommended for this slot (or an alternative)
--   "better"   the worn item is at least as good as every recommendation for this slot (atLeast, optional)
--   "bags"     a recommended item for this slot is in the bags or bank and not worn: put it on
--   "missing"  there is a recommendation, the player has none of it
--   nil        no recommendation for this slot at this level
-- Second value: the entries for the slot (for the tooltip).
function Playstyle.SlotMark(ps, level, slot, equippedId, owned, atLeast)
  local entries = Playstyle.SlotEntries(ps, level, slot)
  if #entries == 0 then return nil, entries end
  for _, e in ipairs(entries) do
    if equippedId and listed(e.item, equippedId) then return "bis", entries end
  end
  if Playstyle.WornIsBetter(entries, equippedId, atLeast) then return "better", entries end
  for _, e in ipairs(entries) do
    if Playstyle.ItemState(e.item, owned) == "bags" then return "bags", entries end
  end
  -- Two rings or trinkets: the other slot may already wear a recommended one; this slot still misses one.
  return "missing", entries
end

-- Where an item appears in the gear list: { { item = entry, group = group, alt = true/false } ... }.
function Playstyle.FindItem(ps, id)
  local out = {}
  if type(ps) ~= "table" or type(id) ~= "number" then return out end
  for _, grp in ipairs(ps.gear or {}) do
    for _, it in ipairs(grp.items or {}) do
      if it.item == id then out[#out + 1] = { item = it, group = grp, alt = false }
      elseif listed(it, id) then out[#out + 1] = { item = it, group = grp, alt = true } end
    end
  end
  return out
end
