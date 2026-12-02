-- Mentor: guide format version 1, reading and checking import texts.
-- An import text is the header line !MENTOR1! followed by JSON. It is only ever read as data.
-- Two check stages: format (here, without the game) and game (CheckGame, with functions from Game.lua).
local _, ns = ...
local Format = {}
ns.Format = Format

Format.HEADER = "!MENTOR1!"
Format.VERSION = 1
Format.CLASSES = { WARRIOR = true, PALADIN = true, HUNTER = true, ROGUE = true, PRIEST = true,
  SHAMAN = true, MAGE = true, WARLOCK = true, DRUID = true }
Format.DO = { learn = true, skip = true, optional = true, info = true }
-- Races for the "races" field (UnitRace returns "Scourge" for Undead, Mentor calls them UNDEAD).
-- SKYBORNE: Forever race (ChrRaces 95 and 96, ClientFileString "Skyborne", both factions).
Format.RACES = { HUMAN = true, DWARF = true, NIGHTELF = true, GNOME = true, ORC = true, UNDEAD = true, TAUREN = true,
  TROLL = true, SKYBORNE = true }

local LIMITS = { talents = 120, order = 51, trainerLevels = 60, items = 30, spells = 8, macros = 18,
  tips = 120, notes = 40, text = 2000, body = 1000, title = 120, keyItems = 20 }
Format.LIMITS = LIMITS

local KNOWN = {
  root = { format = 1, version = 1, id = 1, class = 1, title = 1, author = 1, updated = 1, game = 1, edition = 1,
    talents = 1, talentOrder = 1, trainer = 1, petAbilities = 1, macros = 1, tips = 1, notes = 1, wowhead = 1,
    spec = 1, keyItems = 1 },
  talent = { key = 1, tree = 1, row = 1, col = 1, max = 1, name = 1, note = 1, spell = 1 },
  trainerLevel = { level = 1, items = 1 },
  item = { ["do"] = 1, spells = 1, note = 1, races = 1 },
  macro = { key = 1, level = 1, icon = 1, name = 1, body = 1, replaces = 1, note = 1, races = 1 },
  tip = { level = 1, text = 1, races = 1 },
  note = { title = 1, text = 1, races = 1 },
  keyItem = { item = 1, level = 1, why = 1, races = 1 },
}

