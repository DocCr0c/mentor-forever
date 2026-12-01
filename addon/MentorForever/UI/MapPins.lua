-- Mentor Forever: Zähm-Orte für Jäger auf der Weltkarte.
-- Pfoten-Markierungen aus MentorForever_Data.Taming und .TamingSpecial (besondere Tiere),
-- Tooltip mit Tier, Stufe, Fähigkeitsrang und Besonderheit,
-- Linksklick setzt das Ziel (TomTom, sonst eingebaute Kartenmarkierung über ns.Waypoint).
-- Technik: eigener Datenanbieter für WorldMapFrame (MapCanvasDataProviderMixin) und die Pin-Vorlage
-- MentorForeverTamingPinTemplate aus MapPins.xml. Das Datenmodul wird erst beim Öffnen der Karte geladen.
local _, ns = ...
local L = ns.L
local Util, Game = ns.Util, ns.Game

local MapPins = {}
ns.MapPins = MapPins

MapPins.TEMPLATE = "MentorForeverTamingPinTemplate"
local PIN_SIZE = 30
-- Warmer Ton, hebt sich von der beigen Karte ab; zu hohe Tiere bleiben grau.
local PIN_COLOR = { 1, 0.72, 0.2 }

local index        -- [UiMapID] = { { entry, x, y }, … }
local provider     -- Datenanbieter, sobald die Weltkarte da ist
local waitingForCombat

-- Einstellung (MentorForeverDB.mapTaming, Standard an) -----------------------
function MapPins.Enabled()
  if Game.Class() ~= "HUNTER" then return false end
  return not (MentorForeverDB and MentorForeverDB.mapTaming == false)
end

function MapPins.SetEnabled(on)
  if MentorForeverDB then MentorForeverDB.mapTaming = on and true or false end
  MapPins.Refresh()
end

-- Daten ----------------------------------------------------------------------
local function playerFaction()
  return UnitFactionGroup and UnitFactionGroup("player") or nil
end

local function factionFits(e, faction)
  return e.faction == nil or e.faction == "Neutral" or faction == nil or e.faction == faction
end

