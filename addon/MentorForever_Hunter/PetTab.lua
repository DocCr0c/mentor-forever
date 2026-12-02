-- Mentor Forever – Hunter: the "Pets" tab in the guide window. The summoned pet with happiness, diet and the food
-- in the bags it eats, every pet (also those in the stable) with the guide abilities it knows and lacks, ammunition
-- and quiver, and the stable masters. Registered through the module interface (Module.lua).
local _, ns = ...
local core = MentorForever
local L, Game = core.L, core.Game
local PetCare, Ammo, Stables, MapPins = ns.PetCare, ns.Ammo, ns.Stables, ns.MapPins

local Tab = {}
ns.PetTab = Tab

-- Only for hunters.
function Tab.Enabled() return Game.Class() == "HUNTER" end

local GREY, RED = "|cffaaaaaa", "|cffff4040"
local function grey(s) return GREY .. s .. "|r" end

-- Border by happiness, in the colours of the icon set: gold happy, orange content, red unhappy.
local HAPPY_FRAME = { "ueberspringen", "nachholen", "gelernt" }

local function spellList(ids)
  local parts = {}
  for _, id in ipairs(ids) do parts[#parts + 1] = Game.SpellLabel(id) end
  return table.concat(parts, ", ")
end

-- Lines "Knows: …" and "Missing: …" for one pet; nothing without a guide with pet abilities.
local function abilityLines(lines, pet, summoned)
  local report = PetCare.PetReport(pet, summoned)
  if not report then return end
  if #report.known > 0 then lines[#lines + 1] = L.PETS_KNOWS:format(spellList(report.known)) end
  if #report.missing > 0 then
    lines[#lines + 1] = "|cffffd200" .. L.PETS_MISSING:format(spellList(report.missing)) .. "|r"
  elseif #report.known > 0 then
    lines[#lines + 1] = L.PETS_ALL_KNOWN
  end
  return report
end

local function familyIcon(localName)
  local key = PetCare.FamilyKey(localName)
  if not key then return nil end
  MapPins.Load() -- the family list comes with the map index; the "Pets" tab may be opened first
  local _, icon = MapPins.FamilyName(key)
  return icon
end

local function petTitle(name, level, family)
  local parts = { name }
  if type(level) == "number" and level > 0 then parts[#parts + 1] = L.PETS_LEVEL:format(level) end
  -- An unnamed pet carries its family as name ("Raubvogel · Stufe 12 · Raubvogel"): name the family once.
  if family and family ~= "" and family ~= name then parts[#parts + 1] = family end
  return table.concat(parts, " · ")
end

local function summonedEntries(out)
  out[#out + 1] = { header = L.PETS_SUMMONED }
  if not PetCare.HasPet() then
    out[#out + 1] = { icon = core.Media("icon", "begleiter"), detail = L.PETS_NO_PET }
    return
  end
  local name = UnitName and UnitName("pet") or ""
  local family = UnitCreatureFamily and UnitCreatureFamily("pet") or nil
  local pet = { name = name, family = family, level = Game.PetLevel() }
  local h, dmg = PetCare.Happiness()
  local foods = PetCare.FoodTypes()
  local lines = {}
  if h then
    local happy = PetCare.HappinessText(h)
    if type(dmg) == "number" then happy = happy .. " · " .. L.PETS_DAMAGE:format(dmg) end
    lines[#lines + 1] = h < PetCare.HAPPY and (RED .. happy .. "|r") or happy
  end
  lines[#lines + 1] = L.PETS_DIET:format(PetCare.DietText(foods))
  abilityLines(lines, pet, true)
  out[#out + 1] = { icon = familyIcon(family) or core.Media("icon", "begleiter"), frame = h and HAPPY_FRAME[h],
    title = petTitle(name, pet.level, family), detail = table.concat(lines, "\n") }
  -- Food in the bags
  local food = PetCare.FoodInBags()
  if #food > 0 then
    out[#out + 1] = { icon = PetCare.ItemIcon(food[1].itemID) or core.Media("icon", "begleiter"),
      title = L.PETS_FOOD_IN_BAGS, detail = PetCare.FoodText(food) .. "\n"
        .. grey(L.PETS_FEED_HINT:format(Game.SpellName(PetCare.FEED_SPELL) or "")) }
  else
    out[#out + 1] = { icon = core.Media("icon", "begleiter"), frame = "nachholen", title = L.PETS_FOOD_IN_BAGS,
      detail = L.PETS_NO_FOOD:format(PetCare.DietText(foods)) }
  end
end

local function stableEntries(out)
  out[#out + 1] = { header = L.PETS_STABLED }
  local pets, seen = PetCare.StabledPets()
  if #pets == 0 then
    out[#out + 1] = { icon = core.Media("icon", "begleiter"),
      detail = seen and L.PETS_STABLE_EMPTY or L.PETS_STABLE_UNKNOWN,
      action = { L.STABLE_FIND, Stables.Find }, actionWidth = 130 }
    return
  end
  for _, p in ipairs(pets) do
    local lines = {}
    if p.happiness and PetCare.HAPPINESS_TEXT[p.happiness] then
      lines[#lines + 1] = PetCare.HappinessText(p.happiness)
    end
    if type(p.foods) == "table" and #p.foods > 0 then
      lines[#lines + 1] = L.PETS_DIET:format(PetCare.DietText(p.foods))
    end
    abilityLines(lines, p, false)
    if seen then lines[#lines + 1] = grey(L.PETS_STABLE_SEEN:format(core.Guides.FormatDate(seen))) end
    out[#out + 1] = { icon = p.icon or familyIcon(p.family) or core.Media("icon", "begleiter"),
      title = petTitle(p.name, p.level, p.family), detail = table.concat(lines, "\n") }
  end
end

-- Ammo: supply, merchant ammo for the level, quiver or pouch.
local function ammoEntries(out)
  out[#out + 1] = { header = L.AMMO_HEADER }
  local s = Ammo.State()
  if not s then
    out[#out + 1] = { icon = core.Media("icon", "ausruestung"), detail = L.AMMO_NO_WEAPON }
    return
  end
  local level = Game.Level()
  local list = Ammo.LIST[s.kind]
  local best, nextOne = Ammo.Tier(list, level)
  local lines = {}
  if s.item then
    local supply = type(s.stack) == "number" and L.AMMO_SUPPLY_STACK:format(s.count, s.stack)
      or L.AMMO_SUPPLY:format(s.count)
    lines[#lines + 1] = Ammo.IsLow(s) and (RED .. supply .. "|r") or supply
  else
    lines[#lines + 1] = RED .. L.AMMO_NONE_EQUIPPED .. "|r"
  end
  local mine = s.item and Ammo.LevelOf(list, s.item)
  if best and best.item ~= s.item and (not mine or mine < best.level) then
    lines[#lines + 1] = "|cff8fd14a" .. L.AMMO_BETTER_NOW:format(PetCare.ItemName(best.item), best.level) .. "|r"
  end
  if nextOne then lines[#lines + 1] = grey(L.AMMO_NEXT:format(nextOne.level, PetCare.ItemName(nextOne.item))) end
  local low = Ammo.IsLow(s)
  out[#out + 1] = { icon = (s.item and PetCare.ItemIcon(s.item)) or core.Media("icon", "ausruestung"),
    frame = low and "nachholen" or nil, title = s.item and PetCare.ItemName(s.item) or L.AMMO_TITLE,
    detail = table.concat(lines, "\n") }
  -- Quiver (arrows) or ammo pouch (bullets)
  local bagKind = s.kind == "arrow" and "quiver" or "pouch"
  local bag = Ammo.Bag()
  -- Arrows only go into a quiver and bullets only into an ammo pouch; the wrong kind counts as no bag.
  if bag and bag.kind ~= bagKind then bag = nil end
  local bags = Ammo.BAGS[bagKind]
  local now, later = Ammo.BetterBag(bags, bag and bag.slots or 0, level)
  local blines = {}
  if bag then
    blines[#blines + 1] = L.AMMO_BAG_SLOTS:format(bag.slots)
  else
    blines[#blines + 1] = L.AMMO_NO_BAG
  end
  local function bagLine(key, e)
    local line = L[key]:format(PetCare.ItemName(e.item), e.slots, e.level)
    if e.check then line = line .. " " .. grey("(" .. L.AMMO_BAG_CHECK .. ")") end
    return line
  end
  if now then blines[#blines + 1] = "|cff8fd14a" .. bagLine("AMMO_BAG_BETTER_NOW", now) .. "|r" end
  if later then blines[#blines + 1] = grey(bagLine("AMMO_BAG_LATER", later)) end
  out[#out + 1] = { icon = (bag and PetCare.ItemIcon(bag.item)) or core.Media("icon", "ausruestung"),
    title = bag and PetCare.ItemName(bag.item) or L.AMMO_BAG_TITLE, detail = table.concat(blines, "\n") }
end

local function stableMasterEntries(out)
  out[#out + 1] = { header = L.STABLE_HEADER }
  local n = #Stables.List()
  out[#out + 1] = { icon = core.Media("icon", "pin-lehrer"),
    detail = (n == 1 and L.STABLE_KNOWN_ONE) or (n > 1 and L.STABLE_KNOWN:format(n)) or L.STABLE_NONE_KNOWN,
    action = { L.STABLE_FIND, Stables.Find }, actionWidth = 130 }
end

function Tab.Build(out)
  out[#out + 1] = { icon = core.Media("icon", "begleiter"), title = L.WINDOW_TAB_PETS, detail = L.PETS_INTRO }
  summonedEntries(out)
  stableEntries(out)
  ammoEntries(out)
  stableMasterEntries(out)
end
