-- Rough imitation of the WoW UI for smoke tests outside the game.
-- Every frame object accepts every method call. Only what the logic needs returns real values.
-- It does not check that things look right, only that opening, switching and importing raise no Lua error.

MOCK = { level = 12, class = "HUNTER", known = { [75] = true, [2973] = true, [13163] = true, [1978] = true },
  macros = {}, events = {}, frames = {}, locale = "deDE", printed = {} }

local function newObject(kind)
  local o = { _kind = kind, _scripts = {}, _shown = true, _text = "", _w = 400, _h = 300, _children = {} }
  local methods = {}
  methods.SetScript = function(self, k, f) self._scripts[k] = f end
  methods.HookScript = function(self, k, f) local old = self._scripts[k]; self._scripts[k] = function(...) if old then old(...) end f(...) end end
  methods.GetScript = function(self, k) return self._scripts[k] end
  methods.Show = function(self) local was = self._shown; self._shown = true; if not was and self._scripts.OnShow then self._scripts.OnShow(self) end end
  methods.Hide = function(self) self._shown = false end
  methods.SetShown = function(self, v) if v then self:Show() else self:Hide() end end
  methods.IsShown = function(self) return self._shown end
  methods.IsVisible = function(self) return self._shown end
  methods.SetText = function(self, t) self._text = t; local fs = rawget(self, "_fs"); if fs then fs._text = t end end
  -- Button text: its own FontString, width roughly 6 per character (small font 5)
  methods.GetFontString = function(self) return rawget(self, "_fs") end
  methods.SetNormalFontObject = function(self, f) self._font = f; local fs = rawget(self, "_fs"); if fs then fs._font = f end end
  methods.SetHighlightFontObject = function(self, f) self._hfont = f end
  methods.GetUnboundedStringWidth = function(self)
    local n = 0
    for _ in tostring(self._text or ""):gmatch("[^\128-\191]") do n = n + 1 end
    return n * ((rawget(self, "_font") == GameFontNormalSmall) and 5 or 6)
  end
  methods.GetText = function(self) return self._text end
  methods.SetTexture = function(self, t) self._texture = t end
  methods.GetTexture = function(self) return self._texture end
  methods.SetAlpha = function(self, a) self._alpha = a end
  methods.GetAlpha = function(self) return self._alpha or 1 end
  methods.SetSize = function(self, w, h) self._w, self._h = w, h end
  methods.SetWidth = function(self, w) self._w = w end
  methods.SetHeight = function(self, h) self._h = h end
  methods.GetWidth = function(self) return self._w end
  methods.GetHeight = function(self) return self._h end
  methods.GetStringHeight = function(self)
    if self._text == "" then return 0 end
    local _, breaks = tostring(self._text):gsub("\n", "")
    return 14 * (breaks + 1)
  end
  -- Anchors are kept (last SetPoint first) so tests can check where something sits.
  methods.SetPoint = function(self, ...)
    local p = rawget(self, "_points") or {}
    rawset(self, "_points", p)
    table.insert(p, 1, { ... })
  end
  methods.ClearAllPoints = function(self) rawset(self, "_points", {}) end
  methods.GetCenter = function() return 100, 100 end
  methods.GetEffectiveScale = function() return 1 end
  methods.GetPoint = function() return "CENTER", nil, "CENTER", 0, 0 end
  methods.GetVerticalScrollRange = function() return 100 end
  methods.GetChecked = function(self) return self._checked end
  methods.SetChecked = function(self, v) self._checked = v end
  methods.CreateTexture = function() local t = newObject("Texture"); table.insert(MOCK.textures, t); return t end
  methods.CreateFontString = function(self) local fs = newObject("FontString"); fs._on = self; return fs end
  methods.SetDesaturated = function(self, v) self._desat = v end
  methods.SetTextColor = function(self, r, g, b) self._color = { r, g, b } end
  methods.CreateAnimationGroup = function() return newObject("AnimationGroup") end
  methods.CreateAnimation = function(self, kind) local o = newObject("Animation"); o._type = kind; return o end
  methods.RegisterEvent = function(self, e) MOCK.events[e] = MOCK.events[e] or {}; table.insert(MOCK.events[e], self) end
  methods.Click = function(self, btn) if self._scripts.OnClick then self._scripts.OnClick(self, btn or "LeftButton") end end
  setmetatable(o, { __index = function(t, k)
    if methods[k] then return methods[k] end
    return function() return nil end
  end })
  -- Building blocks from templates
  o.text = nil
  return o