-- Alle gültigen Orte eines Eintrags als Liste { { map, x, y }, … }.
function MapPins.Spots(e)
  local out = {}
  local spots = e.spots
  if type(spots) ~= "table" then spots = { { map = e.map, x = e.x, y = e.y } } end
  for _, s in ipairs(spots) do
    local map = type(s) == "table" and (s.map or e.map)
    if map and ns.Data.ValidPlace(map, s.x, s.y) then out[#out + 1] = { map = map, x = s.x, y = s.y } end
  end
  return out
end

-- Besondere Tiere (MentorForever_Data.TamingSpecial). Steht dasselbe Tier schon in Taming, reichen
-- dort npc, tags und note; alle übrigen Felder kommen aus dem Taming-Eintrag. Gibt fertige Einträge
-- (special = true) zurück; Einträge ohne Familie, Stufe oder gültigen Ort fallen weg.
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

-- Baut den Index je Karte. Einträge ohne gültigen Ort werden übersprungen.
-- Ein besonderes Tier ersetzt den gleichen Taming-Eintrag (Tooltip mit Besonderheit) oder kommt dazu.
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

-- Lädt das Datenmodul und baut den Index. Gibt den Index zurück oder nil und einen Grund.
local specialList
local function ensureIndex()
  if index then return index end
  local data, why = ns.Data.Load()
  if not data then return nil, why end
  specialList = MapPins.Specials(data)
  index = MapPins.BuildIndex(data, specialList)
  MapPins.families = data.Families or {}
  return index
end

-- Lädt Datenmodul, Index und Familiennamen. Gibt true zurück oder nil und einen Grund ("combat", "missing", "disabled").
function MapPins.Load()
  local idx, why = ensureIndex()
  if not idx then return nil, why end
  return true
end

-- Besondere Tiere für die eigene Fraktion (Reiter „Zähmen“ im Fenster).
-- Gibt die Liste zurück oder nil und einen Grund ("combat", "missing", "disabled").
function MapPins.SpecialList()
  local idx, why = ensureIndex()
  if not idx then return nil, why end
  local faction, out = playerFaction(), {}
  for _, e in ipairs(specialList or {}) do
    if factionFits(e, faction) then out[#out + 1] = e end
  end
  return out
end

-- Der Ort eines Eintrags, der der Spielfigur am nächsten liegt (gleicher Kontinent), sonst der erste.
-- Gibt map, x, y und die Entfernung (Quadrat, nur zum Vergleichen; nil auf anderem Kontinent) zurück oder nil.
function MapPins.BestSpot(e)
  local spots = MapPins.Spots(e)
  local best, bestDist = spots[1], nil
  local pmap, px, py = ns.Data.PlayerPlace()
  local pc, pwx, pwy
  if pmap then pc, pwx, pwy = ns.Data.WorldPos(pmap, px, py) end
  for _, s in ipairs(pc and spots or {}) do
    local c, wx, wy = ns.Data.WorldPos(s.map, s.x, s.y)
    if c and c == pc then
      local d = (wx - pwx) ^ 2 + (wy - pwy) ^ 2
      if not bestDist or d < bestDist then best, bestDist = s, d end
    end
  end
  if not best then return nil end
  return best.map, best.x, best.y, bestDist
end

-- Das beste Tier, das einen Begleiter-Rang (Zauber-ID) beim Zähmen lehrt: zuerst Tiere, die man auf der
-- eigenen Stufe schon zähmen kann, davon das nächste auf dem eigenen Kontinent, sonst das niedrigststufige.
-- Grundlage: ns.Data.PetAbilityTamers (eigene Fraktion, niedrigste Stufe zuerst). Gibt den Eintrag oder nil zurück.
function MapPins.BestTamer(spell)
  local tamers = ns.Data.PetAbilityTamers and ns.Data.PetAbilityTamers(spell) or {}
  local best, bestKey
  for i, e in ipairs(tamers) do
    if #MapPins.Spots(e) > 0 then
      local _, _, _, dist = MapPins.BestSpot(e)
      -- Rangfolge: zähmbar vor zu hoch, gleicher Kontinent vor anderem, dann Entfernung, dann Stufe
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

-- Texte für den Tooltip --------------------------------------------------------
local function locale()
  return (ns.GetLanguage and ns.GetLanguage()) or (GetLocale and GetLocale()) or "enUS"
end

function MapPins.FamilyName(key)
  local f = MapPins.families and MapPins.families[key]
  if not f then return key, nil end
  local names = f.name or {}
  return names[locale()] or names.enUS or key, f.icon
end

function MapPins.CreatureName(e)
  return ns.Data.NpcName(e.npc) or (e.name and (e.name[locale()] or e.name.enUS)) or ("#" .. e.npc)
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

-- Zu hoch für die eigene Stufe? (Jäger zähmen nur Tiere bis zur eigenen Stufe)
function MapPins.TooHigh(e)
  return (e.minLevel or 0) > Game.Level()
end

-- Besonderheit als Marken, z. B. „Selten · Besonderes Aussehen“. Leer, wenn keine.
local TAG_ORDER = { "look", "ability", "exotic", "new" }
local TAG_TEXT = { look = "TAMING_TAG_LOOK", ability = "TAMING_TAG_ABILITY", exotic = "TAMING_TAG_EXOTIC", new = "TAMING_TAG_NEW" }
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

-- Satz zur Besonderheit in der aktiven Sprache; {spell:ID} wird zum Fähigkeitsnamen mit Rang aus dem Spiel.
function MapPins.NoteText(e)
  if not e.note then return nil end
  local text = Util.Text(e.note):gsub("{spell:(%d+)}", function(id) return Game.SpellLabel(tonumber(id)) end)
  return text
end

-- Den Namen in der Spielsprache kennt der Client erst, wenn er das Wesen einmal geladen hat. Fehlt er, fragt
-- Mentor kurz danach noch einmal nach und baut den Tooltip neu auf (höchstens dreimal).
local function retryName(owner, e, tries)
  if tries > 3 or not C_Timer then return end
  C_Timer.After(0.4, function()
    if not (GameTooltip:IsOwned(owner) and owner.spot and owner.spot.entry == e) then return end
    if ns.Data.NpcName(e.npc) then MapPins.ShowTooltip(owner, e) else retryName(owner, e, tries + 1) end
  end)
end

function MapPins.ShowTooltip(owner, e)
  local tip = GameTooltip
  tip:SetOwner(owner, "ANCHOR_RIGHT")
  local localName = ns.Data.NpcName(e.npc)
  if localName then
    tip:SetText(localName, 1, 0.82, 0)
  else
    -- Ersatzname aus den Daten (Englisch), grau, bis das Spiel den eigenen Namen liefert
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

-- Linksklick: Ziel setzen und kurz im Chat bestätigen.
function MapPins.SetWaypoint(map, x, y, e)
  local name = MapPins.CreatureName(e)
  local result, why = ns.Waypoint.Set(map, x, y, name)
  if result then Util.Print(L.TRAINER_WAYPOINT_SET, name)
  elseif why == "map" then Util.Print(L.MAP_PIN_FAILED)
  else Util.Print(L.MAP_PIN_WAYPOINT_FAILED) end
  return result, why
end

-- Pin --------------------------------------------------------------------------
-- Die Mixin-Tabelle muss schon beim Laden existieren (die XML-Vorlage nennt sie beim Namen).
-- Die Grundfunktionen von MapCanvasPinMixin kommen dazu, sobald Blizzards Karte geladen ist.
MentorForeverTamingPinMixin = {}
local Pin = MentorForeverTamingPinMixin

function Pin:OnLoad()
  self:SetSize(PIN_SIZE, PIN_SIZE)
  -- Dunkler Schatten unter der Markierung, damit sie auf heller Karte gut zu sehen ist.
  self.Shadow = self:CreateTexture(nil, "BACKGROUND")
  self.Shadow:SetSize(PIN_SIZE + 6, PIN_SIZE + 6)
  self.Shadow:SetPoint("BOTTOM", self, "CENTER", 1, -3)
  self.Shadow:SetVertexColor(0, 0, 0)
  self.Shadow:SetAlpha(0.75)
  self.Texture = self:CreateTexture(nil, "ARTWORK")
  self.Texture:SetSize(PIN_SIZE, PIN_SIZE)
  self.Texture:ClearAllPoints()
  -- Spitze der Markierung zeigt auf den Ort: Bild über dem Mittelpunkt, Klickfläche mitverschoben.
  self.Texture:SetPoint("BOTTOM", self, "CENTER", 0, 0)
  self:SetHitRectInsets(0, 0, -PIN_SIZE / 2, PIN_SIZE / 2)
  self.Highlight = self:CreateTexture(nil, "HIGHLIGHT")
  self.Highlight:SetAllPoints(self.Texture)
  self.Highlight:SetBlendMode("ADD")
  self.Highlight:SetAlpha(0.35)
  if self.SetScalingLimits then self:SetScalingLimits(1, 1.0, 1.25) end
  if self.UseFrameLevelType then self:UseFrameLevelType("PIN_FRAME_LEVEL_PET_TAMER") end
end

function Pin:OnAcquired(spot, mapID)
  self.spot, self.mapID = spot, mapID
  local path = ns.Media("icon", "pin-zaehm-ort")
  self.Texture:SetTexture(path)
  self.Highlight:SetTexture(path)
  self.Shadow:SetTexture(path)
  local tooHigh = MapPins.TooHigh(spot.entry)
  self.Texture:SetDesaturated(tooHigh)
  if tooHigh then self.Texture:SetVertexColor(1, 1, 1) else self.Texture:SetVertexColor(PIN_COLOR[1], PIN_COLOR[2], PIN_COLOR[3]) end
  self.Texture:SetAlpha(tooHigh and 0.7 or 1)
  self:SetPosition(spot.x, spot.y)
end

function Pin:OnMouseEnter()
  if self.spot then MapPins.ShowTooltip(self, self.spot.entry) end
end

function Pin:OnMouseLeave()
  GameTooltip:Hide()
end

function Pin:OnMouseClickAction(button)
  if button == "LeftButton" and self.spot then
    MapPins.SetWaypoint(self.mapID, self.spot.x, self.spot.y, self.spot.entry)
  end
end

-- Datenanbieter -------------------------------------------------------------------
local Provider = {}

function Provider:RemoveAllData()
  self:GetMap():RemoveAllPinsByTemplate(MapPins.TEMPLATE)
end

function Provider:RefreshAllData()
  self:RemoveAllData()
  if not MapPins.Enabled() then return end
  local map = self:GetMap()
  local mapID = map:GetMapID()
  if not mapID then return end
  local idx, why = ensureIndex()
  if not idx then
    waitingForCombat = (why == "combat")
    return
  end
  for _, spot in ipairs(idx[mapID] or {}) do
    map:AcquirePin(MapPins.TEMPLATE, spot, mapID)
  end
end

-- Hängt den Anbieter an die Weltkarte, sobald es sie gibt (Blizzard_WorldMap kann später laden).
function MapPins.Attach()
  if provider or not (WorldMapFrame and WorldMapFrame.AddDataProvider and MapCanvasDataProviderMixin and MapCanvasPinMixin) then
    return provider ~= nil
  end
  for k, v in pairs(MapCanvasPinMixin) do
    if Pin[k] == nil then Pin[k] = v end
  end
  provider = {}
  for k, v in pairs(MapCanvasDataProviderMixin) do provider[k] = v end
  for k, v in pairs(Provider) do provider[k] = v end
  WorldMapFrame:AddDataProvider(provider)
  return true
end

-- Neu zeichnen, wenn die Karte offen ist (Stufenaufstieg, Einstellung, Kampfende).
function MapPins.Refresh()
  if provider and WorldMapFrame and WorldMapFrame:IsShown() then provider:RefreshAllData() end
end

-- Schalter im Filtermenü der Weltkarte (Lupe oben rechts). Gleiche Einstellung wie in den Optionen.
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
      if ns.Settings then ns.Settings.Refresh() end
    end)
  end)
  return true
