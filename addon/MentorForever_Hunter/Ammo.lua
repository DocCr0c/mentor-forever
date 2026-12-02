-- Mentor Forever – Hunter: ammunition and quivers. Reads the equipped ranged weapon, the ammo supply and the quiver
-- or ammo pouch from the game, warns when the ammo runs low and names the merchant ammo and quivers for the level.
-- The lists below are maintained by hand (rule D3); sources at each list.
local _, ns = ...
local core = MentorForever
local L, Util = core.L, core.Util

local Ammo = {}
ns.Ammo = Ammo

-- Merchant ammunition by required level. Item IDs, levels and "sold by a vendor" from the Forever client data
-- (foreverchanges.pro, client 1.60.1.71139, item pages 2512 … 11284, read 2026-12-02); IDs and levels match
-- warcraft.wiki.gg (Classic). Names come from the game.
Ammo.LIST = {
  arrow = { { item = 2512, level = 1 }, { item = 2515, level = 10 }, { item = 3030, level = 25 },
    { item = 11285, level = 40 } },
  bullet = { { item = 2516, level = 1 }, { item = 2519, level = 10 }, { item = 3033, level = 25 },
    { item = 11284, level = 40 } },
}

-- Quivers (arrows) and ammo pouches (bullets) from merchants, by slots. Same sources; check = true where the
-- Forever data names no merchant (only crafted or no source) or only one source does.
Ammo.BAGS = {
  quiver = { { item = 2101, slots = 6, level = 1 }, { item = 5439, slots = 8, level = 1 },
    { item = 11362, slots = 10, level = 10 }, { item = 7371, slots = 14, level = 30, check = true } },
  pouch = { { item = 2102, slots = 6, level = 1, check = true }, { item = 5441, slots = 8, level = 1 },
    { item = 11363, slots = 10, level = 10, check = true }, { item = 7372, slots = 14, level = 30, check = true } },
}

-- Item names per language, shown until the game has loaded the item (a fresh client cache shows only the ID).
-- From the Forever client data (wago.tools ItemSparse, build 1.60.1.71139, via tools/guides/fetch_gamedata.py
-- --items into tools/guides/items.json); tests/run.py checks that both agree.
Ammo.NAMES = {
  [2101] = {
    de = "Leichter Köcher", en = "Light Quiver", fr = "Carquois léger", es = "Carcaj ligero", pt = "Aljava Leve",
    ru = "Легкий колчан" },
  [2102] = {
    de = "Kleiner Munitionsbeutel", en = "Small Ammo Pouch", fr = "Petite giberne",
    es = "Faltriquera de munición pequeña", pt = "Bornal Pequeno para Munição", ru = "Небольшой подсумок" },
  [2512] = {
    de = "Rauer Pfeil", en = "Rough Arrow", fr = "Flèche grossière", es = "Flecha basta", pt = "Flecha Rústica",
    ru = "Грубая стрела" },
  [2515] = {
    de = "Scharfer Pfeil", en = "Sharp Arrow", fr = "Flèche pointue", es = "Flecha afilada", pt = "Flecha Afiada",
    ru = "Острая стрела" },
  [2516] = {
    de = "Leichtes Geschoss", en = "Light Shot", fr = "Balle légère", es = "Tiro ligero", pt = "Munição Leve",
    ru = "Легкий патрон" },
  [2519] = {
    de = "Schweres Geschoss", en = "Heavy Shot", fr = "Balle lourde", es = "Tiro pesado", pt = "Munição Pesada",
    ru = "Тяжелый патрон" },
  [3030] = {
    de = "Schneidenpfeil", en = "Razor Arrow", fr = "Flèche rasoir", es = "Flecha cuchilla", pt = "Flecha Navalha",
    ru = "Стрела-бритва" },
  [3033] = {
    de = "Robustes Geschoss", en = "Solid Shot", fr = "Balle dure", es = "Perdigón sólido", pt = "Munição Maciça",
    ru = "Твердый патрон" },
  [5439] = {
    de = "Kleiner Köcher", en = "Small Quiver", fr = "Petit carquois", es = "Carcaj pequeño", pt = "Aljava Pequena",
    ru = "Небольшой колчан" },
  [5441] = {
    de = "Kleiner Geschossbeutel", en = "Small Shot Pouch", fr = "Petite sacoche de poudre",
    es = "Faltriquera de pólvora pequeña", pt = "Bornal Pequeno para Projéteis", ru = "Небольшой патронташ" },
  [7371] = {
    de = "Schwerer Köcher", en = "Heavy Quiver", fr = "Carquois lourd", es = "Carcaj pesado", pt = "Aljava Pesada",
    ru = "Тяжелый колчан" },
  [7372] = {
    de = "Schwerer Ledermunitionsbeutel", en = "Heavy Leather Ammo Pouch", fr = "Giberne en cuir lourd",
    es = "Faltriquera de munición de cuero pesado", pt = "Bornal de Munição de Couro Pesado",
    ru = "Подсумок из толстой кожи" },
  [11284] = {
    de = "Genaue Patronen", en = "Accurate Slugs", fr = "Balles de précision", es = "Balas precisas",
    pt = "Balas de Precisão", ru = "Точные пули" },
  [11285] = {
    de = "Gezackter Pfeil", en = "Jagged Arrow", fr = "Flèche barbelée", es = "Flecha dentada",
    pt = "Flecha Serrilhada", ru = "Зазубренная стрела" },
  [11362] = {
    de = "Mittlerer Köcher", en = "Medium Quiver", fr = "Carquois moyen", es = "Carcaj fino", pt = "Aljava Média",
    ru = "Средний колчан" },
  [11363] = {
    de = "Mittlerer Geschossbeutel", en = "Medium Shot Pouch", fr = "Sacoche moyenne de poudre",
    es = "Faltriquera de pólvora fina", pt = "Bornal Médio para Projéteis", ru = "Средний патронташ" },
}

