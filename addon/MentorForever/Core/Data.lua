-- Mentor Forever: access to the data module MentorForever_Data (trainers, taming spots).
-- The module is LoadOnDemand and is only loaded once a function needs it.
local _, ns = ...
local Game = ns.Game

local Data = {}
ns.Data = Data

Data.ADDON = "MentorForever_Data"

-- Returns the data table, or nil and a reason: "combat", "missing", "disabled".
function Data.Load()
  if type(MentorForever_Data) == "table" and MentorForever_Data.Trainers then return MentorForever_Data end
  if Game.InCombat() then return nil, "combat" end
  if not (C_AddOns and C_AddOns.LoadAddOn) then return nil, "missing" end
  local ok, loaded, reason = pcall(C_AddOns.LoadAddOn, Data.ADDON)
  if not ok or (loaded == false or loaded == nil) and type(MentorForever_Data) ~= "table" then
    return nil, (reason == "DISABLED" and "disabled") or "missing"
  end
  if type(MentorForever_Data) ~= "table" then return nil, "missing" end
  return MentorForever_Data
end

-- Checks a place: map as a number, x and y from 0 to 1.
function Data.ValidPlace(map, x, y)
  return type(map) == "number" and type(x) == "number" and type(y) == "number"
    and x >= 0 and x <= 1 and y >= 0 and y <= 1
end

-- World position of a map point: continent, x, y (in yards), or nil.
function Data.WorldPos(map, x, y)
  if not (C_Map and C_Map.GetWorldPosFromMapPos and CreateVector2D) then return nil end
  local ok, continent, pos = pcall(C_Map.GetWorldPosFromMapPos, map, CreateVector2D(x, y))
  if not ok or not continent or not pos then return nil end
  local wx, wy
  if pos.GetXY then wx, wy = pos:GetXY() else wx, wy = pos.x, pos.y end
  if not wx then return nil end
  return continent, wx, wy
end

-- The same point on the nearest parent map that allows a map pin (e.g. the zone around a capital whose own map
-- forbids one): map, x, y, or nil. Walks up at most four levels.
function Data.ParentPlace(map, x, y)
  if not (C_Map and C_Map.GetMapInfo and C_Map.GetMapPosFromWorldPos and CreateVector2D) then return nil end
  local continent, wx, wy = Data.WorldPos(map, x, y)
  if not continent then return nil end
  local current = map
  for _ = 1, 4 do
    local info = C_Map.GetMapInfo(current)
    local parent = info and info.parentMapID
    if type(parent) ~= "number" or parent == 0 then return nil end
    local ok, _, pos = pcall(C_Map.GetMapPosFromWorldPos, continent, CreateVector2D(wx, wy), parent)
    local px, py
    if ok and pos then
      if pos.GetXY then px, py = pos:GetXY() else px, py = pos.x, pos.y end
    end
    local allowed = not C_Map.CanSetUserWaypointOnMap or C_Map.CanSetUserWaypointOnMap(parent)
    if allowed and Data.ValidPlace(parent, px, py) then return parent, px, py end
    current = parent
  end
  return nil
end

-- Player position: map, x, y (0 to 1), or nil (e.g. in instances).
function Data.PlayerPlace()
  if not (C_Map and C_Map.GetBestMapForUnit) then return nil end
  local map = C_Map.GetBestMapForUnit("player")
  local pos = map and C_Map.GetPlayerMapPosition and C_Map.GetPlayerMapPosition(map, "player")
  if not pos then return nil end
  local x, y
  if pos.GetXY then x, y = pos:GetXY() else x, y = pos.x, pos.y end
  if not x then return nil end
  return map, x, y
end

-- Name of a map or zone in the game's language.
function Data.MapName(map)
  local info = C_Map and C_Map.GetMapInfo and C_Map.GetMapInfo(map)
  return info and info.name or ("#" .. tostring(map))
end

-- Name of an NPC in the game's language, otherwise nil. Uses the client's tooltip data.
local npcNames = {}
function Data.NpcName(npc)
  if npcNames[npc] then return npcNames[npc] end
  if not (C_TooltipInfo and C_TooltipInfo.GetHyperlink) then return nil end
  local ok, info = pcall(C_TooltipInfo.GetHyperlink, ("unit:Creature-0-0-0-0-%d-0000000000"):format(npc))
  local line = ok and info and info.lines and info.lines[1]
  local name = line and line.leftText
  if type(name) == "string" and name ~= "" then npcNames[npc] = name; return name end
  return nil
end

-- Pet abilities (PetAbilities.lua) and who teaches them via taming
-- (Taming.lua, TamingRanks.lua, TamingSpecial.lua) ---

local petIndex, tamerIndex

-- One rank from PetAbilities.lua or nil:
-- { name, rank, spell, level, petLevel, tp, source, families, notFamilies, check }
function Data.PetAbility(id)
  local d = Data.Load()
  if not d or type(d.PetAbilities) ~= "table" then return nil end
  if not petIndex then
    petIndex = {}
    for _, e in ipairs(d.PetAbilities) do
      if type(e) == "table" and type(e.spell) == "number" then petIndex[e.spell] = e end
    end
  end
  return petIndex[id]
end

-- Beasts that teach this rank when tamed, for the player's faction, lowest level first.
function Data.PetAbilityTamers(id)
  local d = Data.Load()
  if not d then return {} end
  if not tamerIndex then
    tamerIndex = {}
    local inTaming = {}
    local function add(e)
      for _, a in ipairs(e.abilities) do
        if type(a) == "table" and type(a.spell) == "number" then
          tamerIndex[a.spell] = tamerIndex[a.spell] or {}
          table.insert(tamerIndex[a.spell], e)
        end
      end
    end
    for _, e in ipairs(d.Taming or {}) do
      if type(e) == "table" and type(e.npc) == "number" and type(e.abilities) == "table" then
        inTaming[e.npc] = true
        add(e)
      end
    end
    -- Special beasts that are not in Taming but still teach ranks (TamingSpecial.lua)
    for _, e in ipairs(d.TamingSpecial or {}) do
      if type(e) == "table" and type(e.npc) == "number" and not inTaming[e.npc] and type(e.abilities) == "table"
        and type(e.map) == "number" and type(e.minLevel) == "number" then
        add(e)
      end
    end
  end
  local faction = UnitFactionGroup and UnitFactionGroup("player") or nil
  local out = {}
  for _, e in ipairs(tamerIndex[id] or {}) do
    if e.faction == nil or e.faction == "Neutral" or faction == nil or e.faction == faction then out[#out + 1] = e end
  end
  table.sort(out, function(a, b)
    if (a.minLevel or 0) ~= (b.minLevel or 0) then return (a.minLevel or 0) < (b.minLevel or 0) end
    return a.npc < b.npc
  end)
  return out
end

-- Name of a pet family in the game's language (Families.lua), otherwise the English key.
function Data.FamilyName(key)
  local d = Data.Load()
  local f = d and d.Families and d.Families[key]
  local loc = GetLocale and GetLocale() or "enUS"
  return f and f.name and (f.name[loc] or f.name.enUS) or key
end
