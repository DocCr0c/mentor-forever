-- Mentor Forever: Ziel setzen. Mit TomTom einen Pfeil, sonst die eingebaute Kartenmarkierung.
-- MentorForeverDB.useTomTom = false schaltet TomTom ab (Option SETTINGS_TOMTOM).
local _, ns = ...

local Waypoint = {}
ns.Waypoint = Waypoint

local lastTomTom
-- Ort der zuletzt von Mentor gesetzten Kartenmarkierung, damit Clear keine Markierung des Spielers entfernt.
local lastMap

-- Setzt ein Ziel auf Karte map an x, y (0 bis 1). Gibt "tomtom" oder "map" zurück,
-- sonst nil und einen Grund: "place" (ungültiger Ort), "map" (Karte erlaubt keine Markierung), "api".
function Waypoint.Set(map, x, y, title)
  if not ns.Data.ValidPlace(map, x, y) then return nil, "place" end
  local useTomTom = not (MentorForeverDB and MentorForeverDB.useTomTom == false)
  if useTomTom and TomTom and TomTom.AddWaypoint then
    if lastTomTom and TomTom.RemoveWaypoint then pcall(TomTom.RemoveWaypoint, TomTom, lastTomTom) end
    local ok, uid = pcall(TomTom.AddWaypoint, TomTom, map, x, y,
      { title = title, persistent = false, minimap = true, world = true, from = "Mentor Forever" })
    if ok then lastTomTom = uid; return "tomtom" end
  end
  if not (C_Map and C_Map.SetUserWaypoint and UiMapPoint and UiMapPoint.CreateFromCoordinates) then return nil, "api" end
  if C_Map.CanSetUserWaypointOnMap and not C_Map.CanSetUserWaypointOnMap(map) then return nil, "map" end
  local ok = pcall(C_Map.SetUserWaypoint, UiMapPoint.CreateFromCoordinates(map, x, y))
  if not ok then return nil, "api" end
  lastMap = { map = map, x = x, y = y }
  if C_SuperTrack and C_SuperTrack.SetSuperTrackedUserWaypoint then pcall(C_SuperTrack.SetSuperTrackedUserWaypoint, true) end
  return "map"
end

-- Ist die Kartenmarkierung des Spiels noch die, die Mentor gesetzt hat? Ohne Abfrage im Spiel: ja.
local function ownMapPoint()
  if not lastMap then return false end
  if not (C_Map and C_Map.GetUserWaypoint) then return true end
  local ok, p = pcall(C_Map.GetUserWaypoint)
  if not ok or not p then return false end
  local px, py = p.position and p.position.x, p.position and p.position.y
  if p.position and p.position.GetXY then px, py = p.position:GetXY() end
  return p.uiMapID == lastMap.map and type(px) == "number" and type(py) == "number"
    and math.abs(px - lastMap.x) < 0.001 and math.abs(py - lastMap.y) < 0.001
end

-- Entfernt die zuletzt von Mentor gesetzte Markierung (TomTom-Pfeil oder Kartenmarkierung). Eine Markierung, die
-- der Spieler inzwischen selbst gesetzt hat, bleibt stehen.
function Waypoint.Clear()
  if lastTomTom and TomTom and TomTom.RemoveWaypoint then pcall(TomTom.RemoveWaypoint, TomTom, lastTomTom) end
  lastTomTom = nil
  if ownMapPoint() and C_Map and C_Map.ClearUserWaypoint then pcall(C_Map.ClearUserWaypoint) end
  lastMap = nil
end