end

-- Für /mentor debug und Tests
function MapPins.Count()
  if not index then return 0 end
  local n = 0
  for _, list in pairs(index) do n = n + #list end
  return n
end

-- Ereignisse ---------------------------------------------------------------------
local events = CreateFrame("Frame")
events:SetScript("OnEvent", function(self, event, arg1)
  if event == "PLAYER_LOGIN" or (event == "ADDON_LOADED" and arg1 == "Blizzard_WorldMap") then
    if Game.Class() == "HUNTER" then MapPins.Attach(); MapPins.AddMapFilter() end
    -- Steht die Karte (oder ist der Spieler kein Jäger), braucht es ADDON_LOADED nicht mehr.
    if provider or Game.Class() ~= "HUNTER" then self:UnregisterEvent("ADDON_LOADED") end
  elseif event == "PLAYER_REGEN_ENABLED" then
    if waitingForCombat then waitingForCombat = false; MapPins.Refresh() end
  elseif event == "PLAYER_LEVEL_UP" then
    if C_Timer then C_Timer.After(0.5, MapPins.Refresh) else MapPins.Refresh() end
  end
end)
for _, e in ipairs({ "PLAYER_LOGIN", "ADDON_LOADED", "PLAYER_REGEN_ENABLED", "PLAYER_LEVEL_UP" }) do
  pcall(events.RegisterEvent, events, e)
end
