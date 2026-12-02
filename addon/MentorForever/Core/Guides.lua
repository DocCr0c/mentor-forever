-- Mentor: guide management. Built-in guides come from class modules (LoadOnDemand),
-- imported ones live in MentorForeverDB.guides (shared by all characters of the account).
local _, ns = ...
local Guides = { builtin = {} }
ns.Guides = Guides

-- Class modules: folder name per class. If a module is missing (LoadAddOn reports MISSING), the class
-- only has imported guides.
Guides.MODULES = {
  WARRIOR = "MentorForever_Warrior",
  PALADIN = "MentorForever_Paladin",
  HUNTER = "MentorForever_Hunter",
  ROGUE = "MentorForever_Rogue",
  PRIEST = "MentorForever_Priest",
  SHAMAN = "MentorForever_Shaman",
  MAGE = "MentorForever_Mage",
  WARLOCK = "MentorForever_Warlock",
  DRUID = "MentorForever_Druid",
}

-- Classes whose module is part of the download. If one of these is missing, the window says so
-- (WINDOW_MODULE_MISSING); for the other classes there is simply no built-in guide yet.
Guides.SHIPPED = { WARRIOR = true, PALADIN = true, HUNTER = true, ROGUE = true, PRIEST = true }

-- Called from a class module. The guide is checked; a faulty guide is rejected.
function ns.RegisterGuide(g)
  local rep = ns.Format.Validate(g)
  if #rep.errors > 0 then
    Guides.rejected = Guides.rejected or {}
    Guides.rejected[#Guides.rejected + 1] = { id = type(g) == "table" and g.id or "?", report = rep }
    return false
  end
  for i, old in ipairs(Guides.builtin) do
    if old.id == g.id then Guides.builtin[i] = g; return true end
  end
  g.builtin = nil
  Guides.builtin[#Guides.builtin + 1] = g
  Guides.builtinIds = Guides.builtinIds or {}
  Guides.builtinIds[g.id] = true
  return true
end

local function db() return MentorForeverDB end

-- Loads the class module for the player's class if it is installed and enabled.
-- Returns true (loaded) or false (missing or disabled), plus a reason.
function Guides.LoadClassModule(class)
  local name = Guides.MODULES[class]
  if not name then return false, "none" end
  if not (C_AddOns and C_AddOns.LoadAddOn) then return false, "api" end
  if C_AddOns.IsAddOnLoaded(name) then return true end
  if InCombatLockdown and InCombatLockdown() then return false, "combat" end
  local ok, reason = C_AddOns.LoadAddOn(name)
  if ok then return true end
  return false, reason or "failed"
end

-- All guides for a class: built-in first, then imported.
function Guides.ForClass(class)
  local out = {}
  for _, g in ipairs(Guides.builtin) do if g.class == class then out[#out + 1] = g end end
  local list = db() and db().guides or {}
  for _, g in pairs(list) do if g.class == class then out[#out + 1] = g end end
  table.sort(out, function(a, b)
    local ab, bb = Guides.IsBuiltin(a), Guides.IsBuiltin(b)
    if ab ~= bb then return ab end
    return ns.Util.Text(a.title) < ns.Util.Text(b.title)
  end)
  return out
end

function Guides.IsBuiltin(g)
  return Guides.builtinIds and Guides.builtinIds[g.id]
    and not (db() and db().guides and db().guides[g.id] == g) or false
end

function Guides.Builtin(id)
  for _, g in ipairs(Guides.builtin) do if g.id == id then return g end end
  return nil
end

-- Is the imported guide newer than the built-in one with the same ID? Compares the updated field
-- (YYYY-MM-DD); a guide without a date counts as old. On the same date the built-in one wins, so an old
-- imported copy does not hide the new built-in texts after an addon update.
function Guides.ImportNewer(imported, builtin)
  if not builtin then return true end
  local a = type(imported.updated) == "string" and imported.updated or ""
  local b = type(builtin.updated) == "string" and builtin.updated or ""
  return a > b
end

function Guides.Get(id)
  if not id then return nil end
  local imported = db() and db().guides and db().guides[id]
  local builtin = Guides.Builtin(id)
  if imported and Guides.ImportNewer(imported, builtin) then return imported end
  return builtin or imported
end

-- The character's active guide: the chosen one, otherwise the first that fits.
function Guides.Active(class)
  local char = MentorForeverCharDB
  local g = char and Guides.Get(char.guide)
  if g and g.class == class then return g end
  return Guides.ForClass(class)[1]
end

local function fits(e, race)
  if type(e) ~= "table" or type(e.races) ~= "table" or not race then return true end
  for _, r in ipairs(e.races) do if r == race then return true end end
  return false
end

local function filtered(list, race)
  if not list then return nil end
  local out = {}
  for _, e in ipairs(list) do if fits(e, race) then out[#out + 1] = e end end
  return out
end

-- View of a guide for one race: entries with "races" that lack this race are dropped.
-- Without a race or without such entries, the guide itself is returned. The copy is shallow;
-- the saved guide stays unchanged (export as text shows all races).
function Guides.ForRace(g, race)
  if not g or not race then return g end
  local any = false
  local function scan(list)
    for _, e in ipairs(list or {}) do if type(e) == "table" and e.races then any = true end end
  end
  scan(g.macros); scan(g.tips); scan(g.notes)
  for _, lv in ipairs(g.trainer or {}) do scan(lv.items) end
  for _, lv in ipairs(g.petAbilities or {}) do scan(lv.items) end
  if not any then return g end
  local v = {}
  for k, val in pairs(g) do v[k] = val end
  v.macros, v.tips, v.notes = filtered(g.macros, race), filtered(g.tips, race), filtered(g.notes, race)
  for _, name in ipairs({ "trainer", "petAbilities" }) do
    if g[name] then
      v[name] = {}
      for _, lv in ipairs(g[name]) do
        local items = filtered(lv.items, race)
        if #items > 0 then v[name][#v[name] + 1] = { level = lv.level, items = items } end
      end
    end
  end
  v.source = g
  return v
end

function Guides.SetActive(id)
  if MentorForeverCharDB then MentorForeverCharDB.guide = id end
end

-- Saves an imported guide. The same id replaces the old version.
-- An imported guide with the id of a built-in one overrides it for the whole account, but only while it is
-- newer (Guides.ImportNewer).
function Guides.Store(g)
  local d = db()
  if not d then return false end
  d.guides = d.guides or {}
  local replaced = d.guides[g.id] ~= nil
  d.guides[g.id] = g
  return true, replaced
end

function Guides.Remove(id)
  local d = db()
  if d and d.guides and d.guides[id] then d.guides[id] = nil; return true end
  return false
end