-- Fallback name of a listed ammo or quiver item in the client language, nil for other items.
function Ammo.FallbackName(id)
  local n = Ammo.NAMES[id]
  return n and Util.Text(n) or nil
end

-- Item classes from the Forever game documentation (ItemConstantsDocumentation: ItemClass, ItemWeaponSubclass,
-- ItemQuiverSubclass); the numbers are only the fallback if Enum is missing.
local function enum(group, name, fallback)
  local g = Enum and Enum[group]
  return g and g[name] or fallback
end
local WEAPON, QUIVER = enum("ItemClass", "Weapon", 2), enum("ItemClass", "Quiver", 11)
local BOWS, GUNS, CROSSBOW = enum("ItemWeaponSubclass", "Bows", 2), enum("ItemWeaponSubclass", "Guns", 3),
  enum("ItemWeaponSubclass", "Crossbow", 18)
local SUB_QUIVER, SUB_POUCH = enum("ItemQuiverSubclass", "Quiver", 2), enum("ItemQuiverSubclass", "Ammopouch", 3)
-- Inventory slots (Blizzard_FrameXMLBase/Constants.lua): INVSLOT_AMMO 0, INVSLOT_RANGED 18.
local AMMO_SLOT = INVSLOT_AMMO or 0
local RANGED_SLOT = INVSLOT_RANGED or 18

local function try(f, ...)
  if type(f) ~= "function" then return nil end
  local res = { pcall(f, ...) }
  if not res[1] then return nil end
  return unpack(res, 2)
end

local function itemClass(id)
  if not (id and C_Item and C_Item.GetItemInfoInstant) then return nil end
  local _, _, _, _, _, classID, subclassID = try(C_Item.GetItemInfoInstant, id)
  return classID, subclassID
end

local function inventoryItem(slot) return GetInventoryItemID and try(GetInventoryItemID, "player", slot) or nil end

