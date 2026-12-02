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
Guides.SHIPPED = {
  WARRIOR = true, PALADIN = true, HUNTER = true, ROGUE = true, PRIEST = true, MAGE = true, WARLOCK = true,
  SHAMAN = true, DRUID = true,
}

-- Guide texts may point to a macro by its key ("macro M02", "replaces M06"). Players see the macro's name in
-- quotation marks of their language instead. Only for built-in guides: imported guides are saved data of the
-- player and stay as they are (rule S3).
local QUOTES = { de = "„%s“", en = "“%s”", fr = "« %s »", es = "«%s»", pt = "“%s”", ru = "«%s»" }
function Guides.ResolveMacroRefs(g)
  if type(g) ~= "table" or type(g.macros) ~= "table" then return end
  local names = {}
  for _, m in ipairs(g.macros) do
    if type(m) == "table" and type(m.key) == "string" and m.name then names[m.key] = m.name end
  end
  if not next(names) then return end
  local function fix(text, code)
    -- "M02 (Melee)" with the macro's own name in brackets: name it once (play test 1.10.1 showed "Melee" (Melee)).
    text = text:gsub("%f[%w](M%d%d) %(([^()]*)%)", function(key, inner)
      local name = names[key] and ns.Util.Text(names[key], code)
      if name and name ~= "" and inner == name then return key end
      return nil
    end)
    return (text:gsub("%f[%w]M%d%d%f[%W]", function(key)
      local name = names[key] and ns.Util.Text(names[key], code)
      if not name or name == "" then return nil end
      return QUOTES[code]:format(name)
    end))
  end
  local function walk(t, depth)
    for k, v in pairs(t) do
      if type(v) == "table" and depth < 10 then walk(v, depth + 1)
      elseif type(v) == "string" and QUOTES[k] then t[k] = fix(v, k) end
    end
  end
  walk(g, 1)
end

