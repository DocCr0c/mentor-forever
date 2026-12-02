-- Mentor Forever: set a waypoint. With TomTom an arrow, otherwise the built-in map pin.
-- MentorForeverDB.useTomTom = false turns TomTom off (option SETTINGS_TOMTOM).
local _, ns = ...

local Waypoint = {}
ns.Waypoint = Waypoint

local lastTomTom
-- Location of the map pin Mentor set last, so Clear never removes a pin the player set.
local lastMap

-- Sets a waypoint on map at x, y (0 to 1). Returns "tomtom" or "map",
-- otherwise nil and a reason: "place" (invalid location), "map" (neither the map nor a parent map allows a pin),
-- "api". If the map forbids a pin (some capitals), the pin goes on the zone map around it.
function Waypoint.Set(map, x, y, title)
  if not ns.Data.ValidPlace(map, x, y) then return nil, "place" end
  local useTomTom = not (MentorForeverDB and MentorForeverDB.useTomTom == false)
  if useTomTom and TomTom and TomTom.AddWaypoint then
    if lastTomTom and TomTom.RemoveWaypoint then pcall(TomTom.RemoveWaypoint, TomTom, lastTomTom) end
    local ok, uid = pcall(TomTom.AddWaypoint, TomTom, map, x, y,
      { title = title, persistent = false, minimap = true, world = true, from = "Mentor Forever" })
    if ok then lastTomTom = uid; return "tomtom" end
  end
  if not (C_Map and C_Map.SetUserWaypoint and UiMapPoint and UiMapPoint.CreateFromCoordinates) then
    return nil, "api"
  end
  if C_Map.CanSetUserWaypointOnMap and not C_Map.CanSetUserWaypointOnMap(map) then
    map, x, y = ns.Data.ParentPlace(map, x, y)
    if not map then return nil, "map" end
  end
  local ok = pcall(C_Map.SetUserWaypoint, UiMapPoint.CreateFromCoordinates(map, x, y))
  if not ok then return nil, "api" end
  lastMap = { map = map, x = x, y = y }
  if C_SuperTrack and C_SuperTrack.SetSuperTrackedUserWaypoint then
    pcall(C_SuperTrack.SetSuperTrackedUserWaypoint, true)
  end
  return "map"
end

-- Is the game's map pin still the one Mentor set? Without a query in the game: yes.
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

-- Removes the marker Mentor set last (TomTom arrow or map pin). A pin the player has set
-- in the meantime stays.
function Waypoint.Clear()
  if lastTomTom and TomTom and TomTom.RemoveWaypoint then pcall(TomTom.RemoveWaypoint, TomTom, lastTomTom) end
  lastTomTom = nil
  if ownMapPoint() and C_Map and C_Map.ClearUserWaypoint then pcall(C_Map.ClearUserWaypoint) end
  lastMap = nil
end