end

function CreateFrame(kind, name, parent, template)
  local f = newObject(kind)
  f._parent = parent
  f._shown = (kind ~= "Frame" or name == nil) and true or true
  if template and template:find("UIPanelButtonTemplate") then f._fs = newObject("FontString"); f._fs._font = GameFontNormal end
  if template and template:find("CheckButton") then f.text = newObject("FontString") end
  if template and template:find("UICheckButtonTemplate") then f.Text = newObject("FontString") end
  if kind == "PlayerModel" then
    -- 3D model: remembers the creature; "loaded" only if MOCK.modelLoaded is set
    f.SetCreature = function(self, id) MOCK.creature = id end
    f.GetModelFileID = function() return MOCK.modelLoaded and 123456 or nil end
    f.GetFacing = function() return 0 end
  end
  if name then _G[name] = f end
  table.insert(MOCK.frames, f)
  return f
end

MOCK.textures = {}
GameFontNormal, GameFontHighlight, GameFontDisable = { "GameFontNormal" }, { "GameFontHighlight" }, { "GameFontDisable" }
GameFontNormalSmall, GameFontHighlightSmall, GameFontDisableSmall = { "GameFontNormalSmall" }, { "GameFontHighlightSmall" }, { "GameFontDisableSmall" }
-- Font objects: CreateFont(name) makes a named global font; the copy remembers its base and colour.
function CreateFont(name)
  local f = newObject("Font")
  f.SetFontObject = function(self, base) self._base = base end
  f.SetTextColor = function(self, r, g, b) self._color = { r, g, b } end
  if name then _G[name] = f end
  return f