-- "arrow", "bullet" or nil (no ranged weapon that uses ammo).
function Ammo.Kind()
  -- The Forever paper doll hides the ammo slot when the realm needs no ammo (C_PaperDollInfo.AmmoNeeded).
  if C_PaperDollInfo and try(C_PaperDollInfo.AmmoNeeded) == false then return nil end
  if UnitUsesAmmo and try(UnitUsesAmmo, "player") == false then return nil end
  local classID, sub = itemClass(inventoryItem(RANGED_SLOT))
  if classID ~= WEAPON then return nil end
  if sub == BOWS or sub == CROSSBOW then return "arrow" end
  if sub == GUNS then return "bullet" end
  return nil
end

-- Equipped quiver or ammo pouch: { item, slots, kind = "quiver"/"pouch" } or nil.
function Ammo.Bag()
  if not (C_Container and C_Container.ContainerIDToInventoryID) then return nil end
  for bag = 1, NUM_BAG_SLOTS or 4 do
    local id = inventoryItem(try(C_Container.ContainerIDToInventoryID, bag))
    local classID, sub = itemClass(id)
    if classID == QUIVER and (sub == SUB_QUIVER or sub == SUB_POUCH) then
      return { item = id, slots = try(C_Container.GetContainerNumSlots, bag) or 0,
        kind = sub == SUB_QUIVER and "quiver" or "pouch" }
    end
  end
  return nil
end

-- Ammo supply: { kind, item, count, stack } or nil without a ranged weapon that uses ammo. item is nil when no
-- ammo is equipped; stack is one full stack of it, from the game.
function Ammo.State()
  local kind = Ammo.Kind()
  if not kind then return nil end
  local item = inventoryItem(AMMO_SLOT)
  local count = 0
  if item then
    count = (GetInventoryItemCount and try(GetInventoryItemCount, "player", AMMO_SLOT))
      or (C_Item and C_Item.GetItemCount and try(C_Item.GetItemCount, item)) or 0
  end
  local stack = item and C_Item and C_Item.GetItemMaxStackSizeByID and try(C_Item.GetItemMaxStackSizeByID, item)
  return { kind = kind, item = item, count = count, stack = stack }
end

-- Low means less than one stack of the equipped ammo (the stack size comes from the game).
function Ammo.IsLow(state)
  if not state then return false end
  if not state.item or state.count <= 0 then return true end
  return type(state.stack) == "number" and state.count < state.stack
end

-- Pure functions for the lists --------------------------------------------------------------------------------------

-- Best entry the level allows and the next one after it: (now, next), each an entry or nil.
function Ammo.Tier(list, level)
  local now, nextOne
  for _, e in ipairs(list or {}) do
    if e.level <= level then now = e elseif not nextOne then nextOne = e end
  end
  return now, nextOne
end

-- Required level of an item from the list, or nil.
function Ammo.LevelOf(list, item)
  for _, e in ipairs(list or {}) do if e.item == item then return e.level end end
  return nil
end

-- Bag with more slots than the current one: (now = best for the level, later = next with more slots).
function Ammo.BetterBag(list, slots, level)
  local now, later
  for _, e in ipairs(list or {}) do
    if e.slots > (slots or 0) then
      if e.level <= level then
        if not now or e.slots > now.slots then now = e end
      elseif not later or e.level < later.level then
        later = e
      end
    end
  end
  if now and later and later.slots <= now.slots then later = nil end
  return now, later
end

-- Reminder --------------------------------------------------------------------------------------------------------

function Ammo.RemindEnabled()
  local d = core.Modules.Storage("hunter")
  return not (d and d.ammoRemind == false)
end

function Ammo.SetRemindEnabled(on)
  local d = core.Modules.Storage("hunter")
  if d then d.ammoRemind = on and true or false end
end

-- Warns once when the ammo drops below one stack and once when it runs out; refilling resets that.
local warned
function Ammo.Check()
  local s = Ammo.State()
  if not s then warned = nil; return nil end
  local level = (not s.item or s.count <= 0) and "empty" or (Ammo.IsLow(s) and "low") or nil
  if level == nil then warned = nil; return nil end
  if warned == level or warned == "empty" or not Ammo.RemindEnabled() then return nil end
  warned = level
  if level == "empty" then Util.Print(L.AMMO_EMPTY) else Util.Print(L.AMMO_LOW, s.count) end
  return level
end
