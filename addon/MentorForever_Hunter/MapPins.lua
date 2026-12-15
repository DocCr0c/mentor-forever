-- Mentor Forever – Hunter: taming spots on the world map and the taming data behind the "Taming" tab.
-- Paw markers from MentorForever_Data.Taming and .TamingSpecial (special beasts), tooltip with beast, level,
-- ability rank and special trait; left click sets the waypoint (TomTom, otherwise the built-in map marker).
-- Also the stable masters the hunter knows (Stables.lua). The core attaches the data provider to WorldMapFrame
-- (module interface, mapProviders); the pin template MentorForeverTamingPinTemplate comes from MapPins.xml. The data
-- module loads only when the map opens.
local _, ns = ...
local core = MentorForever
local L = core.L
local Util, Game = core.Util, core.Game

local MapPins = {}
ns.MapPins = MapPins

MapPins.TEMPLATE = "MentorForeverTamingPinTemplate"
local PIN_SIZE = 30
-- Warm tone that stands out from the beige map; beasts that are too high stay grey.
local PIN_COLOR = { 1, 0.72, 0.2 }
-- Stable masters: the trainer marker in a cooler tone, so they differ from the paws.
local STABLE_COLOR = { 0.55, 0.85, 1 }

local index        -- [UiMapID] = { { entry, x, y }, … }
local waitingForCombat

