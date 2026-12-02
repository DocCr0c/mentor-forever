-- Mentor Forever: find the nearest class or pet trainer and set the waypoint.
-- Sources: data module MentorForever_Data (Trainers) and the player's own trainer visits
-- (MentorForeverDB.trainersSeen).
local _, ns = ...
local L = ns.L
local Util, Game, Data = ns.Util, ns.Game, ns.Data

local Trainers = {}
ns.Trainers = Trainers

-- Starting-zone trainers only teach up to about level 6; from this level on they are skipped.
Trainers.STARTER_UNTIL = 7

local function playerFaction()
  return UnitFactionGroup and UnitFactionGroup("player") or nil
end

local function factionFits(f, mine)
  return f == nil or f == "Neutral" or mine == nil or f == mine
end

-- All known trainers of one kind: data module plus own visits (visits correct the location).
-- kind: "class" or "pet". Returns a list { npc, map, x, y, name, starter, check, verified, seen }.
function Trainers.List(kind, class)
  local d, why = Data.Load()
  local list, byNpc, known = {}, {}, {}
  if d then
    for _, t in ipairs(d.Trainers or {}) do
      if type(t) == "table" and type(t.npc) == "number" then known[t.npc] = true end
      if type(t) == "table" and type(t.npc) == "number" and t.kind == kind and (kind ~= "class" or t.class == class)
        and Data.ValidPlace(t.map, t.x, t.y) then
        local e = { npc = t.npc, map = t.map, x = t.x, y = t.y, faction = t.faction,
          name = t.name and (t.name.enUS or t.name.deDE), starter = t.starter, check = t.check, verified = t.verified }
        list[#list + 1] = e
        byNpc[t.npc] = e
      end
    end
  end
  local seen = MentorForeverDB and MentorForeverDB.trainersSeen or {}
  for npc, s in pairs(seen) do
    npc = tonumber(npc)
    if npc and type(s) == "table" and Data.ValidPlace(s.map, s.x, s.y) and not s.trade then
      local e = byNpc[npc]
      if e then
        -- Seen in the game: take location and name from there
        e.map, e.x, e.y, e.seen = s.map, s.x, s.y, true
        if s.name then e.localName = s.name end
      elseif not known[npc] and (s.kind or "class") == kind and (kind ~= "class" or s.class == class) then
        list[#list + 1] = { npc = npc, map = s.map, x = s.x, y = s.y, faction = s.faction, localName = s.name,
          seen = true }
      end
    end
  end
  return list, (not d) and why or nil
end

-- Remembers the NPC the player is speaking to (UnitGUID "npc") with its location in
-- MentorForeverDB.trainersSeen, for "find nearest": kind "class", "pet" or "stable" (stable master, from the
-- hunter module); trade = true marks profession trainers, which the finder skips. Arriving at the target of
-- "find nearest" removes its marker. Returns the NPC ID or nil.
-- unsure = true: the window showed no spell of the guide, so it may be a weapon master or riding trainer. Then it
-- only counts as a class trainer when the data module lists it as one; otherwise kind becomes "other", which neither
-- "find nearest" nor an active route counts as a class trainer.
function Trainers.Remember(kind, trade, unsure)
  local guid = UnitGUID and UnitGUID("npc")
  if not guid then return nil end
  local npc = tonumber(select(6, strsplit("-", guid)) or "")
  if not npc then return nil end
  -- Without the data module (e.g. in combat) nothing can be checked; then it stays a class trainer as before.
  if unsure and kind == "class" and not trade and Data.Load() and not Trainers.InData(npc, "class") then
    kind = Trainers.InData(npc, "pet") and "pet" or "other"
  end
  if ns.Travel and ns.Travel.active then ns.Travel.Arrived(npc, (not trade) and kind or nil) end
  local map, x, y = Data.PlayerPlace()
  MentorForeverDB.trainersSeen[npc] = { name = UnitName("npc"), map = map, x = x, y = y,
    faction = playerFaction(), class = Game.Class(), seen = date and date("%Y-%m-%d") or nil,
    trade = trade, kind = kind }
  return npc
end

-- Does the data module list this NPC as a trainer of this kind (for the player's class when kind is "class")?
function Trainers.InData(npc, kind)
  local d = Data.Load()
  local class = Game.Class()
  for _, t in ipairs(d and d.Trainers or {}) do
    if type(t) == "table" and t.npc == npc and t.kind == kind and (kind ~= "class" or t.class == class) then
      return true
    end
  end
  return false
end

-- Display name: seen in the game > provided by the client > English name from the data.
function Trainers.Name(e)
  return e.localName or Data.NpcName(e.npc) or e.name or ("NPC " .. tostring(e.npc))
end

-- Finds the nearest trainer. Returns the entry, the distance in yards, a hint and the route steps:
--   e, dist, nil, {}        reachable on foot (dist = straight line)
--   e, nil, "route", steps  by ship, zeppelin, portal or tram (steps from Travel.Route)
--   e, dist, nil            no known route, but the same continent (straight line as before)
--   e, nil, "continent"     only on another continent;  e, nil, "position"  own location unknown
-- or nil and a reason: "data", "combat", "none".
-- Trainers in zones far above the player's level count as farther away (Travel.LevelPenalty).
function Trainers.Nearest(kind, opts)
  opts = opts or {}
  local class = opts.class or Game.Class()
  local level = opts.level or Game.Level() or 1
  local list, why = Trainers.List(kind, class)
  if #list == 0 then return nil, why == "combat" and "combat" or (why and "data") or "none" end
  local mine = opts.faction or playerFaction()
  local fits = {}
  for _, e in ipairs(list) do
    if factionFits(e.faction, mine) then fits[#fits + 1] = e end
  end
  if #fits == 0 then return nil, "none" end
  -- Starting-zone trainers only while below that level or if there are no others
  if level >= Trainers.STARTER_UNTIL then
    local grown = {}
    for _, e in ipairs(fits) do if not e.starter then grown[#grown + 1] = e end end
    if #grown > 0 then fits = grown end
  end
  local pmap, px, py = Data.PlayerPlace()
  local pc, pwx, pwy
  if pmap then pc, pwx, pwy = Data.WorldPos(pmap, px, py) end
  if not pc then
    -- Without an own location (e.g. in an instance): confirmed entries first
    table.sort(fits, function(a, b)
      local sa, sb = (a.seen or a.verified) and true or false, (b.seen or b.verified) and true or false
      if sa ~= sb then return sa end
      return a.npc < b.npc
    end)
    return fits[1], nil, "position"
  end
  local Travel = ns.Travel
  local rBest, rScore, rCost, rSteps
  for _, e in ipairs(fits) do
    local cost, steps = Travel.Route(pmap, px, py, e.map, e.x, e.y, mine)
    if cost then
      local score = cost + Travel.LevelPenalty(e.map, level)
      if not rScore or score < rScore then rBest, rScore, rCost, rSteps = e, score, cost, steps end
    end
  end
  if rBest then
    if #rSteps == 0 then return rBest, rCost, nil, rSteps end
    return rBest, nil, "route", rSteps
  end
  local best, bestDist
  local other
  for _, e in ipairs(fits) do
    local c, wx, wy = Data.WorldPos(e.map, e.x, e.y)
    if c == pc then
      local dist = math.sqrt((wx - pwx) ^ 2 + (wy - pwy) ^ 2)
      if not bestDist or dist < bestDist then best, bestDist = e, dist end
    elseif not other or (e.seen and not other.seen) then
      other = e
    end
  end
  if best then return best, bestDist end
  return other, nil, "continent"
end

-- Chat texts per kind: none known, found, found by route, only on another continent, marker without distance.
-- Stable masters are only known once visited (or from the data module).
local TEXTS = {
  class = { none = "TRAINER_NONE_KNOWN", found = "TRAINER_FOUND", route = "ROUTE_FOUND",
    continent = "TRAINER_NONE_ON_CONTINENT", pin = "MAP_PIN_TRAINER" },
  pet = { none = "TRAINER_NONE_PET", found = "TRAINER_FOUND", route = "ROUTE_FOUND",
    continent = "TRAINER_NONE_ON_CONTINENT", pin = "MAP_PIN_TRAINER" },
  stable = { none = "STABLE_NONE_KNOWN", found = "STABLE_FOUND", route = "STABLE_FOUND_ROUTE",
    continent = "STABLE_NONE_ON_CONTINENT", pin = "STABLE_PIN" },
}

-- Finds and marks the nearest trainer and writes the result to chat.
-- kind: "class" (default), "pet" or "stable" (stable master); the last two only for hunters.
function Trainers.FindAndMark(kind)
  kind = kind or "class"
  if kind ~= "class" and Game.Class() ~= "HUNTER" then
    Util.Print(kind == "stable" and L.STABLE_ONLY_HUNTER or L.TRAINER_PET_ONLY_HUNTER)
    return
  end
  local e, dist, note, steps = Trainers.Nearest(kind)
  -- Without the data module the stable masters seen in the game still count.
  if not e and dist == "data" and kind == "stable" then dist = "none" end
  if not e then
    if dist == "combat" then Util.Print(L.TRAINER_ERR_COMBAT)
    elseif dist == "data" then Util.Print(L.TRAINER_ERR_DATA)
    else Util.Print(L[(TEXTS[kind] or TEXTS.class).none]) end
    return
  end
  local texts = TEXTS[kind] or TEXTS.class
  local name = Trainers.Name(e)
  local place = ("%s %.1f, %.1f"):format(Data.MapName(e.map), e.x * 100, e.y * 100)
  if note == "continent" then
    Util.Print(L[texts.continent]:format(place))
  elseif note == "route" then
    Util.Print(L[texts.route]:format(name, place))
  elseif dist then
    Util.Print(L[texts.found]:format(name, place, math.floor(dist + 0.5)))
  else
    Util.Print(L[texts.pin]:format(name .. ", " .. place))
  end
  if e.check and not e.seen and not e.verified then Util.Print("|cffaaaaaa(" .. L.TRAINER_UNVERIFIED .. ")|r") end
  -- With a route: steps go to chat, the marker points at the first one and moves on after each trip.
  local how = ns.Travel.Start(note == "route" and steps or nil, e.map, e.x, e.y, name, { npc = e.npc, kind = kind })
  if how then Util.Print(L.TRAINER_WAYPOINT_SET:format(name)) else Util.Print(L.MAP_PIN_FAILED) end
  return e, how
end