-- Collects messages. sev = "error" (guide is rejected) or "warn" (hint).
local function newReport(lines)
  local rep = { errors = {}, warnings = {}, lines = lines or {} }
  function rep:add(sev, tbl, code, ...)
    local line = (tbl and self.lines[tbl]) or self.lastLine or nil
    local list = sev == "error" and self.errors or self.warnings
    list[#list + 1] = { line = line, code = code, args = { ... } }
  end
  return rep
end

local function isInt(v, lo, hi)
  return type(v) == "number" and v % 1 == 0 and v >= lo and v <= hi
end

local function checkUnknown(rep, tbl, known, where)
  for k in pairs(tbl) do
    if type(k) ~= "string" or not known[k] then rep:add("warn", tbl, "unknownField", where, tostring(k)) end
  end
end

-- Text field: table keyed by language code (de, en, fr, es, pt, ru), at least one, each a string.
local function checkText(rep, parent, t, where, required, maxLen)
  if t == nil then
    if required then rep:add("error", parent, "missing", where) end
    return
  end
  if type(t) == "string" then rep:add("error", parent, "textNotObject", where); return end
  if type(t) ~= "table" then rep:add("error", parent, "type", where, "text"); return end
  local any = false
  for k, v in pairs(t) do
    if not ns.Util.TEXT_CODES[k] then rep:add("warn", t, "unknownLanguage", where, tostring(k))
    elseif type(v) ~= "string" then rep:add("error", t, "type", where .. "." .. k, "string")
    elseif #v > (maxLen or LIMITS.text) then rep:add("error", t, "tooLong", where .. "." .. k, maxLen or LIMITS.text)
    elseif v ~= "" then any = true end
  end
  if not any and required then rep:add("error", t, "emptyText", where) end
end

-- "races" field: list of races the entry applies to. Without it, the entry applies to all.
local function checkRaces(rep, t, where)
  local r = t.races
  if r == nil then return end
  if type(r) ~= "table" or #r == 0 then rep:add("error", t, "type", where .. ".races", "list"); return end
  for _, v in ipairs(r) do
    if type(v) ~= "string" or not Format.RACES[v] then rep:add("warn", t, "race", where, tostring(v)) end
  end
end

local function checkArray(rep, parent, t, where, maxN, required)
  if t == nil then
    if required then rep:add("error", parent, "missing", where) end
    return false
  end
  if type(t) ~= "table" or (next(t) ~= nil and #t == 0) then
    rep:add("error", parent, "type", where, "list"); return false
  end
  if #t > maxN then rep:add("error", t, "tooMany", where, maxN); return false end
  return true
end

-- Per-level list: {level, items = { {do, spells, note, races} }} (trainer and petAbilities).
local function checkLevels(rep, g, name)
  if checkArray(rep, g, g[name], name, LIMITS.trainerLevels, false) then
    local seen = {}
    for i, lv in ipairs(g[name]) do
      local where = name .. "[" .. i .. "]"
      if type(lv) ~= "table" then rep:add("error", g[name], "type", where, "object")
      else
        checkUnknown(rep, lv, KNOWN.trainerLevel, where)
        if not isInt(lv.level, 1, 60) then rep:add("error", lv, "range", where .. ".level", 1, 60)
        elseif seen[lv.level] then rep:add("error", lv, "duplicateLevel", where, lv.level)
        else seen[lv.level] = true end
        if checkArray(rep, lv, lv.items, where .. ".items", LIMITS.items, true) then
          for j, it in ipairs(lv.items) do
            local w2 = where .. ".items[" .. j .. "]"
            if type(it) ~= "table" then rep:add("error", lv.items, "type", w2, "object")
            else
              checkUnknown(rep, it, KNOWN.item, w2)
              if not Format.DO[it["do"]] then rep:add("error", it, "do", w2, tostring(it["do"])) end
              local hasSpells = false
              if checkArray(rep, it, it.spells, w2 .. ".spells", LIMITS.spells, false) then
                for _, id in ipairs(it.spells) do
                  if not isInt(id, 1, 99999999) then rep:add("error", it, "spellId", w2, tostring(id))
                  else hasSpells = true end
                end
              end
              checkText(rep, it, it.note, w2 .. ".note", false)
              checkRaces(rep, it, w2)
              if it["do"] ~= "info" and not hasSpells then rep:add("error", it, "needsSpells", w2) end
              if it["do"] == "info" and it.note == nil then rep:add("error", it, "missing", w2 .. ".note") end
            end
          end
        end
      end
    end
  end
end

-- Checks a guide table (from JSON or from a class module). Returns the report.
function Format.Validate(g, lines)
  local rep = newReport(lines)
  if type(g) ~= "table" then rep:add("error", nil, "notObject"); return rep end
  checkUnknown(rep, g, KNOWN.root, "guide")
  if g.format ~= "mentor-guide" then rep:add("error", g, "format") end
  if g.version ~= Format.VERSION then rep:add("error", g, "version", tostring(g.version)) end
  if type(g.id) ~= "string" or not g.id:match("^[a-z0-9][a-z0-9%-]+$") or #g.id > 48 then rep:add("error", g, "id") end
  if not Format.CLASSES[g.class] then rep:add("error", g, "class", tostring(g.class)) end
  checkText(rep, g, g.title, "title", true, LIMITS.title)
  if g.author ~= nil and (type(g.author) ~= "string" or #g.author > 60) then
    rep:add("error", g, "type", "author", "string")
  end
  if g.updated ~= nil and (type(g.updated) ~= "string" or not g.updated:match("^%d%d%d%d%-%d%d%-%d%d$")) then
    rep:add("warn", g, "date", "updated")
  end
  -- Game version the guide is based on, "1.60.1.71139" (patch and build); shown with the date.
  if g.game ~= nil and (type(g.game) ~= "string" or not g.game:match("^%d+%.%d+%.%d+%.%d+$")) then
    rep:add("warn", g, "game", "game")
  end
  -- Edition: a new edition never replaces an older one, both stay selectable (Guides.Store).
  if g.edition ~= nil and not isInt(g.edition, 1, 999) then rep:add("error", g, "range", "edition", 1, 999) end
  if g.wowhead ~= nil and (type(g.wowhead) ~= "string" or not g.wowhead:match("^https://www%.wowhead%.com/")) then
    rep:add("warn", g, "wowhead")
  end

  -- Talents
  local byKey = {}
  if checkArray(rep, g, g.talents, "talents", LIMITS.talents, false) then
    local cells = {}
    for i, t in ipairs(g.talents) do
      local where = "talents[" .. i .. "]"
      if type(t) ~= "table" then rep:add("error", g.talents, "type", where, "object")
      else
        checkUnknown(rep, t, KNOWN.talent, where)
        if type(t.key) ~= "string" or not t.key:match("^[a-z0-9_]+$") or #t.key > 16 then
          rep:add("error", t, "key", where)
        elseif byKey[t.key] then rep:add("error", t, "duplicateKey", where, t.key)
        else byKey[t.key] = t end
        if not isInt(t.tree, 1, 3) then rep:add("error", t, "range", where .. ".tree", 1, 3) end
        if not isInt(t.row, 1, 9) then rep:add("error", t, "range", where .. ".row", 1, 9) end
        if not isInt(t.col, 1, 4) then rep:add("error", t, "range", where .. ".col", 1, 4) end
        if not isInt(t.max, 1, 5) then rep:add("error", t, "range", where .. ".max", 1, 5) end
        if isInt(t.tree, 1, 3) and isInt(t.row, 1, 9) and isInt(t.col, 1, 4) then
          local cell = t.tree .. ":" .. t.row .. ":" .. t.col
          if cells[cell] then rep:add("error", t, "sameCell", where, cells[cell]) else cells[cell] = t.key or "?" end
        end
        if t.spell ~= nil and not isInt(t.spell, 1, 99999999) then
          rep:add("error", t, "spellId", where, tostring(t.spell))
        end
        checkText(rep, t, t.name, where .. ".name", true, 80)
        checkText(rep, t, t.note, where .. ".note", false)
      end
    end
  end

  -- Order of talent points: entry i is the point spent at level 9 + i
  if checkArray(rep, g, g.talentOrder, "talentOrder", LIMITS.order, false) then
    local count = {}
    for i, k in ipairs(g.talentOrder) do
      local where = "talentOrder[" .. i .. "]"
      if type(k) ~= "string" then rep:add("error", g.talentOrder, "type", where, "string")
      elseif not byKey[k] then rep:add("error", g.talentOrder, "unknownTalent", where, k)
      else
        count[k] = (count[k] or 0) + 1
        if isInt(byKey[k].max, 1, 5) and count[k] > byKey[k].max then
          rep:add("error", g.talentOrder, "overMax", where, k, byKey[k].max)
        end
      end
    end
  end

  -- Trainer per level; pet abilities (petAbilities, hunters only) share the layout, level = pet level
  checkLevels(rep, g, "trainer")
  checkLevels(rep, g, "petAbilities")

  -- Macros
  if checkArray(rep, g, g.macros, "macros", LIMITS.macros, false) then
    local keys = {}
    for i, m in ipairs(g.macros) do
      local where = "macros[" .. i .. "]"
      if type(m) ~= "table" then rep:add("error", g.macros, "type", where, "object")
      else
        checkUnknown(rep, m, KNOWN.macro, where)
        if type(m.key) ~= "string" or not m.key:match("^[A-Za-z0-9_]+$") or #m.key > 12 then
          rep:add("error", m, "key", where)
        elseif keys[m.key] then rep:add("error", m, "duplicateKey", where, m.key)
        else keys[m.key] = m end
        if not isInt(m.level, 1, 60) then rep:add("error", m, "range", where .. ".level", 1, 60) end
        if m.icon ~= nil
          and not (isInt(m.icon, 1, 99999999) or (type(m.icon) == "string" and m.icon:match("^[%w_]+$"))) then
          rep:add("warn", m, "icon", where)
        end
        checkText(rep, m, m.name, where .. ".name", true, 40)
        checkText(rep, m, m.note, where .. ".note", false)
        checkRaces(rep, m, where)
        if type(m.body) ~= "string" or m.body == "" then rep:add("error", m, "missing", where .. ".body")
        elseif #m.body > LIMITS.body then rep:add("error", m, "tooLong", where .. ".body", LIMITS.body)
        else
          for tok in m.body:gmatch("{([^}]*)}") do
            if not tok:match("^spell:%d+$") then rep:add("error", m, "token", where, tok) end
          end
        end
      end
    end
    for i, m in ipairs(g.macros) do
      if type(m) == "table" and m.replaces ~= nil then
        if type(m.replaces) ~= "string" or not keys[m.replaces] or m.replaces == m.key then
          rep:add("error", m, "replaces", "macros[" .. i .. "]", tostring(m.replaces))
        end
      end
    end
  end

  -- Tips and notes
  if checkArray(rep, g, g.tips, "tips", LIMITS.tips, false) then
    for i, t in ipairs(g.tips) do
      local where = "tips[" .. i .. "]"
      if type(t) ~= "table" then rep:add("error", g.tips, "type", where, "object")
      else
        checkUnknown(rep, t, KNOWN.tip, where)
        if not isInt(t.level, 1, 60) then rep:add("error", t, "range", where .. ".level", 1, 60) end
        checkText(rep, t, t.text, where .. ".text", true)
        checkRaces(rep, t, where)
      end
    end
  end
  -- Key items: gear or items the guide does not work without (from level ...). Mentor checks bags and gear.
  if checkArray(rep, g, g.keyItems, "keyItems", LIMITS.keyItems, false) then
    for i, k in ipairs(g.keyItems) do
      local where = "keyItems[" .. i .. "]"
      if type(k) ~= "table" then rep:add("error", g.keyItems, "type", where, "object")
      else
        checkUnknown(rep, k, KNOWN.keyItem, where)
        if not isInt(k.item, 1, 999999) then rep:add("error", k, "range", where .. ".item", 1, 999999) end
        if not isInt(k.level, 1, 60) then rep:add("error", k, "range", where .. ".level", 1, 60) end
        checkText(rep, k, k.why, where .. ".why", true)
        checkRaces(rep, k, where)
      end
    end
  end
  if checkArray(rep, g, g.notes, "notes", LIMITS.notes, false) then
    for i, n in ipairs(g.notes) do
      local where = "notes[" .. i .. "]"
      if type(n) ~= "table" then rep:add("error", g.notes, "type", where, "object")
      else
        checkUnknown(rep, n, KNOWN.note, where)
        checkText(rep, n, n.title, where .. ".title", true, LIMITS.title)
        checkText(rep, n, n.text, where .. ".text", true)
        checkRaces(rep, n, where)
      end
    end
  end
  return rep
end

-- Reads an import text: find the header, read the JSON, check the format.
-- Returns (guide, report); guide is nil if the report contains errors.
function Format.Parse(text)
  local rep = newReport()
  if type(text) ~= "string" or not text:find("%S") then rep:add("error", nil, "empty"); return nil, rep end
  -- Normalise line breaks; some chat windows deliver \r\n
  text = text:gsub("\r\n?", "\n")
  local s, e = text:find(Format.HEADER, 1, true)
  if not s then rep:add("error", nil, "header"); return nil, rep end
  local before = text:sub(1, s - 1)
  local _, headerLines = before:gsub("\n", "")
  local body = text:sub(e + 1)
  -- AIs often wrap the text in ``` fences; ignore them
  body = body:gsub("\n```%s*$", "\n"):gsub("^%s*```[%w]*\n", "\n")
  local data, lines, line, extra = ns.Json.Decode(body, headerLines + 1)
  if data == nil then
    rep.lastLine = line
    rep:add("error", nil, "json_" .. tostring(lines), extra)
    return nil, rep
  end
  local vrep = Format.Validate(data, lines)
  if #vrep.errors > 0 then return nil, vrep end
  return data, vrep
end

-- A text field: a table whose keys are all language codes and whose values are all strings.
local function isText(t)
  if type(t) ~= "table" or next(t) == nil then return false end
  for k, v in pairs(t) do
    if not ns.Util.TEXT_CODES[k] or type(v) ~= "string" then return false end
  end
  return true
end

-- Copy of a guide in which every text field holds only one language (the text the player would see in it).
local function oneLanguage(v, code)
  if type(v) ~= "table" then return v end
  if isText(v) then return { [code] = ns.Util.Text(v, code) } end
  local out = {}
  for k, x in pairs(v) do out[k] = oneLanguage(x, code) end
  return out
end
Format.OneLanguage = oneLanguage

-- Guide as an import text, e.g. for sharing. With code ("de", "en" …) only that language is kept, which makes
-- built-in guides less than half as long (a sixth for guides in all six languages).
function Format.Export(g, code)
  if code then g = oneLanguage(g, code) end
  return Format.HEADER .. "\n" .. ns.Json.Encode(g, "  ")
end

-- Game check: do the spells exist, does the class match, can the talents be found?
-- api: { SpellExists(id) -> true/false/nil, PlayerClass() -> "HUNTER", TalentByName(name) -> node or nil }
function Format.CheckGame(g, api, rep)
  rep = rep or newReport()
  local cls = api.PlayerClass and api.PlayerClass()
  if cls and g.class ~= cls then rep:add("warn", nil, "otherClass", g.class) end
  if api.SpellExists then
    for _, name in ipairs({ "trainer", "petAbilities" }) do
      for _, lv in ipairs(g[name] or {}) do
        for _, it in ipairs(lv.items or {}) do
          for _, id in ipairs(it.spells or {}) do
            if api.SpellExists(id) == false then
              rep:add("error", it, "noSuchSpell", name .. "@" .. tostring(lv.level), id)
            end
          end
        end
      end
    end
    for _, m in ipairs(g.macros or {}) do
      for id in (m.body or ""):gmatch("{spell:(%d+)}") do
        if api.SpellExists(tonumber(id)) == false then
          rep:add("error", m, "noSuchSpell", "macro " .. tostring(m.key), tonumber(id))
        end
      end
    end
  end
  if api.ItemExists then
    for _, k in ipairs(g.keyItems or {}) do
      if api.ItemExists(k.item) == false then rep:add("error", k, "noSuchItem", "keyItems", k.item) end
    end
  end
  if api.TalentByName and cls == g.class then
    for _, t in ipairs(g.talents or {}) do
      if not api.TalentByName(t) then rep:add("warn", t, "talentNotFound", ns.Util.Text(t.name)) end
    end
  end
  return rep
end
