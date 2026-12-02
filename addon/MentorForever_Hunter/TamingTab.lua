-- Mentor Forever – Hunter: the "Taming" tab in the guide window, with two views: "Learn abilities" (which beast
-- teaches which pet ability rank) and "Special beasts" (rare beasts etc.), each with location, 3D preview and
-- waypoint button. Registered through the module interface; the data comes from MapPins.lua.
local _, ns = ...
local core = MentorForever
local L, Game = core.L, core.Game
local MapPins = ns.MapPins

local Tab = {}
ns.TamingTab = Tab

local function db() return core.Modules.Storage("hunter") end

-- "Taming" tab only for hunters and only while it is not turned off (tamingTab, on by default).
function Tab.Enabled()
  if Game.Class() ~= "HUNTER" then return false end
  local d = db()
  return not (d and d.tamingTab == false)
end

function Tab.SetEnabled(on)
  local d = db()
  if d then d.tamingTab = on and true or false end
  if core.Window then core.Window.Refresh(true) end
end

local function placeText(e)
  local map, x, y = MapPins.BestSpot(e)
  if not map then return "" end
  return ("%s %.1f, %.1f"):format(core.Data.MapName(map), x * 100, y * 100)
end

local function tameEntry(e)
    local family, icon = MapPins.FamilyName(e.family)
  local tooHigh = MapPins.TooHigh(e)
  local head = { MapPins.LevelText(e), family }
  if tooHigh then head[1] = "|cffff4040" .. head[1] .. "|r" end
  local lines = { table.concat(head, " · "), placeText(e) }
  local tags = MapPins.TagsText(e)
  if tags ~= "" then lines[#lines + 1] = tags end
  if e.note then lines[#lines + 1] = MapPins.NoteText(e) end
  local abilities = MapPins.AbilitiesText(e)
  if abilities then lines[#lines + 1] = abilities end
  if not e.verified then lines[#lines + 1] = "|cffaaaaaa" .. L.TRAINER_UNVERIFIED .. "|r" end
  return { icon = icon or core.Media("icon", "zaehm-ort"), frame = tooHigh and "gesperrt" or "empfohlen",
    title = MapPins.CreatureName(e), detail = table.concat(lines, "\n"), preview = e, place = placeText(e),
    previewName = MapPins.CreatureName(e), previewIcon = icon,
    action = { L.BTN_WAYPOINT, function()
      local map, x, y = MapPins.BestSpot(e)
      if map then MapPins.SetWaypoint(map, x, y, e) end
    end } }
end

local function specialEntries(out)
  local list, why = MapPins.SpecialList()
  if not list then
    out[#out + 1] = { detail = why == "combat" and L.TAMING_ERR_COMBAT or L.TRAINER_ERR_DATA }
    return
  end
  local level = Game.Level()
  local now, later = {}, {}
  for _, e in ipairs(list) do
    if e.minLevel <= level then now[#now + 1] = e else later[#later + 1] = e end
  end
  -- Tameable now: the player's level first; later: the nearest levels first
  table.sort(now, function(a, b)
    if a.minLevel ~= b.minLevel then return a.minLevel > b.minLevel end
    return a.npc < b.npc
  end)
  table.sort(later, function(a, b)
    if a.minLevel ~= b.minLevel then return a.minLevel < b.minLevel end
    return a.npc < b.npc
  end)
  if #now > 0 then
    out[#out + 1] = { header = L.TAMING_NOW }
    for _, e in ipairs(now) do out[#out + 1] = tameEntry(e) end
  end
  if #later > 0 then
    out[#out + 1] = { header = L.TAMING_LATER }
    for _, e in ipairs(later) do out[#out + 1] = tameEntry(e) end
  end
  if #list == 0 then out[#out + 1] = { detail = L.TAMING_EMPTY } end
end

-- One rank of a pet ability with the best beast that teaches it when tamed.
local function rankEntry(p, level)
    local known = Game.PetAbilityKnown(p.spell) == true
  local tamer = MapPins.BestTamer(p.spell)
  local lines = { L.PET_RANK_FROM_LEVEL:format(p.level or 1) }
  local src = core.Window.PetSource(p.spell)
  if src ~= "" then lines[#lines + 1] = src end
  local e = { icon = Game.SpellIcon(p.spell) or core.Media("icon", "begleiter"), spell = p.spell,
    title = Game.SpellLabel(p.spell),
    frame = known and "gelernt" or ((p.level or 1) <= level and "empfohlen" or "gesperrt") }
  if tamer then
    local place = placeText(tamer)
    lines[#lines + 1] = L.PET_BEST_TAMER:format(MapPins.CreatureName(tamer), place)
    if MapPins.TooHigh(tamer) then
      lines[#lines + 1] = "|cffff4040" .. L.MAP_PIN_TOO_HIGH:format(tamer.minLevel) .. "|r"
    end
    if not tamer.verified then lines[#lines + 1] = "|cffaaaaaa" .. L.TRAINER_UNVERIFIED .. "|r" end
    e.preview, e.place = tamer, place
    e.previewName, e.previewIcon = MapPins.CreatureName(tamer), select(2, MapPins.FamilyName(tamer.family))
    e.action = { L.BTN_WAYPOINT, function()
      local map, x, y = MapPins.BestSpot(tamer)
      if map then MapPins.SetWaypoint(map, x, y, tamer) end
    end }
  end
  e.detail = table.concat(lines, "\n")
  return e
end

-- Per ability the best rank up to the player's level and the next rank. Only ranks available through taming.
local function learnEntries(out)
  local ok, why = MapPins.Load()
  local d = ok and core.Data.Load()
  if not d or type(d.PetAbilities) ~= "table" then
    out[#out + 1] = { detail = why == "combat" and L.TAMING_ERR_COMBAT or L.TRAINER_ERR_DATA }
    return
  end
  local level = Game.Level()
  local byName = {}
  for _, p in ipairs(d.PetAbilities) do
    if type(p) == "table" and p.source == "tame" and type(p.spell) == "number" and type(p.name) == "string" then
      byName[p.name] = byName[p.name] or {}
      table.insert(byName[p.name], p)
    end
  end
  local now, nextRanks = {}, {}
  for _, ranks in pairs(byName) do
    table.sort(ranks, function(a, b) return (a.rank or 0) < (b.rank or 0) end)
    local best, nxt
    for _, p in ipairs(ranks) do
      if (p.level or 1) <= level then best = p elseif not nxt then nxt = p end
    end
    if best then now[#now + 1] = best end
    if nxt then nextRanks[#nextRanks + 1] = nxt end
  end
  local function byLevelDesc(a, b)
    if a.level ~= b.level then return (a.level or 0) > (b.level or 0) end
    return a.name < b.name
  end
  local function byLevelAsc(a, b)
    if a.level ~= b.level then return (a.level or 0) < (b.level or 0) end
    return a.name < b.name
  end
  table.sort(now, byLevelDesc)
  table.sort(nextRanks, byLevelAsc)
  if #now > 0 then
    out[#out + 1] = { header = L.PET_LEARN_NOW }
    for _, p in ipairs(now) do out[#out + 1] = rankEntry(p, level) end
  end
  if #nextRanks > 0 then
    out[#out + 1] = { header = L.PET_LEARN_NEXT }
    for _, p in ipairs(nextRanks) do out[#out + 1] = rankEntry(p, level) end
  end
end

-- View in the "Taming" tab: "learn" (default) or "special", saved as tameView in the module's storage area.
function Tab.View()
  local d = db()
  local v = d and d.tameView
  return v == "special" and "special" or "learn"
end

function Tab.SetView(v)
  local d = db()
  if d then d.tameView = v end
  if core.Window then core.Window.Refresh(true) end
end

function Tab.Build(out)
  local view = Tab.View()
  local other = view == "learn" and "special" or "learn"
  local name = { learn = L.TAMING_VIEW_LEARN, special = L.TAMING_VIEW_SPECIAL }
  out[#out + 1] = { icon = core.Media("icon", view == "learn" and "begleiter" or "zaehm-ort"), title = name[view],
    detail = view == "learn" and L.TAMING_LEARN_INTRO or L.TAMING_INTRO,
    action = { name[other], function() Tab.SetView(other) end }, actionWidth = 130 }
  if view == "learn" then learnEntries(out) else specialEntries(out) end
end