end
UIParent = newObject("Frame")
Minimap = newObject("Frame")
GameTooltip = newObject("GameTooltip")
DEFAULT_CHAT_FRAME = { AddMessage = function(_, m) table.insert(MOCK.printed, m) end }
UISpecialFrames = {}
ChatFontNormal = {}
LOCALIZED_CLASS_NAMES_MALE = { HUNTER = "Jäger" }
-- Forever has no MAX_*_MACROS globals; its macro UI reads Constants.MacroConsts (MacroConstantsDocumentation).
Constants = Constants or {}
Constants.MacroConsts = { MAX_ACCOUNT_MACROS = 120, MAX_CHARACTER_MACROS = 30 }
SlashCmdList = {}
function GameTooltip_Hide() end
function tinsert(t, v) table.insert(t, v) end
function wipe(t) for k in pairs(t) do t[k] = nil end return t end
function strtrim(s) return (s:gsub("^%s+", ""):gsub("%s+$", "")) end
function strsplit(sep, s) local out = {} for part in (s .. sep):gmatch("(.-)" .. sep:gsub("%p", "%%%0")) do out[#out + 1] = part end return unpack(out) end
function hooksecurefunc(t, k, f) if type(t) == "string" then t, k, f = _G, t, k end local old = t[k]; t[k] = function(...) local r = { old(...) }; f(...); return unpack(r) end end
function GetLocale() return MOCK.locale end
function GetBuildInfo() return "1.60.1", "71139", "Nov 2026", 16001 end
function GetTime() return MOCK.time or 0 end
function InCombatLockdown() return MOCK.combat or false end
function UnitLevel(unit) if unit == "pet" then return MOCK.petLevel or 0 end return MOCK.level end
function UnitExists(unit) if unit == "pet" then return MOCK.petLevel ~= nil end return unit == "player" end
function UnitClass() return "Jäger", MOCK.class end
function UnitRace() return "Zwerg", MOCK.race or "Dwarf" end
function UnitName() return "Testlehrer" end
function UnitCreatureFamily(unit) if unit == "pet" then return MOCK.petFamily end end
function UnitFactionGroup() return "Alliance" end
AddonCompartmentFrame = { RegisterAddon = function(self, data) MOCK.compartment = data end }
function GetCursorPosition() return 120, 130 end
function date(f) return "2026-12-01" end
C_Timer = { After = function(_, f) table.insert(MOCK.timers, f) end }
MOCK.timers = {}
function MOCK.runTimers() local n = 0 while #MOCK.timers > 0 and n < 50 do local f = table.remove(MOCK.timers, 1); f(); n = n + 1 end end
C_AddOns = { IsAddOnLoaded = function(name) return MOCK.loaded and MOCK.loaded[name] end,
  LoadAddOn = function(name)
    if MOCK.loadModule and MOCK.loadModule(name) == false then return false, "MISSING" end
    return true
  end,
  GetAddOnMetadata = function(name, field) return MOCK.metadata and MOCK.metadata[name .. "|" .. field] end }
C_Spell = {
  GetSpellName = function(id) return "Zauber" .. id end,
  GetSpellSubtext = function(id) return "Rang 1" end,
  GetSpellTexture = function(id) return 1000 + id end,
  DoesSpellExist = function(id) return id < 2000000 end,
  RequestLoadSpellData = function() end,
}
-- Spellbook as in WoW Forever (12.x): only C_SpellBook; the old globals IsSpellKnown/IsPlayerSpell are left out
-- on purpose.
Enum = Enum or {}
Enum.SpellBookSpellBank = { Player = 0, Pet = 1 }
local function bankOf(bank) return bank == Enum.SpellBookSpellBank.Pet and (MOCK.petKnown or {}) or MOCK.known end
C_SpellBook = {
  IsSpellKnown = function(id, bank) return bankOf(bank)[id] or false end,
  IsSpellInSpellBook = function(id, bank, includeOverrides) return bankOf(bank)[id] or false end,
}
C_CurrencyInfo = { GetCoinTextureString = function(m) return tostring(m) .. "c" end }
-- Maps: world position = map point * 1000 yards, continent from MOCK.continent (default 1).
-- MOCK.worldOffset[map] = { ox, oy, size } puts a map at its own place for route tests.
MOCK.continent = { [1411] = 2, [1412] = 2, [1413] = 2, [1438] = 2, [1454] = 2, [1456] = 2, [1457] = 2 }
MOCK.playerMap, MOCK.playerX, MOCK.playerY = 1429, 0.5, 0.4
function CreateVector2D(x, y) return { x = x, y = y, GetXY = function(self) return self.x, self.y end } end
UiMapPoint = { CreateFromCoordinates = function(map, x, y) return { uiMapID = map, position = CreateVector2D(x, y) } end }
C_Map = {
  GetBestMapForUnit = function() return MOCK.playerMap end,
  GetPlayerMapPosition = function() if not MOCK.playerMap then return nil end return CreateVector2D(MOCK.playerX, MOCK.playerY) end,
  GetWorldPosFromMapPos = function(map, pos)
    local o = MOCK.worldOffset and MOCK.worldOffset[map]
    if o then return MOCK.continent[map] or 1, CreateVector2D(o[1] + pos.x * o[3], o[2] + pos.y * o[3]) end
    return MOCK.continent[map] or 1, CreateVector2D(pos.x * 1000, pos.y * 1000)
  end,
  GetMapPosFromWorldPos = function(continent, pos, map)
    local o = MOCK.worldOffset and MOCK.worldOffset[map]
    if o then return map, CreateVector2D((pos.x - o[1]) / o[3], (pos.y - o[2]) / o[3]) end
    return map, CreateVector2D(pos.x / 1000, pos.y / 1000)
  end,
  GetMapInfo = function(map)
    return { mapID = map, name = "Karte" .. map, parentMapID = MOCK.parents and MOCK.parents[map] or 0 }
  end,
  CanSetUserWaypointOnMap = function(map) return map ~= 9999 end,
  SetUserWaypoint = function(point) MOCK.waypoint = point end,
  ClearUserWaypoint = function() MOCK.waypoint = nil end,
  GetUserWaypoint = function() return MOCK.waypoint end,
}
-- Game confirmations (StaticPopup): remembers the last one; the test accepts it by hand.
StaticPopupDialogs = {}
function StaticPopup_Show(which, a1, a2, data)
  MOCK.popup = { which = which, text_arg1 = a1, text_arg2 = a2, data = data }; return {}
end
-- Items: MOCK.bags[id] = count, MOCK.equipped[id] = true (key items, 1.4.0)
MOCK.bags, MOCK.equipped = {}, {}
C_Item = {
  GetItemCount = function(id) return MOCK.bags[id] or 0 end,
  IsEquippedItem = function(id) return MOCK.equipped[id] == true end,
  GetItemNameByID = function(id) return "Gegenstand Nr. " .. id end,
  GetItemIconByID = function() return 134400 end,
  DoesItemExistByID = function(id) return id < 900000 end,
  RequestLoadItemDataByID = function() end,
}
C_SuperTrack = { SetSuperTrackedUserWaypoint = function(v) MOCK.superTrack = v end }
-- Talent tree: two nodes with names as in the German client
C_ClassTalents = { GetActiveConfigID = function() return 1 end }
C_Traits = {
  GetConfigInfo = function() return { treeIDs = { 10 } } end,
  GetTreeNodes = function() return { 101, 102 } end,
  GetNodeInfo = function(_, id) return { ID = id, entryIDs = { id * 10 }, activeRank = id == 101 and 2 or 0, maxRanks = 5, posX = 1, posY = 1 } end,
  GetEntryInfo = function(_, e) return { definitionID = e } end,
  GetDefinitionInfo = function(d) return { spellID = d, overrideName = d == 1010 and "Tödliche Aspekte" or "Belastbarkeit-Ausbildung" } end,
}
-- Macros
function GetMacroIndexByName(name) for i, m in ipairs(MOCK.macros) do if m.name == name then return i end end return 0 end
function GetMacroInfo(i) local m = MOCK.macros[i]; if m then return m.name, m.icon, m.body end end
function GetNumMacros() return 0, #MOCK.macros end
function CreateMacro(name, icon, body, perChar) table.insert(MOCK.macros, { name = name, icon = icon, body = body }); return #MOCK.macros end
function EditMacro(i, name, icon, body) MOCK.macros[i] = { name = name, icon = icon, body = body }; return i end
function PickupMacro(i) MOCK.picked = i end
-- Action bars: MOCK.actions[slot] = macro index
MOCK.actions = {}
function GetActionInfo(slot) local i = MOCK.actions[slot]; if i then return "macro", i end end
function GetActionText(slot) local i = MOCK.actions[slot]; local m = i and MOCK.macros[i]; return m and m.name end
Settings = { RegisterCanvasLayoutCategory = function(panel, name) return { GetID = function() return 1 end, panel = panel } end,
  RegisterAddOnCategory = function() end, OpenToCategory = function() MOCK.settingsOpened = true end }

function MOCK.fire(event, ...)
  for _, f in ipairs(MOCK.events[event] or {}) do
    if f._scripts.OnEvent then f._scripts.OnEvent(f, event, ...) end
  end
end

-- World map (Blizzard_MapCanvas / Blizzard_WorldMap), only as far as data providers and pins need it
MapCanvasDataProviderMixin = {
  OnAdded = function(self, map) self.owningMap = map end,
  GetMap = function(self) return self.owningMap end,
  RemoveAllData = function() end, RefreshAllData = function() end,
}
MapCanvasPinMixin = {
  OnLoad = function() end, OnAcquired = function() end, OnReleased = function() end,
  SetPosition = function(self, x, y) self.normalizedX, self.normalizedY = x, y end,
  SetScalingLimits = function(self, f, a, b) self.scaleFactor = f end,
  UseFrameLevelType = function(self, t) self.frameLevelType = t end,
  OnClick = function(self, button) if self.OnMouseClickAction then self:OnMouseClickAction(button) end end,
}
MOCK.mapID = 1438
MOCK.pins = {}
WorldMapFrame = CreateFrame("Frame", "WorldMapFrame")
WorldMapFrame._shown = false
WorldMapFrame.dataProviders = {}
function WorldMapFrame:AddDataProvider(p) table.insert(self.dataProviders, p); p:OnAdded(self) end
function WorldMapFrame:GetMapID() return MOCK.mapID end
function WorldMapFrame:RemoveAllPinsByTemplate(t) MOCK.pins[t] = {} end
function WorldMapFrame:AcquirePin(t, ...)
  local pin = CreateFrame("Frame")
  local mixin = _G[(t:gsub("Template$", "Mixin"))]
  for k, v in pairs(mixin) do pin[k] = v end
  pin:OnLoad()
  pin:OnAcquired(...)
  MOCK.pins[t] = MOCK.pins[t] or {}
  table.insert(MOCK.pins[t], pin)
  return pin
end
function WorldMapFrame:RefreshAll() for _, p in ipairs(self.dataProviders) do p:RefreshAllData() end end
MOCK.tooltip = {}
GameTooltip.SetText = function(self, t) MOCK.tooltip = { t } end
GameTooltip.AddLine = function(self, t) table.insert(MOCK.tooltip, t) end
GameTooltip.SetOwner = function(self, o) self._owner = o end
GameTooltip.IsOwned = function(self, o) return self._owner == o end
-- Creature names in the game language: MOCK.npcNames[npc]; if one is missing, the client does not know it yet.
MOCK.npcNames = {}
-- Quest log (C_QuestLog): nothing done and nothing in the log unless a test replaces the functions.
C_QuestLog = {
  IsQuestFlaggedCompleted = function() return false end,
  IsOnQuest = function() return false end,
  IsComplete = function() return false end,
  GetTitleForQuestID = function() return nil end,
  RequestLoadQuestByID = function() end,
}
C_TooltipInfo = C_TooltipInfo or {}
C_TooltipInfo.GetHyperlink = function(link)
  local npc = tonumber(link:match("Creature%-0%-0%-0%-0%-(%d+)"))
  local name = npc and MOCK.npcNames[npc]
  if name then return { lines = { { leftText = name } } } end
  return { lines = {} }
end

-- Menus (Blizzard_Menu): Menu.ModifyMenu remembers the extension per menu tag
MOCK.menus = {}
Menu = { ModifyMenu = function(tag, f) MOCK.menus[tag] = f end }

-- Pets, stable, bags and items as in the Forever client (C_PetInfo, C_StableInfo, C_Container, C_Item).
-- MOCK.containers[bag] = { size = n, [slot] = { id = itemID, count = n } }, MOCK.items[id] = { name, icon, class,
-- sub, stack }, MOCK.inventory[slot] = itemID (0 ammo, 18 ranged, 20 + bag for bags), MOCK.stable[slot] = pet info.
MOCK.happiness, MOCK.foodTypes, MOCK.edible = 3, { "Fleisch", "Fisch" }, {}
MOCK.containers, MOCK.items, MOCK.inventory, MOCK.stable = {}, {}, {}, {}
Constants = Constants or {}
Constants.PetConsts = { MAX_STABLE_SLOTS = 2 }
NUM_BAG_SLOTS = 4
C_PaperDollInfo = { AmmoNeeded = function() return MOCK.ammoNeeded ~= false end }
function HasPetUI() return MOCK.petLevel ~= nil, MOCK.petLevel ~= nil end
C_PetInfo = {
  GetPetHappiness = function() return MOCK.happiness, 100, 0 end,
  GetPetFoodTypes = function() return MOCK.foodTypes end,
  CanPetEatItem = function(id) return MOCK.edible[id] or false end,
}
C_StableInfo = {
  GetStablePetInfo = function(slot) return MOCK.stable[slot] end,
  GetStablePetFoodTypes = function(slot) return MOCK.stable[slot] and MOCK.stable[slot].foods or {} end,
}
local function bagItem(bag, slot) local b = MOCK.containers[bag]; return b and b[slot] end
C_Container = {
  GetContainerNumSlots = function(bag) local b = MOCK.containers[bag]; return b and b.size or 0 end,
  GetContainerItemID = function(bag, slot) local it = bagItem(bag, slot); return it and it.id end,
  GetContainerItemInfo = function(bag, slot)
    local it = bagItem(bag, slot); return it and { itemID = it.id, stackCount = it.count } or nil
  end,
  ContainerIDToInventoryID = function(bag) return 20 + bag end,
}
C_Item = C_Item or {}
local itemName, itemIcon = C_Item.GetItemNameByID, C_Item.GetItemIconByID
C_Item.GetItemNameByID = function(id) return MOCK.items[id] and MOCK.items[id].name or itemName(id) end
C_Item.GetItemIconByID = function(id) return MOCK.items[id] and MOCK.items[id].icon or itemIcon(id) end
C_Item.GetItemMaxStackSizeByID = function(id) return MOCK.items[id] and MOCK.items[id].stack end
C_Item.GetItemInfoInstant = function(id)
  local it = MOCK.items[id]
  if not it then return nil end
  return id, nil, nil, nil, it.icon, it.class, it.sub
end
function GetInventoryItemID(_, slot) return MOCK.inventory[slot] end
function GetInventoryItemCount(_, slot)
  if slot == 0 then return MOCK.inventory[0] and (MOCK.ammoCount or 0) or 0 end
  return MOCK.inventory[slot] and 1 or 0
end
function UnitGUID(unit)
  if unit == "npc" and MOCK.npcGuid then return MOCK.npcGuid end
  return "Creature-0-0-0-0-3352-0"
end
