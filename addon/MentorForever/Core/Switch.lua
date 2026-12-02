-- Mentor Forever: what a guide change costs, and the gold for the next trainer visit (1.4.0).
-- Pure logic without the game: the game data comes in as functions (known, priceOf, hasItem, nodeOf),
-- so tests/run.py checks everything outside the game. Trainer prices are not in any data file; Mentor
-- remembers them at every trainer visit (UI/TrainerAdvisor.lua) in MentorForeverDB.trainerPrices.
local _, ns = ...
local Switch = {}
ns.Switch = Switch

-- Prices -----------------------------------------------------------------------------------------

-- Remembers what a spell costs at the trainer, in copper (the price as shown, reputation discount included).
function Switch.RememberPrice(spellID, copper)
  if type(spellID) ~= "number" or type(copper) ~= "number" or copper <= 0 or not MentorForeverDB then return end
  MentorForeverDB.trainerPrices = MentorForeverDB.trainerPrices or {}
  MentorForeverDB.trainerPrices[spellID] = copper
end

-- Remembered price in copper, or nil.
function Switch.Price(spellID)
  local p = MentorForeverDB and MentorForeverDB.trainerPrices
  return p and p[spellID] or nil
end

-- Sum of the known prices and the number of spells without a price.
function Switch.Cost(ids, priceOf)
  local total, unknown = 0, 0
  for _, id in ipairs(ids or {}) do
    local p = priceOf and priceOf(id)
    if type(p) == "number" then total = total + p else unknown = unknown + 1 end
  end
  return total, unknown
end

-- Trainer spells ---------------------------------------------------------------------------------

-- Spells the guide wants learned up to this level that the character does not know (known(id) == false).
-- Returns a list of spell IDs in guide order; unknown answers (nil) do not count as missing.
function Switch.MissingSpells(g, level, known)
  local out, seen = {}, {}
  for _, lv in ipairs(g and g.trainer or {}) do
    if type(lv.level) == "number" and lv.level <= level then
      for _, it in ipairs(lv.items or {}) do
        if it["do"] == "learn" then
          for _, id in ipairs(it.spells or {}) do
            if not seen[id] and known(id) == false then seen[id] = true; out[#out + 1] = id end
          end
        end
      end
    end
  end
  return out
end

-- The next trainer visit: everything due and still missing, or, if nothing is missing, the guide's next
-- trainer level with spells to learn. Returns { level, due, ids, total, unknown } or nil.
function Switch.NextVisit(g, level, known, priceOf)
  local ids = Switch.MissingSpells(g, level, known)
  local at, due = level, true
  if #ids == 0 then
    due = false
    local best
    for _, lv in ipairs(g and g.trainer or {}) do
      if type(lv.level) == "number" and lv.level > level and (not best or lv.level < best.level) then
        for _, it in ipairs(lv.items or {}) do
          if it["do"] == "learn" and it.spells and #it.spells > 0 then best = lv; break end
        end
      end
    end
    if not best then return nil end
    at = best.level
    for _, it in ipairs(best.items) do
      if it["do"] == "learn" then
        for _, id in ipairs(it.spells or {}) do if known(id) ~= true then ids[#ids + 1] = id end end
      end
    end
    if #ids == 0 then return nil end
  end
  local total, unknown = Switch.Cost(ids, priceOf)
  return { level = at, due = due, ids = ids, total = total, unknown = unknown }
end

-- Talents ----------------------------------------------------------------------------------------

-- Ranks the guide has in each talent up to this level (first point at level 10).
-- Returns ({ [key] = rank }, { [key] = talent }).
function Switch.TalentTargets(g, level)
  local byKey, out = {}, {}
  for _, t in ipairs(g and g.talents or {}) do byKey[t.key] = t end
  for i, key in ipairs(g and g.talentOrder or {}) do
    if i + 9 > level then break end
    if byKey[key] then out[key] = (out[key] or 0) + 1 end
  end
  return out, byKey
end

-- Where the character's talents differ from the guide at this level.
-- nodes: every talent node of the character { nodeID, name, rank }; nodeOf(talent) -> nodeID or nil.
-- Returns { move, missing, unknown, off = { {nodeID, name, rank, target, talent} }, want = { {talent, rank,
-- target} } }: move = points spent beyond the guide (they have to be reset), missing = points the guide has
-- that are not spent, unknown = guide talents the game does not show.
function Switch.TalentDiff(g, level, nodes, nodeOf)
  local targets, byKey = Switch.TalentTargets(g, level)
  local res = { move = 0, missing = 0, unknown = 0, off = {}, want = {} }
  local guideNode = {}
  for _, t in ipairs(g and g.talents or {}) do
    local node = nodeOf(t)
    if node then guideNode[node] = t elseif targets[t.key] then res.unknown = res.unknown + 1 end
  end
  local rankOf = {}
  for _, nd in ipairs(nodes or {}) do
    local rank = nd.rank or 0
    rankOf[nd.nodeID] = rank
    local t = guideNode[nd.nodeID]
    local target = t and targets[t.key] or 0
    if rank > target then
      res.move = res.move + rank - target
      res.off[#res.off + 1] = { nodeID = nd.nodeID, name = nd.name, rank = rank, target = target, talent = t }
    end
  end
  -- What the guide wants, in the order of its talent path.
  local listed = {}
  for i, key in ipairs(g and g.talentOrder or {}) do
    if i + 9 > level then break end
    local t = byKey[key]
    local node = t and nodeOf(t)
    if t and node and not listed[key] then
      listed[key] = true
      local rank = rankOf[node] or 0
      if rank < targets[key] then
        res.missing = res.missing + targets[key] - rank
        res.want[#res.want + 1] = { talent = t, rank = rank, target = targets[key] }
      end
    end
  end
  table.sort(res.off, function(a, b) return tostring(a.name) < tostring(b.name) end)
  return res
end

-- Key items --------------------------------------------------------------------------------------

-- Key items due up to this level that the character does not have (hasItem(id) == false).
function Switch.MissingItems(g, level, hasItem)
  local out = {}
  for _, k in ipairs(g and g.keyItems or {}) do
    if type(k.level) == "number" and k.level <= level and hasItem(k.item) == false then out[#out + 1] = k end
  end
  return out
end

-- Preview before "Use" -----------------------------------------------------------------------------

-- Everything a change to guide g costs at this level.
-- env: { nodes, nodeOf, known, priceOf, hasItem, respecCost }
-- Returns { talents = TalentDiff, spells = ids, cost, unknownCost, items, respecCost }.
function Switch.Preview(g, level, env)
  local spells = Switch.MissingSpells(g, level, env.known)
  local cost, unknownCost = Switch.Cost(spells, env.priceOf)
  return {
    talents = Switch.TalentDiff(g, level, env.nodes, env.nodeOf),
    spells = spells, cost = cost, unknownCost = unknownCost,
    items = Switch.MissingItems(g, level, env.hasItem),
    respecCost = env.respecCost,
  }
end