-- Setting (mapTaming in the module's storage area, on by default) ----------------
function MapPins.Enabled()
  if Game.Class() ~= "HUNTER" then return false end
  local db = core.Modules.Storage("hunter")
  return not (db and db.mapTaming == false)
end

function MapPins.SetEnabled(on)
  local db = core.Modules.Storage("hunter")
  if db then db.mapTaming = on and true or false end
  MapPins.Refresh()
end

-- Data -----------------------------------------------------------------------
local function playerFaction()
  return UnitFactionGroup and UnitFactionGroup("player") or nil
end

local function factionFits(e, faction)
  return e.faction == nil or e.faction == "Neutral" or faction == nil or e.faction == faction
end

-- All valid spots of an entry as a list { { map, x, y }, … }.
function MapPins.Spots(e)
  local out = {}
  local spots = e.spots
  if type(spots) ~= "table" then spots = { { map = e.map, x = e.x, y = e.y } } end
  for _, s in ipairs(spots) do
    local map = type(s) == "table" and (s.map or e.map)
    if map and core.Data.ValidPlace(map, s.x, s.y) then out[#out + 1] = { map = map, x = s.x, y = s.y } end
  end
  return out
end

-- Special beasts (MentorForever_Data.TamingSpecial). If the same beast is already in Taming, npc, tags
-- and note are enough there; all other fields come from the Taming entry. Returns finished entries
-- (special = true); entries without family, level or a valid spot are dropped.
function MapPins.Specials(data)
  local base, list = {}, {}
  for _, e in ipairs(data.Taming or {}) do
    if type(e) == "table" and type(e.npc) == "number" then base[e.npc] = e end
  end
  for _, s in ipairs(data.TamingSpecial or {}) do
    if type(s) == "table" and type(s.npc) == "number" then
      local e = {}
      for k, v in pairs(base[s.npc] or {}) do e[k] = v end
      for k, v in pairs(s) do e[k] = v end
      e.special = true
      if type(e.family) == "string" and type(e.minLevel) == "number" and #MapPins.Spots(e) > 0 then
        list[#list + 1] = e
      end
    end
  end
  return list
end

-- Builds the index per map. Entries without a valid spot are skipped.
-- A special beast replaces the matching Taming entry (tooltip with special trait) or is added.
function MapPins.BuildIndex(data, specials)
  local idx, count = {}, 0
  local faction = playerFaction()
  local special, used = {}, {}
  specials = specials or MapPins.Specials(data)
  for _, e in ipairs(specials) do special[e.npc] = e end
  local function add(e)
    if not factionFits(e, faction) then return end
    for _, s in ipairs(MapPins.Spots(e)) do
      idx[s.map] = idx[s.map] or {}
      table.insert(idx[s.map], { entry = e, x = s.x, y = s.y })
      count = count + 1
    end
  end
  for _, e in ipairs(data.Taming or {}) do
    if type(e) == "table" and type(e.npc) == "number" and not used[e.npc] then
      used[e.npc] = true
      add(special[e.npc] or e)
    end
  end
  for _, e in ipairs(specials) do
    if not used[e.npc] then used[e.npc] = true; add(e) end
  end
  return idx, count
end

-- Loads the data module and builds the index. Returns the index, or nil and a reason.
local specialList, specialByNpc
local function ensureIndex()
  if index then return index end
  local data, why = core.Data.Load()
  if not data then return nil, why end
  specialList, specialByNpc = MapPins.Specials(data), {}
  for _, e in ipairs(specialList) do specialByNpc[e.npc] = e end
  index = MapPins.BuildIndex(data, specialList)
  MapPins.families = data.Families or {}
  return index
end

-- Loads data module, index and family names. Returns true, or nil and a reason ("combat", "missing", "disabled").
function MapPins.Load()
  local idx, why = ensureIndex()
  if not idx then return nil, why end
  return true
end

-- Special beasts for the player's faction ("Taming" tab in the window).
-- Returns the list, or nil and a reason ("combat", "missing", "disabled").
function MapPins.SpecialList()
  local idx, why = ensureIndex()
  if not idx then return nil, why end
  local faction, out = playerFaction(), {}
  for _, e in ipairs(specialList or {}) do
    if factionFits(e, faction) then out[#out + 1] = e end
  end
  return out
end

-- The spot of an entry closest to the character (same continent), otherwise the first one.
-- Returns map, x, y and the distance (squared, only for comparing; nil on another continent), or nil.
function MapPins.BestSpot(e)
  local spots = MapPins.Spots(e)
  local best, bestDist = spots[1], nil
  local pmap, px, py = core.Data.PlayerPlace()
  local pc, pwx, pwy
  if pmap then pc, pwx, pwy = core.Data.WorldPos(pmap, px, py) end
  for _, s in ipairs(pc and spots or {}) do
    local c, wx, wy = core.Data.WorldPos(s.map, s.x, s.y)
    if c and c == pc then
      local d = (wx - pwx) ^ 2 + (wy - pwy) ^ 2
      if not bestDist or d < bestDist then best, bestDist = s, d end
    end
  end
  if not best then return nil end
  return best.map, best.x, best.y, bestDist
end

-- The best beast that teaches a pet ability rank (spell ID) when tamed: first beasts the player can already
-- tame at their level, of those the nearest on the player's continent, otherwise the lowest-level one.
-- Based on core.Data.PetAbilityTamers (player's faction, lowest level first). Returns the entry or nil; for a
-- special beast the merged entry with all its spawn points.
function MapPins.BestTamer(spell)
  local tamers = core.Data.PetAbilityTamers and core.Data.PetAbilityTamers(spell) or {}
  ensureIndex()
  local best, bestKey
  for i, e in ipairs(tamers) do
    e = specialByNpc and specialByNpc[e.npc] or e -- a special beast has all its spawn points
    if #MapPins.Spots(e) > 0 then
      local _, _, _, dist = MapPins.BestSpot(e)
      -- Order: tameable before too high, same continent before another, then distance, then level
      local key = { MapPins.TooHigh(e) and 1 or 0, dist and 0 or 1, dist or 0, i }
      local better = not bestKey
      if bestKey then
        for k = 1, 4 do
          if key[k] ~= bestKey[k] then better = key[k] < bestKey[k]; break end
        end
      end
      if better then best, bestKey = e, key end
    end
  end
  return best
end

-- Tooltip texts -----------------------------------------------------------------
local function locale()
  return (core.GetLanguage and core.GetLanguage()) or (GetLocale and GetLocale()) or "enUS"
end

function MapPins.FamilyName(key)
  local f = MapPins.families and MapPins.families[key]
  if not f then return key, nil end
  local names = f.name or {}
  return names[locale()] or names.enUS or key, f.icon
end

function MapPins.CreatureName(e)
  return core.Data.NpcName(e.npc) or (e.name and (e.name[locale()] or e.name.enUS)) or ("#" .. e.npc)
end

function MapPins.LevelText(e)
  local lo, hi = e.minLevel, e.maxLevel or e.minLevel
  if not lo then return nil end
  if hi and hi ~= lo then return L.MAP_PIN_LEVEL:format(lo .. "–" .. hi) end
  return L.MAP_PIN_LEVEL:format(tostring(lo))
end

function MapPins.AbilitiesText(e)
  local parts = {}
  for _, a in ipairs(e.abilities or {}) do
    if a.spell then parts[#parts + 1] = Game.SpellLabel(a.spell)
    elseif a.key then parts[#parts + 1] = a.rank and (a.key .. " " .. a.rank) or a.key end
  end
  if #parts == 0 then return nil end
  return L.MAP_PIN_ABILITIES:format(table.concat(parts, ", "))
end

-- Too high for the player's level? (hunters can only tame beasts up to their own level)
function MapPins.TooHigh(e)
  return (e.minLevel or 0) > Game.Level()
end

-- Special traits as tags, e.g. "Rare · Special look". Empty if there are none.
local TAG_ORDER = { "look", "ability", "exotic", "new" }
local TAG_TEXT = { look = "TAMING_TAG_LOOK", ability = "TAMING_TAG_ABILITY", exotic = "TAMING_TAG_EXOTIC",
  new = "TAMING_TAG_NEW" }
MapPins.TAGS = { rare = true, elite = true, look = true, ability = true, exotic = true, new = true }

function MapPins.TagsText(e)
  local has = {}
  for _, t in ipairs(e.tags or {}) do has[t] = true end
  local parts = {}
  if has.rare and has.elite then parts[1] = "|cff0070dd" .. L.TAMING_TAG_RAREELITE .. "|r"
  elseif has.rare then parts[1] = "|cff0070dd" .. L.TAMING_TAG_RARE .. "|r"
  elseif has.elite then parts[1] = L.TAMING_TAG_ELITE end
  for _, t in ipairs(TAG_ORDER) do
    if has[t] then parts[#parts + 1] = L[TAG_TEXT[t]] end
  end
  return table.concat(parts, " · ")
end

-- Sentence about the special trait in the active language; {spell:ID} becomes the ability name with rank from the game.
function MapPins.NoteText(e)
  if not e.note then return nil end
  local text = Util.Text(e.note):gsub("{spell:(%d+)}", function(id) return Game.SpellLabel(tonumber(id)) end)
  return text
end

-- The client only knows the name in the game language once it has loaded the creature. If it is missing, Mentor
-- asks again shortly after and rebuilds the tooltip (at most three times).
local function retryName(owner, e, tries)
  if tries > 3 or not C_Timer then return end
  C_Timer.After(0.4, function()
    if not (GameTooltip:IsOwned(owner) and owner.spot and owner.spot.entry == e) then return end
    if core.Data.NpcName(e.npc) then MapPins.ShowTooltip(owner, e) else retryName(owner, e, tries + 1) end
  end)
end

function MapPins.ShowTooltip(owner, e)
  local tip = GameTooltip
  tip:SetOwner(owner, "ANCHOR_RIGHT")
  local localName = core.Data.NpcName(e.npc)
  if localName then
    tip:SetText(localName, 1, 0.82, 0)
  else
    -- Fallback name from the data (English), grey, until the game delivers its own name
    tip:SetText(MapPins.CreatureName(e), 0.75, 0.75, 0.75)
    retryName(owner, e, 1)
  end
  local family, icon = MapPins.FamilyName(e.family)
  if family then
    local label = L.MAP_PIN_TAMEABLE:format(family)
    if icon then label = ("|T%d:16:16:0:0|t %s"):format(icon, label) end
    tip:AddLine(label, 1, 1, 1)
  end
  local level = MapPins.LevelText(e)
  if level then
    if MapPins.TooHigh(e) then tip:AddLine(level, 1, 0.25, 0.25) else tip:AddLine(level, 1, 1, 1) end
  end
  local tags = MapPins.TagsText(e)
  if tags ~= "" then tip:AddLine(tags, 1, 0.82, 0, true) end
  if e.note then tip:AddLine(MapPins.NoteText(e), 0.9, 0.9, 0.9, true) end
  local abilities = MapPins.AbilitiesText(e)
  if abilities then tip:AddLine(abilities, 1, 1, 1, true) end
  if MapPins.TooHigh(e) then tip:AddLine(L.MAP_PIN_TOO_HIGH:format(e.minLevel), 1, 0.25, 0.25, true) end
  if not e.verified then tip:AddLine(L.TRAINER_UNVERIFIED, 0.6, 0.6, 0.6, true) end
  tip:AddLine(L.MAP_PIN_CLICK, 0.5, 0.82, 0.5)
  tip:Show()
end

-- Left click: set the waypoint and confirm briefly in chat.
function MapPins.SetWaypoint(map, x, y, e)
  local name = MapPins.CreatureName(e)
  core.Travel.Stop() -- a new target ends an older "Find trainer" route (it would clear or move this marker)
  local result, why = core.Waypoint.Set(map, x, y, name)
  if result then Util.Print(L.TRAINER_WAYPOINT_SET, name)
  elseif why == "map" then Util.Print(L.MAP_PIN_FAILED)
  else Util.Print(L.MAP_PIN_WAYPOINT_FAILED) end
  return result, why
end

-- Pin --------------------------------------------------------------------------
-- The mixin table must exist at load time (the XML template names it).
-- The base functions of MapCanvasPinMixin are added once Blizzard's map has loaded.
MentorForeverTamingPinMixin = {}
local Pin = MentorForeverTamingPinMixin

function Pin:OnLoad()
  self:SetSize(PIN_SIZE, PIN_SIZE)
  -- Dark shadow under the marker so it is easy to see on a light map.
  self.Shadow = self:CreateTexture(nil, "BACKGROUND")
  self.Shadow:SetSize(PIN_SIZE + 6, PIN_SIZE + 6)
  self.Shadow:SetPoint("BOTTOM", self, "CENTER", 1, -3)
  self.Shadow:SetVertexColor(0, 0, 0)
  self.Shadow:SetAlpha(0.75)
  self.Texture = self:CreateTexture(nil, "ARTWORK")
  self.Texture:SetSize(PIN_SIZE, PIN_SIZE)
  self.Texture:ClearAllPoints()
  -- The marker's tip points at the spot: image above the centre, click area shifted with it.
  self.Texture:SetPoint("BOTTOM", self, "CENTER", 0, 0)
  self:SetHitRectInsets(0, 0, -PIN_SIZE / 2, PIN_SIZE / 2)
  self.Highlight = self:CreateTexture(nil, "HIGHLIGHT")
  self.Highlight:SetAllPoints(self.Texture)
  self.Highlight:SetBlendMode("ADD")
  self.Highlight:SetAlpha(0.35)
  if self.SetScalingLimits then self:SetScalingLimits(1, 1.0, 1.25) end
  if self.UseFrameLevelType then self:UseFrameLevelType("PIN_FRAME_LEVEL_PET_TAMER") end
end

-- Stable master marker: spot = { x, y, stable = entry from Trainers.List("stable") }.
local function acquireStable(self, spot)
  local path = core.Media("icon", "pin-lehrer")
  self.Texture:SetTexture(path)
  self.Highlight:SetTexture(path)
  self.Shadow:SetTexture(path)
  self.Texture:SetDesaturated(false)
  self.Texture:SetVertexColor(STABLE_COLOR[1], STABLE_COLOR[2], STABLE_COLOR[3])
  self.Texture:SetAlpha(1)
  self:SetPosition(spot.x, spot.y)
end

function MapPins.ShowStableTooltip(owner, e)
  local tip = GameTooltip
  tip:SetOwner(owner, "ANCHOR_RIGHT")
  tip:SetText(core.Trainers.Name(e), 1, 0.82, 0)
  tip:AddLine(L.STABLE_HEADER, 1, 1, 1)
  if e.seen then tip:AddLine(L.STABLE_SEEN, 0.6, 0.85, 0.6, true)
  elseif not e.verified then tip:AddLine(L.TRAINER_UNVERIFIED, 0.7, 0.7, 0.7, true) end
  tip:AddLine(L.MAP_PIN_CLICK, 0.6, 0.6, 0.6, true)
  tip:Show()
end

function Pin:OnAcquired(spot, mapID)
  self.spot, self.mapID = spot, mapID
  if spot.stable then return acquireStable(self, spot) end
  local path = core.Media("icon", "pin-zaehm-ort")
  self.Texture:SetTexture(path)
  self.Highlight:SetTexture(path)
  self.Shadow:SetTexture(path)
  local tooHigh = MapPins.TooHigh(spot.entry)
  self.Texture:SetDesaturated(tooHigh)
  if tooHigh then self.Texture:SetVertexColor(1, 1, 1)
  else self.Texture:SetVertexColor(PIN_COLOR[1], PIN_COLOR[2], PIN_COLOR[3]) end
  self.Texture:SetAlpha(tooHigh and 0.7 or 1)
  self:SetPosition(spot.x, spot.y)
end

function Pin:OnMouseEnter()
  if not self.spot then return end
  if self.spot.stable then MapPins.ShowStableTooltip(self, self.spot.stable)
  else MapPins.ShowTooltip(self, self.spot.entry) end
end

function Pin:OnMouseLeave()
  GameTooltip:Hide()
end

function Pin:OnMouseClickAction(button)
  if button ~= "LeftButton" or not self.spot then return end
  local st = self.spot.stable
  if st then
    local name = core.Trainers.Name(st)
    core.Travel.Stop()
    if core.Waypoint.Set(self.mapID, self.spot.x, self.spot.y, name) then Util.Print(L.TRAINER_WAYPOINT_SET, name)
    else Util.Print(L.MAP_PIN_FAILED) end
  else
    MapPins.SetWaypoint(self.mapID, self.spot.x, self.spot.y, self.spot.entry)
  end
end

-- Data provider -----------------------------------------------------------------
-- The core adds MapCanvasDataProviderMixin and attaches it to WorldMapFrame (module interface).
local Provider = {}
MapPins.provider = Provider

-- The pin needs the base functions of MapCanvasPinMixin before the first AcquirePin; that mixin exists once
-- Blizzard's map has loaded, which is always true when the map asks for data.
local function preparePin()
  if Pin.SetPosition or not MapCanvasPinMixin then return end
  for k, v in pairs(MapCanvasPinMixin) do
    if Pin[k] == nil then Pin[k] = v end
  end
end

function Provider:RemoveAllData()
  self:GetMap():RemoveAllPinsByTemplate(MapPins.TEMPLATE)
end

-- Stable masters on this map (own visits and data module); pins only on the map where they stand.
function MapPins.StableSpots(mapID)
  local out = {}
  local Stables = ns.Stables
  if not (Stables and Stables.MapEnabled() and Game.Class() == "HUNTER") then return out end
  for _, e in ipairs(Stables.List()) do
    if e.map == mapID then out[#out + 1] = { x = e.x, y = e.y, stable = e } end
  end
  return out
end

function Provider:RefreshAllData()
  self:RemoveAllData()
  local map = self:GetMap()
  local mapID = map:GetMapID()
  if not mapID then return end
  preparePin()
  if MapPins.Enabled() then
    local idx, why = ensureIndex()
    if idx then
      for _, spot in ipairs(idx[mapID] or {}) do map:AcquirePin(MapPins.TEMPLATE, spot, mapID) end
    else
      waitingForCombat = (why == "combat")
    end
  end
  for _, spot in ipairs(MapPins.StableSpots(mapID)) do map:AcquirePin(MapPins.TEMPLATE, spot, mapID) end
end

-- Redraw if the map is open (level up, setting, end of combat).
function MapPins.Refresh()
  if Provider.attached and WorldMapFrame and WorldMapFrame:IsShown() then Provider:RefreshAllData() end
end

-- Toggle in the world map's filter menu (magnifier top right). Same setting as in the options.
local menuAdded
function MapPins.AddMapFilter()
  if menuAdded or not (Menu and Menu.ModifyMenu) then return menuAdded == true end
  menuAdded = true
  Menu.ModifyMenu("MENU_WORLD_MAP_TRACKING", function(_, root)
    if Game.Class() ~= "HUNTER" or not root then return end
    root:CreateDivider()
    root:CreateTitle(L.ADDON_NAME)
    root:CreateCheckbox(L.MAP_FILTER_TAMING, function() return MapPins.Enabled() end, function()
      MapPins.SetEnabled(not MapPins.Enabled())
      if core.Settings then core.Settings.Refresh() end
    end)
    root:CreateCheckbox(L.STABLE_HEADER, function() return ns.Stables.MapEnabled() end, function()
      ns.Stables.SetMapEnabled(not ns.Stables.MapEnabled())
      if core.Settings then core.Settings.Refresh() end
    end)
  end)
  return true
end

-- For /mentor debug and tests
function MapPins.Count()
  if not index then return 0 end
  local n = 0
  for _, list in pairs(index) do n = n + #list end
  return n
end

-- Events -------------------------------------------------------------------------
-- The module loads while the core handles PLAYER_LOGIN, so the map filter is added right away.
MapPins.AddMapFilter()
local events = CreateFrame("Frame")
events:SetScript("OnEvent", function(_, event)
  if event == "PLAYER_REGEN_ENABLED" then
    if waitingForCombat then waitingForCombat = false; MapPins.Refresh() end
  elseif event == "PLAYER_LEVEL_UP" then
    if C_Timer then C_Timer.After(0.5, MapPins.Refresh) else MapPins.Refresh() end
  end
end)
for _, e in ipairs({ "PLAYER_REGEN_ENABLED", "PLAYER_LEVEL_UP" }) do
  pcall(events.RegisterEvent, events, e)
end
