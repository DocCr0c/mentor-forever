-- Mentor Forever: Wege zu einem Ziel mit Schiff, Zeppelin, Portal und Tiefenbahn (für „Lehrer finden“).
-- Daten: MentorForever_Data.Travel (Verbindungen mit Quellen). Kosten sind Schätzungen in Yards Fußweg;
-- sie dienen nur dem Vergleich zweier Wege, nicht als Zeitangabe.
local _, ns = ...
local L = ns.L
local Util, Data = ns.Util, ns.Data

local Travel = {}
ns.Travel = Travel

-- Fester Aufschlag je Verbindung (Warten, Ein- und Aussteigen) plus Fahrstrecke mal RIDE.
Travel.WAIT = { boat = 400, zeppelin = 400, skycutter = 400, tram = 300, portal = 50 }
Travel.RIDE = 0.6
-- Angenommene Fahrstrecke, wenn Abfahrt und Ankunft auf verschiedenen Kontinenten liegen (eigene Schätzung:
-- eine Überfahrt übers Meer dauert deutlich länger als die Fahrt nach Rut'theran).
Travel.FAR = 5000
-- Lehrer in Zonen, deren Mindeststufe mehr als LEVEL_GAP über der eigenen liegt, zählen LEVEL_PENALTY Yards weiter.
Travel.LEVEL_GAP = 5
Travel.LEVEL_PENALTY = 6000
-- Ab dieser Nähe (Yards) zur Abfahrt gilt ein Schritt als erreicht, sobald man auf der Zielkarte ist.
Travel.NEAR = 40

local function travelData()
  local d = Data.Load()
  return d and d.Travel
end

-- Landmasse eines Punkts: "c<Kontinent>" oder ein Name aus Travel.Landmass (Inseln wie Teldrassil).
function Travel.Landmass(map, x, y, t)
  t = t or travelData()
  local r = t and t.Landmass and t.Landmass[map]
  if type(r) == "string" then return r end
  if type(r) == "table" and type(y) == "number" then return y < r.at and r.high or r.low end
  local c = Data.WorldPos(map, x or 0.5, y or 0.5)
  return c and ("c" .. tostring(c)) or nil
end

-- Mindeststufe der Zone einer Karte oder nil (Hauptstädte, unbekannte Zonen).
function Travel.ZoneMinLevel(map)
  local t = travelData()
  local r = t and t.ZoneLevels and t.ZoneLevels[map]
  return type(r) == "table" and r[1] or nil
end

-- Aufschlag für ein Ziel weit über der eigenen Stufe.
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

-- Knoten der Verbindungen einer Fraktion (Abfahrt und Ankunft je Verbindung).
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

-- Nur für Tests: Zwischenspeicher leeren (Kartenlage geändert).
function Travel.Reset() graphs = {} end

-- Bester Weg von (fmap, fx, fy) nach (tmap, tx, ty). Gibt Kosten und Schritte zurück oder nil.
-- Schritte: { kind, map, x, y, to, check } je Verbindung; der Fußweg zum Ziel ist kein eigener Schritt.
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

-- Text eines Schritts in der Sprache des Spiels, z. B. „Dunkelküste 33.3, 39.8: Schiff nach Teldrassil“.
function Travel.StepText(s)
  local place = ("%s %.1f, %.1f"):format(Data.MapName(s.map), s.x * 100, s.y * 100)
  local key = "ROUTE_" .. string.upper(s.kind)
  local text = L[key]
  if not text or text == key then text = L.ROUTE_BOAT end
  return text:format(place, Data.MapName(s.to))
end

-- Aktive Wegbeschreibung: Ziel plus Schritte; die Markierung zeigt immer auf den nächsten Schritt.
Travel.active = nil

-- Setzt die Markierung auf den nächsten Schritt oder das Ziel. Gibt das Ergebnis von Waypoint.Set zurück.
local function setMark()
  local r = Travel.active
  if not r then return nil end
  local s = r.steps[r.i]
  if s then return ns.Waypoint.Set(s.map, s.x, s.y, Travel.StepText(s)) end
  return ns.Waypoint.Set(r.map, r.x, r.y, r.title)
end

-- Startet die Führung zum Ziel (map, x, y, title). Mit Schritten: druckt sie und markiert den ersten.
-- Gibt das Ergebnis von Waypoint.Set zurück ("tomtom", "map" oder nil).
-- target (optional): { npc = NPC-Nummer, kind = "class"/"pet" } für Travel.Arrived.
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

-- Beim Ansprechen eines Lehrers (TRAINER_SHOW): Ist es der Ziel-Lehrer oder ein Lehrer derselben Art, ist man
-- angekommen. Dann verschwinden Markierung bzw. TomTom-Pfeil und die Führung endet. Gibt true zurück, wenn ja.
-- npc: NPC-Nummer des angesprochenen Lehrers (oder nil), kind: "class", "pet" oder nil (Berufslehrer, Wildtierausbildung).
function Travel.Arrived(npc, kind)
  local r = Travel.active
  local t = r and r.target
  if not t then return false end
  if not ((npc and npc == t.npc) or (kind and kind == t.kind)) then return false end
  ns.Waypoint.Clear()
  Travel.Stop()
  return true
end

-- Prüft nach einem Zonenwechsel, ob ein Schritt geschafft ist, und setzt die Markierung weiter.
-- Geschafft heißt: man ist auf der Ankunftskarte oder auf deren Landmasse, die nicht die der Abfahrt ist.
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
