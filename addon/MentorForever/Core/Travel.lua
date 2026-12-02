-- Mentor Forever: routes to a target by ship, zeppelin, portal and Deeprun Tram (for "find trainer").
-- Data: MentorForever_Data.Travel (connections with sources). Costs are estimates in yards of walking;
-- they only compare two routes and are not a time.
local _, ns = ...
local L = ns.L
local Util, Data = ns.Util, ns.Data

local Travel = {}
ns.Travel = Travel

-- Fixed surcharge per connection (waiting, boarding, leaving) plus ride distance times RIDE.
Travel.WAIT = { boat = 400, zeppelin = 400, skycutter = 400, tram = 300, portal = 50 }
Travel.RIDE = 0.6
-- Assumed ride distance when departure and arrival are on different continents (own estimate:
-- a sea crossing takes much longer than the trip to Rut'theran).
Travel.FAR = 5000
-- Trainers in zones whose minimum level is more than LEVEL_GAP above the player's count LEVEL_PENALTY yards
-- farther.
Travel.LEVEL_GAP = 5
Travel.LEVEL_PENALTY = 6000
-- Within this distance (yards) of the departure, a step counts as reached once on the destination map.
Travel.NEAR = 40

local function travelData()
  local d = Data.Load()
  return d and d.Travel
end

-- Landmass of a point: "c<continent>" or a name from Travel.Landmass (islands such as Teldrassil).
function Travel.Landmass(map, x, y, t)
  t = t or travelData()
  local r = t and t.Landmass and t.Landmass[map]
  if type(r) == "string" then return r end
  if type(r) == "table" and type(y) == "number" then return y < r.at and r.high or r.low end
  local c = Data.WorldPos(map, x or 0.5, y or 0.5)
  return c and ("c" .. tostring(c)) or nil
end

-- Minimum level of a map's zone, or nil (capital cities, unknown zones).
function Travel.ZoneMinLevel(map)
  local t = travelData()
  local r = t and t.ZoneLevels and t.ZoneLevels[map]
  return type(r) == "table" and r[1] or nil
end

-- Surcharge for a target far above the player's level.
function Travel.LevelPenalty(map, level)
  local min = Travel.ZoneMinLevel(map)
  if min and level and min > level + Travel.LEVEL_GAP then return Travel.LEVEL_PENALTY end
  return 0
end

local function point(map, x, y, t)
  local p = { map = map, x = x, y = y }
  if x == nil then p.x, p.y, p.approx = 0.5, 0.5, true end
  local c, wx, wy = Data.WorldPos(map, p.x, p.y)
  p.c, p.wx, p.wy = c, wx, wy
  p.land = Travel.Landmass(map, p.x, p.y, t)
  return p
end

local function walk(a, b)
  if not (a.c and b.c and a.land and a.land == b.land and a.c == b.c) then return nil end
  return math.sqrt((a.wx - b.wx) ^ 2 + (a.wy - b.wy) ^ 2)
end

local function fits(link, faction)
  return link.faction == nil or faction == nil or link.faction == faction
end

-- Connection nodes for one faction (departure and arrival per connection).
local graphs = {}
function Travel.Graph(faction)
  local key = faction or "all"
  if graphs[key] then return graphs[key] end
  local t = travelData()
  if not t then return nil end
  local g = { nodes = {}, out = {} }
  for _, link in ipairs(t.Links or {}) do
    if type(link) == "table" and fits(link, faction) and link.a and link.b then
      local a = point(link.a[1], link.a[2], link.a[3], t)
      local b = point(link.b[1], link.b[2], link.b[3], t)
      if a.c and b.c then
        g.nodes[#g.nodes + 1] = a
        g.nodes[#g.nodes + 1] = b
        local len = (a.c == b.c) and math.sqrt((a.wx - b.wx) ^ 2 + (a.wy - b.wy) ^ 2) or Travel.FAR
        local cost = (Travel.WAIT[link.kind] or 400) + (link.kind == "portal" and 0 or len * Travel.RIDE)
        g.out[a] = g.out[a] or {}
        table.insert(g.out[a], { to = b, cost = cost, link = link, from = a })
        if not link.oneway then
          g.out[b] = g.out[b] or {}
          table.insert(g.out[b], { to = a, cost = cost, link = link, from = b })
        end
      end
    end
  end
  graphs[key] = g
  return g
end

-- Tests only: clear the cache (map layout changed).
function Travel.Reset() graphs = {} end

-- Best route from (fmap, fx, fy) to (tmap, tx, ty). Returns cost and steps, or nil.
-- Steps: { kind, map, x, y, to, check } per connection; walking to the target is not a step of its own.
function Travel.Route(fmap, fx, fy, tmap, tx, ty, faction)
  local g = Travel.Graph(faction)
  local t = travelData()
  local S, T = point(fmap, fx, fy, t), point(tmap, tx, ty, t)
  if not (S.c and T.c) then return nil end
  local direct = walk(S, T)
  if not g then return direct, direct and {} or nil end
  local nodes = { S, T }
  for _, n in ipairs(g.nodes) do nodes[#nodes + 1] = n end
  local dist, prev, done = { [S] = 0 }, {}, {}
  while true do
    local u, best
    for _, n in ipairs(nodes) do
      if not done[n] and dist[n] and (not best or dist[n] < best) then u, best = n, dist[n] end
    end
    if not u or u == T then break end
    done[u] = true
    for _, v in ipairs(nodes) do
      if not done[v] and v ~= u then
        local w = walk(u, v)
        if w and (not dist[v] or best + w < dist[v]) then dist[v], prev[v] = best + w, { from = u } end
      end
    end
    for _, e in ipairs(g.out[u] or {}) do
      local v = e.to
      if not done[v] and (not dist[v] or best + e.cost < dist[v]) then dist[v], prev[v] = best + e.cost, e end
    end
  end
  if not dist[T] then return nil end
  local steps, n = {}, T
  while prev[n] do
    local e = prev[n]
    if e.link then
      table.insert(steps, 1, { kind = e.link.kind, map = e.from.map, x = e.from.x, y = e.from.y,
        to = e.to.map, toX = not e.to.approx and e.to.x or nil, toY = not e.to.approx and e.to.y or nil,
        land = e.to.land, check = e.link.check })
    end
    n = e.from
  end
  return dist[T], steps
end

-- Text of a step in the game's language, e.g. "Darkshore 33.3, 39.8: take the boat to Teldrassil".
function Travel.StepText(s)
  local place = ("%s %.1f, %.1f"):format(Data.MapName(s.map), s.x * 100, s.y * 100)
  local key = "ROUTE_" .. string.upper(s.kind)
  local text = L[key]
  if not text or text == key then text = L.ROUTE_BOAT end
  return text:format(place, Data.MapName(s.to))
end

-- Active directions: target plus steps; the marker always points at the next step.
Travel.active = nil

-- Sets the marker on the next step or the target. Returns the result of Waypoint.Set.
local function setMark()
  local r = Travel.active
  if not r then return nil end
  local s = r.steps[r.i]
  if s then return ns.Waypoint.Set(s.map, s.x, s.y, Travel.StepText(s)) end
  return ns.Waypoint.Set(r.map, r.x, r.y, r.title)
end

-- Starts guiding to the target (map, x, y, title). With steps: prints them and marks the first.
-- Returns the result of Waypoint.Set ("tomtom", "map" or nil).
-- target (optional): { npc = NPC ID, kind = "class"/"pet" } for Travel.Arrived.
function Travel.Start(steps, map, x, y, title, target)
  Travel.active = { steps = steps or {}, i = 1, map = map, x = x, y = y, title = title, target = target }
  if #Travel.active.steps == 0 then return setMark() end
  Util.Print(L.ROUTE_HEADER)
  for i, s in ipairs(steps) do
    local line = ("%d. %s"):format(i, Travel.StepText(s))
    if s.check then line = line .. " |cffaaaaaa(" .. L.TRAINER_UNVERIFIED .. ")|r" end
    Util.Print(line)
  end
  Util.Print(("%d. %s"):format(#steps + 1, L.ROUTE_LAST:format(title)))
  return setMark()
end

function Travel.Stop() Travel.active = nil end

-- Guides to any place, e.g. a quest giver: the same route as for trainers from the player's position (ship,
-- zeppelin, portal, tram), printed to chat; without a route or position only the marker. Returns like Start.
-- First line in chat: where the target is (zone and coordinates), on the same continent also how far away
-- (play test 1.10.0: a marker alone did not say how to get there).
function Travel.GoTo(map, x, y, title)
  local steps, dist
  local pmap, px, py = Data.PlayerPlace()
  if pmap then
    local _, found = Travel.Route(pmap, px, py, map, x, y, UnitFactionGroup and UnitFactionGroup("player") or nil)
    steps = found
    local pc, pwx, pwy = Data.WorldPos(pmap, px, py)
    local c, wx, wy = Data.WorldPos(map, x, y)
    if pc and pc == c and not (steps and #steps > 0) then dist = math.sqrt((wx - pwx) ^ 2 + (wy - pwy) ^ 2) end
  end
  local place = ("%s %.1f, %.1f"):format(Data.MapName(map), x * 100, y * 100)
  if dist then Util.Print(L.GOTO_TARGET_DIST:format(title, place, math.floor(dist + 0.5)))
  else Util.Print(L.GOTO_TARGET:format(title, place)) end
  local how = Travel.Start(steps, map, x, y, title)
  if how then Util.Print(L.TRAINER_WAYPOINT_SET:format(title)) else Util.Print(L.MAP_PIN_FAILED) end
  return how
end

-- When a trainer is spoken to (TRAINER_SHOW): if it is the target trainer or a trainer of the same kind, the player
-- has arrived. Then the marker or TomTom arrow disappears and guiding ends. Returns true if so.
-- npc: NPC ID of the trainer spoken to (or nil), kind: "class", "pet" or nil (profession trainer, Beast Training).
function Travel.Arrived(npc, kind)
  local r = Travel.active
  local t = r and r.target
  if not t then return false end
  if not ((npc and npc == t.npc) or (kind and kind == t.kind)) then return false end
  ns.Waypoint.Clear()
  Travel.Stop()
  return true
end

-- After a zone change, checks whether a step is done and moves the marker on.
-- Done means: the player is on the arrival map, or on its landmass when that differs from the departure's.
function Travel.Update()
  local r = Travel.active
  if not r or not r.steps[r.i] then return end
  local map, x, y = Data.PlayerPlace()
  if not map then return end
  local land = Travel.Landmass(map, x, y)
  local reached
  for i = #r.steps, r.i, -1 do
    local s = r.steps[i]
    local fromLand = Travel.Landmass(s.map, s.x, s.y)
    if (map == s.to and s.to ~= s.map) or (land and land == s.land and land ~= fromLand) then reached = i; break end
  end
  if not reached then return end
  r.i = reached + 1
  local s = r.steps[r.i]
  if s then
    Util.Print(L.ROUTE_NEXT:format(Travel.StepText(s)))
  else
    Util.Print(L.ROUTE_LAST:format(r.title))
    r.steps = {}
  end
  setMark()
  return true
end
