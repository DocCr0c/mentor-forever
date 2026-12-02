-- Mentor Forever: nächsten Klassen- oder Tierlehrer finden und das Ziel setzen.
-- Quellen: Datenmodul MentorForever_Data (Trainers) und eigene Lehrerbesuche (MentorForeverDB.trainersSeen).
local _, ns = ...
local L = ns.L
local Util, Game, Data = ns.Util, ns.Game, ns.Data

local Trainers = {}
ns.Trainers = Trainers

-- Lehrer im Startgebiet lehren nur bis etwa Stufe 6; ab dieser Stufe werden sie übersprungen.
Trainers.STARTER_UNTIL = 7

local function playerFaction()
  return UnitFactionGroup and UnitFactionGroup("player") or nil
end

local function factionFits(f, mine)
  return f == nil or f == "Neutral" or mine == nil or f == mine
end

-- Alle bekannten Lehrer einer Art: Datenmodul plus eigene Besuche (Besuche korrigieren den Ort).
-- kind: "class" oder "pet". Gibt eine Liste { npc, map, x, y, name, starter, check, verified, seen } zurück.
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
        -- Im Spiel gesehen: Ort und Name von dort übernehmen
        e.map, e.x, e.y, e.seen = s.map, s.x, s.y, true
        if s.name then e.localName = s.name end
      elseif not known[npc] and (s.kind or "class") == kind and (kind ~= "class" or s.class == class) then
        list[#list + 1] = { npc = npc, map = s.map, x = s.x, y = s.y, faction = s.faction, localName = s.name, seen = true }
      end
    end
  end
  return list, (not d) and why or nil
end

-- Anzeigename: im Spiel gesehen > vom Client geliefert > englischer Name aus den Daten.
function Trainers.Name(e)
  return e.localName or Data.NpcName(e.npc) or e.name or ("NPC " .. tostring(e.npc))
end

-- Sucht den nächsten Lehrer. Gibt den Eintrag, die Entfernung in Yards, einen Hinweis und die Wegschritte zurück:
--   e, dist, nil, {}        zu Fuß erreichbar (dist = Luftlinie)
--   e, nil, "route", steps  mit Schiff, Zeppelin, Portal oder Bahn (steps aus Travel.Route)
--   e, dist, nil            kein belegter Weg, aber derselbe Kontinent (Luftlinie wie bisher)
--   e, nil, "continent"     nur auf einem anderen Kontinent;  e, nil, "position"  eigener Ort unbekannt
-- oder nil und einen Grund: "data", "combat", "none".
-- Lehrer in Zonen weit über der eigenen Stufe zählen weiter weg (Travel.LevelPenalty).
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
  -- Startgebiet-Lehrer nur, solange man darunter ist oder es keine anderen gibt
  if level >= Trainers.STARTER_UNTIL then
    local grown = {}
    for _, e in ipairs(fits) do if not e.starter then grown[#grown + 1] = e end end
    if #grown > 0 then fits = grown end
  end
  local pmap, px, py = Data.PlayerPlace()
  local pc, pwx, pwy
  if pmap then pc, pwx, pwy = Data.WorldPos(pmap, px, py) end
  if not pc then
    -- Ohne eigenen Ort (z. B. in einer Instanz): bestätigte Einträge zuerst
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

-- Sucht und markiert den nächsten Lehrer, schreibt das Ergebnis in den Chat.
-- kind: "class" (Standard) oder "pet" (nur für Jäger).
function Trainers.FindAndMark(kind)
  kind = kind or "class"
  if kind == "pet" and Game.Class() ~= "HUNTER" then Util.Print(L.TRAINER_PET_ONLY_HUNTER); return end
  local e, dist, note, steps = Trainers.Nearest(kind)
  if not e then
    if dist == "combat" then Util.Print(L.TRAINER_ERR_COMBAT)
    elseif dist == "data" then Util.Print(L.TRAINER_ERR_DATA)
    else Util.Print(kind == "pet" and L.TRAINER_NONE_PET or L.TRAINER_NONE_KNOWN) end
    return
  end
  local name = Trainers.Name(e)
  local place = ("%s %.1f, %.1f"):format(Data.MapName(e.map), e.x * 100, e.y * 100)
  if note == "continent" then
    Util.Print(L.TRAINER_NONE_ON_CONTINENT:format(place))
  elseif note == "route" then
    Util.Print(L.ROUTE_FOUND:format(name, place))
  elseif dist then
    Util.Print(L.TRAINER_FOUND:format(name, place, math.floor(dist + 0.5)))
  else
    Util.Print(L.MAP_PIN_TRAINER:format(name .. ", " .. place))
  end
  if e.check and not e.seen and not e.verified then Util.Print("|cffaaaaaa(" .. L.TRAINER_UNVERIFIED .. ")|r") end
  -- Mit Weg: Schritte in den Chat, die Markierung zeigt auf den ersten und rückt nach jeder Fahrt weiter.
  local how = ns.Travel.Start(note == "route" and steps or nil, e.map, e.x, e.y, name, { npc = e.npc, kind = kind })
  if how then Util.Print(L.TRAINER_WAYPOINT_SET:format(name)) else Util.Print(L.MAP_PIN_FAILED) end
  return e, how
end
