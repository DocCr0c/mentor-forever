-- Mentor Forever: Ziel setzen. Mit TomTom einen Pfeil, sonst die eingebaute Kartenmarkierung.
-- MentorForeverDB.useTomTom = false schaltet TomTom ab (Option SETTINGS_TOMTOM).
local _, ns = ...

local Waypoint = {}
ns.Waypoint = Waypoint

local lastTomTom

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
  if C_SuperTrack and C_SuperTrack.SetSuperTrackedUserWaypoint then pcall(C_SuperTrack.SetSuperTrackedUserWaypoint, true) end
  return "map"
end

-- Entfernt die zuletzt gesetzte Markierung.
function Waypoint.Clear()
  if lastTomTom and TomTom and TomTom.RemoveWaypoint then pcall(TomTom.RemoveWaypoint, TomTom, lastTomTom) end
  lastTomTom = nil
  if C_Map and C_Map.ClearUserWaypoint then pcall(C_Map.ClearUserWaypoint) end
end
