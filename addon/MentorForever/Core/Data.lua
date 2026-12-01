-- Mentor Forever: Zugriff auf das Datenmodul MentorForever_Data (Lehrer, Zähm-Orte).
-- Das Modul ist LoadOnDemand und wird erst geladen, wenn eine Funktion es braucht.
local _, ns = ...
local Game = ns.Game

local Data = {}
ns.Data = Data

Data.ADDON = "MentorForever_Data"

-- Gibt die Datentabelle zurück oder nil und einen Grund: "combat", "missing", "disabled".
function Data.Load()
  if type(MentorForever_Data) == "table" and MentorForever_Data.Trainers then return MentorForever_Data end
  if Game.InCombat() then return nil, "combat" end
  local load = (C_AddOns and C_AddOns.LoadAddOn) or LoadAddOn
  if not load then return nil, "missing" end
  local ok, loaded, reason = pcall(load, Data.ADDON)
  if not ok or (loaded == false or loaded == nil) and type(MentorForever_Data) ~= "table" then
    return nil, (reason == "DISABLED" and "disabled") or "missing"
  end
  if type(MentorForever_Data) ~= "table" then return nil, "missing" end
  return MentorForever_Data
end

-- Prüft einen Ort: Karte als Zahl, x und y von 0 bis 1.
function Data.ValidPlace(map, x, y)
  return type(map) == "number" and type(x) == "number" and type(y) == "number"
    and x >= 0 and x <= 1 and y >= 0 and y <= 1
end

-- Weltposition eines Kartenpunkts: Kontinent, x, y (in Yards) oder nil.
function Data.WorldPos(map, x, y)
  if not (C_Map and C_Map.GetWorldPosFromMapPos and CreateVector2D) then return nil end
  local ok, continent, pos = pcall(C_Map.GetWorldPosFromMapPos, map, CreateVector2D(x, y))
  if not ok or not continent or not pos then return nil end
  local wx, wy
  if pos.GetXY then wx, wy = pos:GetXY() else wx, wy = pos.x, pos.y end
  if not wx then return nil end
  return continent, wx, wy
end

-- Position der Spielfigur: Karte, x, y (0 bis 1) oder nil (z. B. in Instanzen).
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

-- Name einer Karte oder Zone in der Sprache des Spiels.
function Data.MapName(map)
  local info = C_Map and C_Map.GetMapInfo and C_Map.GetMapInfo(map)
  return info and info.name or ("#" .. tostring(map))
end

-- Name eines NPCs in der Sprache des Spiels, sonst nil. Nutzt die Tooltip-Daten des Clients.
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

-- Begleiter-Fähigkeiten (PetAbilities.lua) und wer sie beim Zähmen lehrt (Taming.lua, TamingRanks.lua, TamingSpecial.lua) ---

local petIndex, tamerIndex

-- Ein Rang aus PetAbilities.lua ({ name, rank, spell, level, petLevel, tp, source, families, notFamilies, check }) oder nil.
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

-- Tiere, die diesen Rang beim Zähmen lehren, für die eigene Fraktion, niedrigste Stufe zuerst.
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
    -- Besondere Tiere, die nicht in Taming stehen, aber Ränge lehren (TamingSpecial.lua)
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

-- Name einer Tierfamilie in der Sprache des Spiels (Families.lua), sonst der englische Schlüssel.
function Data.FamilyName(key)
  local d = Data.Load()
  local f = d and d.Families and d.Families[key]
  local loc = GetLocale and GetLocale() or "enUS"
  return f and f.name and (f.name[loc] or f.name.enUS) or key
end
