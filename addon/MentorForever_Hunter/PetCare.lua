-- Mentor Forever – Hunter: pet care. What the summoned pet eats, which food in the bags it eats and how happy it is
-- (C_PetInfo), the pets in the stable (remembered at every stable visit, C_StableInfo) and, per pet, which guide
-- abilities it knows and which are due but missing. Sources: Forever game documentation (PetInfo, StableInfo).
local _, ns = ...
local core = MentorForever
local L, Util, Game = core.L, core.Util, core.Game

local PetCare = {}
ns.PetCare = PetCare

-- Happiness as the game gives it (Blizzard_FrameXML/PetHappiness.lua of the Forever client): 1 unhappy,
-- 2 content, 3 happy.
PetCare.UNHAPPY, PetCare.CONTENT, PetCare.HAPPY = 1, 2, 3
PetCare.HAPPINESS_TEXT = { "PETS_HAPPINESS_1", "PETS_HAPPINESS_2", "PETS_HAPPINESS_3" }

-- Stable slots in Forever (Blizzard_StableUI/Camelot): slot 1 is the current pet, then MAX_STABLE_SLOTS slots.
local CURRENT_SLOT = 1
local function stableSlots()
  local c = Constants and Constants.PetConsts and Constants.PetConsts.MAX_STABLE_SLOTS
  return CURRENT_SLOT + (type(c) == "number" and c or 2)
end

local function db() return core.Modules.Storage("hunter") end
local function charDb() return core.Modules.CharStorage("hunter") end

-- Calls a game function protected; returns its results or nil.
local function try(f, ...)
  if type(f) ~= "function" then return nil end
  local res = { pcall(f, ...) }
  if not res[1] then return nil end
  return unpack(res, 2)
end

local function petInfo(name) return C_PetInfo and C_PetInfo[name] end

local function copyList(t)
  local out = {}
  if type(t) == "table" then for i, v in ipairs(t) do out[i] = v end end
  return out
end

-- Is a hunter pet summoned? (HasPetUI tells hunter pets from other pets.)
function PetCare.HasPet()
  if not (UnitExists and UnitExists("pet")) then return false end
  if HasPetUI then
    local has, hunter = HasPetUI()
    return (has and hunter) and true or false
  end
  return true
end

-- happiness (1–3), damage percentage, loyalty rate of the summoned pet, or nil.
function PetCare.Happiness()
  if not PetCare.HasPet() then return nil end
  local h, dmg, loyalty = try(petInfo("GetPetHappiness"))
  if type(h) ~= "number" then return nil end
  return h, dmg, loyalty
end

-- Food types of the summoned pet in the client language (e.g. "Fleisch"), or an empty list.
function PetCare.FoodTypes()
  if not PetCare.HasPet() then return {} end
  return copyList(try(petInfo("GetPetFoodTypes")))
end