-- Called from a class module. The guide is checked; a faulty guide is rejected.
function ns.RegisterGuide(g)
  local rep = ns.Format.Validate(g)
  if #rep.errors > 0 then
    Guides.rejected = Guides.rejected or {}
    Guides.rejected[#Guides.rejected + 1] = { id = type(g) == "table" and g.id or "?", report = rep }
    return false
  end
  Guides.ResolveMacroRefs(g)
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

-- Older editions of built-in guides, from the LoadOnDemand module MentorForever_Archive:
-- archived[id][edition] = guide. The module only exists once a built-in guide has an edition 2.
Guides.archived = {}
Guides.ARCHIVE_MODULE = "MentorForever_Archive"

-- Called from MentorForever_Archive. Same check as RegisterGuide; an archived guide never becomes the
-- current one by itself, a character only gets it by choosing that edition.
function ns.RegisterArchivedGuide(g)
  local rep = ns.Format.Validate(g)
  if #rep.errors > 0 then return false end
  Guides.ResolveMacroRefs(g)
  Guides.archived[g.id] = Guides.archived[g.id] or {}
  Guides.archived[g.id][g.edition or 1] = g
  return true
end

-- Loads the archive module once, out of combat. Missing is normal (no archived editions yet).
function Guides.LoadArchive()
  if Guides.archiveTried then return end
  if not (C_AddOns and C_AddOns.LoadAddOn) then return end
  if C_AddOns.IsAddOnLoaded(Guides.ARCHIVE_MODULE) then Guides.archiveTried = true; return end
  if InCombatLockdown and InCombatLockdown() then return end
  Guides.archiveTried = true
  C_AddOns.LoadAddOn(Guides.ARCHIVE_MODULE)
end

-- Edition of a guide (a missing field means 1). Works on race views too (they copy all fields).
function Guides.Edition(g)
  local src = g and (g.source or g)
  return src and tonumber(src.edition) or 1
end

-- When a guide counts as old (days since "updated"). Decided by the maintainer on 2026-12-02.
Guides.STALE_DAYS = 120

-- "1.60.1.71139" -> { 1, 60, 1, 71139 }; nil if it is not such a string.
function Guides.ParseGame(s)
  if type(s) ~= "string" then return nil end
  local parts = {}
  for n in s:gmatch("%d+") do parts[#parts + 1] = tonumber(n) end
  if #parts < 3 or not s:match("^[%d%.]+$") then return nil end
  return parts
end

-- Compares the patch (first three parts) of two game versions: -1, 0 or 1, nil if one cannot be read.
-- The build number is left out on purpose: hotfix builds come often and rarely change a guide.
function Guides.ComparePatch(a, b)
  local pa, pb = Guides.ParseGame(a), Guides.ParseGame(b)
  if not pa or not pb then return nil end
  for i = 1, 3 do
    if pa[i] ~= pb[i] then return pa[i] < pb[i] and -1 or 1 end
  end
  return 0
end

-- Game version of the running client as "1.60.1.71139" (rule W2: never hard-coded).
function Guides.ClientGame()
  if not GetBuildInfo then return nil end
  local version, build = GetBuildInfo()
  if not version then return nil end
  return build and (version .. "." .. build) or version
end

local function dayNumber(iso)
  if type(iso) ~= "string" then return nil end
  local y, m, d = iso:match("^(%d%d%d%d)%-(%d%d)%-(%d%d)$")
  if not y then return nil end
  y, m, d = tonumber(y), tonumber(m), tonumber(d)
  -- Days since a fixed day (proleptic Gregorian calendar); pure arithmetic, works without os.time.
  if m <= 2 then y, m = y - 1, m + 12 end
  return 365 * y + math.floor(y / 4) - math.floor(y / 100) + math.floor(y / 400)
    + math.floor((153 * (m - 3) + 2) / 5) + d
end

-- Days from one date ("YYYY-MM-DD") to another; nil if one cannot be read.
function Guides.DaysBetween(from, to)
  local a, b = dayNumber(from), dayNumber(to)
  return a and b and (b - a) or nil
end

-- Version stamp of a guide for display: date, game version (patch only), build, edition.
function Guides.Stamp(g)
  local src = g and (g.source or g) or {}
  local parts = Guides.ParseGame(src.game)
  return {
    date = type(src.updated) == "string" and src.updated or nil,
    game = parts and (parts[1] .. "." .. parts[2] .. "." .. parts[3]) or nil,
    build = parts and parts[4] or nil,
    edition = Guides.Edition(src),
  }
end

-- Date "YYYY-MM-DD" in the order of the player's language (text DATE_FORMAT with {d}, {m}, {y}).
function Guides.FormatDate(iso)
  local y, m, d
  if type(iso) == "string" then y, m, d = iso:match("^(%d%d%d%d)%-(%d%d)%-(%d%d)$") end
  if not y then return tostring(iso or "?") end
  return (ns.L.DATE_FORMAT:gsub("{d}", d):gsub("{m}", m):gsub("{y}", y))
end

-- One line for the window header, the guide list and the import preview, e.g.
-- "As of 2026-12-01 · WoW Forever 1.60.1 · Edition 2" (edition only from 2 on). nil without date and game.
function Guides.StampText(g)
  local st = Guides.Stamp(g)
  local L = ns.L
  local text
  if st.date and st.game then text = L.GUIDE_STAMP:format(Guides.FormatDate(st.date), st.game)
  elseif st.date then text = L.GUIDE_STAMP_DATE:format(Guides.FormatDate(st.date))
  elseif st.game then text = L.GUIDE_STAMP_GAME:format(st.game) end
  if st.edition > 1 then text = (text and (text .. " · ") or "") .. L.GUIDE_EDITION:format(st.edition) end
  return text
end

-- Is the guide possibly out of date? Returns nil (fine) or { reason = "client" } (the client is on a newer
-- patch than the guide), { reason = "age", days = n } (older than maxDays) or { reason = "unknown" }
-- (neither date nor game version). clientGame and today come from the caller, so tests need no game.
function Guides.Staleness(g, clientGame, today, maxDays)
  local src = g and (g.source or g)
  if not src then return nil end
  if not src.updated and not src.game then return { reason = "unknown" } end
  if src.game and clientGame and Guides.ComparePatch(clientGame, src.game) == 1 then
    return { reason = "client" }
  end
  local days = src.updated and today and Guides.DaysBetween(src.updated, today)
  if days and days > (maxDays or Guides.STALE_DAYS) then return { reason = "age", days = days } end
  return nil
end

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

local function current(id)
  local imported = db() and db().guides and db().guides[id]
  local builtin = Guides.Builtin(id)
  if imported and Guides.ImportNewer(imported, builtin) then return imported end
  return builtin or imported
end

local function importedArchive(id)
  local a = db() and db().guideArchive
  return a and a[id]
end

-- A guide by ID. Without edition: the current one. With edition: exactly that edition (the current one, an
-- older imported one kept by Guides.Store, or an older built-in one from the archive module), else nil.
function Guides.Get(id, edition)
  if not id then return nil end
  local g = current(id)
  if not edition or (g and Guides.Edition(g) == edition) then return g end
  -- The copy that current() did not pick (imported vs. built-in with the same ID) may be exactly that edition.
  local imp = db() and db().guides and db().guides[id]
  if imp and Guides.Edition(imp) == edition then return imp end
  local builtin = Guides.Builtin(id)
  if builtin and Guides.Edition(builtin) == edition then return builtin end
  local old = importedArchive(id)
  if old and old[edition] then return old[edition] end
  Guides.LoadArchive()
  return Guides.archived[id] and Guides.archived[id][edition] or nil
end

-- All editions of a guide, newest first: { { edition = n, guide = g, current = true|nil }, ... }
function Guides.Editions(id)
  local seen, out = {}, {}
  local function add(g, isCurrent)
    local e = Guides.Edition(g)
    if g and not seen[e] then
      seen[e] = true
      out[#out + 1] = { edition = e, guide = g, current = isCurrent or nil }
    end
  end
  add(current(id), true)
  for _, g in pairs(importedArchive(id) or {}) do add(g) end
  Guides.LoadArchive()
  for _, g in pairs(Guides.archived[id] or {}) do add(g) end
  table.sort(out, function(a, b) return a.edition > b.edition end)
  return out
end

-- The character's active guide: the chosen one in the chosen edition, otherwise the first that fits.
-- The first time a guide is seen, its edition is pinned, so a later edition never replaces it on its own
-- (maintainer's rule: the guide a player set up stays active until they switch).
-- peek = true: only look (e.g. the import window), leave the "pinned edition missing" notice alone.
function Guides.Active(class, peek)
  local char = MentorForeverCharDB
  if not peek then Guides.pinMissing = nil end
  if char and char.guide then
    local g = Guides.Get(char.guide, char.edition)
    if not g and char.edition then
      -- The pinned edition is gone (e.g. archive module not installed): use the current one and say so.
      g = Guides.Get(char.guide)
      if not peek then Guides.pinMissing = g and char.edition or nil end
    end
    if g and g.class == class then
      if not char.edition then char.edition = Guides.Edition(g) end
      return g
    end
  end
  -- Nothing chosen yet: the first guide that fits, always in its current edition (a newer imported copy of a
  -- built-in guide counts for the whole account).
  local first = Guides.ForClass(class)[1]
  return first and current(first.id) or first
end

-- A newer edition than the one the character uses, or nil.
function Guides.NewerEdition(g)
  if not g then return nil end
  local src = g.source or g
  local cur = current(src.id)
  if cur and Guides.Edition(cur) > Guides.Edition(src) then return cur end
  return nil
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
  scan(g.macros); scan(g.tips); scan(g.notes); scan(g.keyItems)
  for _, lv in ipairs(g.trainer or {}) do scan(lv.items) end
  for _, lv in ipairs(g.petAbilities or {}) do scan(lv.items) end
  if not any then return g end
  local v = {}
  for k, val in pairs(g) do v[k] = val end
  v.macros, v.tips, v.notes = filtered(g.macros, race), filtered(g.tips, race), filtered(g.notes, race)
  if g.keyItems then v.keyItems = filtered(g.keyItems, race) end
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

-- Chooses a guide for the character. Without edition: the current edition (pinned from then on).
function Guides.SetActive(id, edition)
  local char = MentorForeverCharDB
  if not char then return end
  char.guide = id
  local g = Guides.Get(id, edition)
  char.edition = edition or (g and Guides.Edition(g)) or nil
end

-- Saves an imported guide. The same ID and edition replaces it. A different edition never replaces
-- anything: the older one goes to MentorForeverDB.guideArchive[id][edition] and stays selectable (rule S3).
-- An imported guide with the ID of a built-in one overrides it for the whole account, but only while it is
-- newer (Guides.ImportNewer). Returns true, replaced (same edition was there), archived (edition moved away).
function Guides.Store(g)
  local d = db()
  if not d then return false end
  d.guides = d.guides or {}
  local old = d.guides[g.id]
  if old and Guides.Edition(old) ~= Guides.Edition(g) then
    d.guideArchive = d.guideArchive or {}
    d.guideArchive[g.id] = d.guideArchive[g.id] or {}
    if Guides.Edition(g) < Guides.Edition(old) then
      -- An older edition imported later is kept in the archive; the current one stays current.
      d.guideArchive[g.id][Guides.Edition(g)] = g
      return true, false, Guides.Edition(g)
    end
    d.guideArchive[g.id][Guides.Edition(old)] = old
    d.guides[g.id] = g
    return true, false, Guides.Edition(old)
  end
  d.guides[g.id] = g
  return true, old ~= nil
end

-- Deletes an imported guide (only after asking, UI/Settings.lua). With edition: only that archived edition.
-- Deleting the current edition promotes the newest archived imported one, so older editions stay usable.
local function unpin(id, edition)
  -- The character used exactly the deleted edition: pin again on the next Guides.Active.
  local char = MentorForeverCharDB
  if char and char.guide == id and char.edition == edition then char.edition = nil end
end

function Guides.Remove(id, edition)
  local d = db()
  if not d then return false end
  local arch = d.guideArchive and d.guideArchive[id]
  if edition and arch and arch[edition] and not (d.guides and d.guides[id]
      and Guides.Edition(d.guides[id]) == edition) then
    arch[edition] = nil
    if next(arch) == nil then d.guideArchive[id] = nil end
    unpin(id, edition)
    return true
  end
  if not (d.guides and d.guides[id]) then return false end
  unpin(id, Guides.Edition(d.guides[id]))
  d.guides[id] = nil
  if arch then
    local best
    for e in pairs(arch) do if not best or e > best then best = e end end
    if best then
      d.guides[id] = arch[best]
      arch[best] = nil
      if next(arch) == nil then d.guideArchive[id] = nil end
    end
  end
  return true
end

-- Hints for the top of the "Now" tab: guide possibly out of date, newer edition available, pinned edition
-- missing. Returns a list of texts (empty if all is well).
function Guides.Notices(g)
  local out, L = {}, ns.L
  if not g then return out end
  local src = g.source or g
  local today = date and date("%Y-%m-%d") or nil
  local client = Guides.ClientGame()
  local st = Guides.Staleness(src, client, today)
  if st and st.reason == "client" then
    out[#out + 1] = L.GUIDE_STALE_CLIENT:format(Guides.Stamp(src).game, Guides.Stamp({ game = client }).game or "?")
  elseif st and st.reason == "age" then
    out[#out + 1] = L.GUIDE_STALE_AGE:format(st.days, Guides.FormatDate(src.updated))
  elseif st then
    out[#out + 1] = L.GUIDE_STALE_UNKNOWN
  end
  local newer = Guides.NewerEdition(src)
  if newer then
    out[#out + 1] = L.GUIDE_NEW_EDITION:format(Guides.Edition(newer), Guides.FormatDate(newer.updated),
      Guides.Edition(src))
  end
  if Guides.pinMissing then
    out[#out + 1] = L.GUIDE_PIN_MISSING:format(Guides.pinMissing, Guides.Edition(src))
  end
  return out
end