-- Food in the bags that the summoned pet eats, as the game decides (C_PetInfo.CanPetEatItem):
-- list { itemID, count }, most first. Empty without a pet.
function PetCare.FoodInBags()
  local can = petInfo("CanPetEatItem")
  local out = {}
  if not (can and PetCare.HasPet() and C_Container and C_Container.GetContainerNumSlots) then return out end
  local byItem = {}
  for bag = 0, NUM_BAG_SLOTS or 4 do
    for slot = 1, try(C_Container.GetContainerNumSlots, bag) or 0 do
      local id = try(C_Container.GetContainerItemID, bag, slot)
      if id then
        local e = byItem[id]
        if e == nil then
          e = try(can, id) and { itemID = id, count = 0 } or false
          byItem[id] = e
          if e then out[#out + 1] = e end
        end
        if e then
          local info = try(C_Container.GetContainerItemInfo, bag, slot)
          e.count = e.count + (type(info) == "table" and info.stackCount or 1)
        end
      end
    end
  end
  table.sort(out, function(a, b)
    if a.count ~= b.count then return a.count > b.count end
    return a.itemID < b.itemID
  end)
  return out
end

-- Item name and icon from the game (Game.ItemName requests unknown items). Until the game has loaded the item, the
-- ammo and quiver lists bring their own name (a fresh client cache would show "Item 3030"), else the item ID.
function PetCare.ItemName(id)
  return Game.ItemName(id) or (ns.Ammo and ns.Ammo.FallbackName(id)) or L.SWITCH_ITEM_ID:format(id)
end
function PetCare.ItemIcon(id) return Game.ItemIcon(id) end

-- "Zähes Wolfsfleisch (12), Mondbeeren (3)"
function PetCare.FoodText(list, max)
  local parts = {}
  for i, f in ipairs(list) do
    if max and i > max then break end
    parts[#parts + 1] = ("%s (%d)"):format(PetCare.ItemName(f.itemID), f.count)
  end
  return table.concat(parts, ", ")
end

function PetCare.DietText(foods)
  return #foods > 0 and table.concat(foods, ", ") or L.PETS_DIET_UNKNOWN
end

function PetCare.HappinessText(h)
  local key = PetCare.HAPPINESS_TEXT[h]
  return key and L[key] or ""
end

-- Stable --------------------------------------------------------------------------------------------------------

-- Pets in the stable from the game; only while the stable is open. List { slot, name, level, family, icon,
-- happiness, foods, abilities, current } or nil.
function PetCare.ReadStable()
  local get = C_StableInfo and C_StableInfo.GetStablePetInfo
  if not get then return nil end
  local pets = {}
  for slot = 1, stableSlots() do
    local p = try(get, slot)
    if type(p) == "table" and type(p.name) == "string" and p.name ~= "" then
      pets[#pets + 1] = { slot = slot, name = p.name, level = p.level, family = p.familyName, icon = p.icon,
        happiness = p.happinessLevel, abilities = copyList(p.petAbilities),
        foods = copyList(C_StableInfo.GetStablePetFoodTypes and try(C_StableInfo.GetStablePetFoodTypes, slot)),
        current = slot == CURRENT_SLOT or nil }
    end
  end
  return pets
end

-- Remembers the stable (PET_STABLE_SHOW, PET_STABLE_UPDATE) per character, with the date of the visit.
function PetCare.RememberStable()
  local pets = PetCare.ReadStable()
  local c = charDb()
  if not (pets and c) then return false end
  c.stable = { pets = pets, seen = date and date("%Y-%m-%d") or nil }
  return true
end

-- The remembered stable: pets (without the summoned one, it is shown live) and the date of the visit.
function PetCare.StabledPets()
  local c = charDb()
  local s = c and type(c.stable) == "table" and c.stable or nil
  if not s or type(s.pets) ~= "table" then return {}, nil end
  local activeKey = Game.PetKey()
  local out = {}
  for _, p in ipairs(s.pets) do
    -- Slot 1 is the current pet, not a stabled one, even while it is dismissed or dead.
    if type(p) == "table" and p.name and not p.current and Game.PetKeyOf(p.name, p.family) ~= activeKey then
      out[#out + 1] = p
    end
  end
  return out, s.seen
end

-- Abilities per pet (point 31) ------------------------------------------------------------------------------------

local function familyFits(rank, familyKey)
  if not rank then return true end
  -- Unknown family (e.g. a client language without family names): family-only ranks cannot be confirmed.
  if not familyKey then return type(rank.families) ~= "table" end
  if type(rank.families) == "table" then
    for _, f in ipairs(rank.families) do if f == familyKey then return true end end
    return false
  end
  if type(rank.notFamilies) == "table" then
    for _, f in ipairs(rank.notFamilies) do if f == familyKey then return false end end
  end
  return true
end

-- Which of the guide's pet abilities ("learn") a pet knows and which are due for its level but missing.
-- pet = { level, familyKey (English key as in Families.lua, or nil) }; known(id) -> true/nil;
-- rankInfo(id) -> rank from PetAbilities.lua ({ name, rank, petLevel, families, notFamilies }) or nil.
-- Per ability only the highest rank counts: knowing rank 3 covers ranks 1 and 2.
-- Returns { known = { spell IDs, highest known rank per ability }, missing = { spell IDs } }, sorted by name.
function PetCare.AbilityReport(guide, pet, known, rankInfo)
  local have, due = {}, {}
  for _, lv in ipairs(guide and guide.petAbilities or {}) do
    for _, item in ipairs(lv.items or {}) do
      if item["do"] == "learn" then
        for _, id in ipairs(item.spells or {}) do
          local r = rankInfo(id)
          local name = r and r.name or tostring(id)
          local rank = r and r.rank or 0
          -- What the pet knows always counts; the family only decides what is due.
          if known(id) and (not have[name] or have[name].rank < rank) then have[name] = { id = id, rank = rank } end
          if familyFits(r, pet.familyKey) then
            local need = r and r.petLevel or lv.level
            if type(pet.level) == "number" and need <= pet.level and (not due[name] or due[name].rank < rank) then
              due[name] = { id = id, rank = rank }
            end
          end
        end
      end
    end
  end
  local res = { known = {}, missing = {} }
  local names = {}
  for name in pairs(have) do names[#names + 1] = name end
  table.sort(names)
  for _, name in ipairs(names) do res.known[#res.known + 1] = have[name].id end
  names = {}
  for name, d in pairs(due) do
    if not have[name] or have[name].rank < d.rank then names[#names + 1] = name end
  end
  table.sort(names)
  for _, name in ipairs(names) do res.missing[#res.missing + 1] = due[name].id end
  return res
end

-- English family key (Families.lua) from the family name in the client language, or nil.
function PetCare.FamilyKey(localName)
  if type(localName) ~= "string" then return nil end
  local d = core.Data.Load()
  local loc = GetLocale and GetLocale() or "enUS"
  for key, f in pairs(d and d.Families or {}) do
    if type(f) == "table" and type(f.name) == "table" and (f.name[loc] == localName or f.name.enUS == localName) then
      return key
    end
  end
  return nil
end

-- Report for one pet. For the summoned pet the game's spellbook also counts (Game.PetAbilityKnown); for pets in
-- the stable what Mentor saw in Beast Training plus the abilities the stable lists.
function PetCare.PetReport(pet, summoned)
  local guide = core.activeGuide
  if not (guide and guide.petAbilities) then return nil end
  local learned = Game.PetLearnedByKey(Game.PetKeyOf(pet.name, pet.family)) or {}
  local fromStable = {}
  for _, id in ipairs(pet.abilities or {}) do fromStable[id] = true end
  local function known(id)
    if learned[id] or fromStable[id] then return true end
    if summoned then return Game.PetAbilityKnown(id) end
    return nil
  end
  return PetCare.AbilityReport(guide, { level = pet.level, familyKey = PetCare.FamilyKey(pet.family) }, known,
    core.Data.PetAbility)
end

-- Reminder --------------------------------------------------------------------------------------------------------

function PetCare.RemindEnabled()
  local d = db()
  return not (d and d.petRemind == false)
end

function PetCare.SetRemindEnabled(on)
  local d = db()
  if d then d.petRemind = on and true or false end
end

-- Feed Pet (spell 6991, tools/guides/gamedata.json); its name comes from the game.
PetCare.FEED_SPELL = 6991

-- Writes a reminder to chat when the summoned pet's happiness drops below "happy" (UNIT_HAPPINESS), once per
-- drop: with the food in the bags it eats, or with its diet if there is none.
local lastHappiness
function PetCare.CheckHappiness()
  local h = PetCare.Happiness()
  local prev = lastHappiness
  lastHappiness = h
  if not (h and prev) or h >= prev or h >= PetCare.HAPPY or not PetCare.RemindEnabled() then return false end
  local food = PetCare.FoodInBags()
  if #food > 0 then
    Util.Print(L.PETS_REMIND_FOOD, PetCare.HappinessText(h), Game.SpellName(PetCare.FEED_SPELL) or "",
      PetCare.FoodText(food, 3))
  else
    Util.Print(L.PETS_REMIND_NO_FOOD, PetCare.HappinessText(h), PetCare.DietText(PetCare.FoodTypes()))
  end
  return true
end

-- A new pet (UNIT_PET) starts without a previous level, so summoning never reminds.
function PetCare.ResetHappiness() lastHappiness = PetCare.Happiness() end
