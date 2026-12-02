-- Mentor Forever: take over a talent build from a talentsforever.com link.
-- The link only replaces the guide's talent part; trainer, macros, tips and notes stay.
--
-- Link format (talentsforever.com, as of code version 12, December 2026):
--   https://talentsforever.com/<class>/<level>/<b1>-<b2>-<b3>[-<l1>-<l2>-<l3>][-<order>]-12[?...]
--   b1..b3: one digit per talent of the tree (rank), talents in the site's order
--           (data.json), trailing zeros left out.
--   l1..l3: legacy perks (irrelevant to Mentor, skipped).
--   order:  one character from SYMS per talent (index across all three trees), optionally followed by
--           a digit 1-4 = that many points in a row; without a digit, all remaining ranks.
--   last digit: code version. Older versions (2-11 or none) refer to earlier talent trees;
--           Mentor only reads the current one and otherwise asks to copy the link again.
-- The talent table per class comes from the data module (MentorForever_Data.Talents, from
-- talentsforever.com/data.json, CC BY 4.0), in exactly this order.
local _, ns = ...
local Util, Data = ns.Util, ns.Data

local TalentLink = {}
ns.TalentLink = TalentLink

TalentLink.CODE_VERSION = 12
TalentLink.SYMS = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz056789"
TalentLink.MAX_POINTS = 51

local CLASS_OF = { warrior = "WARRIOR", paladin = "PALADIN", hunter = "HUNTER", rogue = "ROGUE", priest = "PRIEST",
  shaman = "SHAMAN", mage = "MAGE", warlock = "WARLOCK", druid = "DRUID" }

-- Splits at "-" and keeps empty parts (like split in JavaScript).
local function split(s)
  local out, pos = {}, 1
  while true do
    local i = s:find("-", pos, true)
    if not i then out[#out + 1] = s:sub(pos); return out end
    out[#out + 1] = s:sub(pos, i - 1)
    pos = i + 1
  end
end

-- Does the text contain a talentsforever link?
function TalentLink.IsLink(text)
  return type(text) == "string" and text:find("talentsforever%.com/") ~= nil
end

-- Splits the link without talent data. Returns { class, level, version, trees = {s1,s2,s3}, order = s }
-- or nil and a reason: "bad", "class", "oldVersion".
function TalentLink.Split(text)
  if not TalentLink.IsLink(text) then return nil, "bad" end
  local path = text:match("talentsforever%.com/([^%s\"'<>]*)")
  if not path then return nil, "bad" end
  path = path:gsub("%?.*$", ""):gsub("^index%.html", ""):gsub("^#", ""):gsub("#.*$", "")
  -- The site's language prefix (e.g. /de/hunter/...)
  local lang, rest = path:match("^(%a%a)/(.*)$")
  if lang and not CLASS_OF[lang:lower()] then path = rest end
  local cls, level, code = path:match("^(%a+)/(%d+)/([%w%-]*)/?$")
  if not cls then return nil, "bad" end
  local class = CLASS_OF[cls:lower()]
  if not class then return nil, "class" end
  local all = split(code)
  local last = tonumber(all[#all])
  local version = 1
  if #all > 3 and last and last >= 2 and last <= 12 and tostring(last) == all[#all] then version = last end
  if version ~= TalentLink.CODE_VERSION then return nil, "oldVersion" end
  local segs = {}
  for i = 1, #all - 1 do segs[i] = all[i] end
  local extra = {}
  for i = 4, #segs do extra[#extra + 1] = segs[i] end
  local order = ""
  if #extra >= 4 then order = extra[4] elseif #extra == 1 then order = extra[1] end
  return { class = class, level = tonumber(level), version = version,
    trees = { segs[1] or "", segs[2] or "", segs[3] or "" }, order = order }
end

-- Reads ranks and order using the class's talent table.
-- tbl: { { {name, row, col, max, spell}, ... }, ... } (three trees). Returns { class, ranks, order, guessed, points }
-- or nil and a reason ("tooMany", "empty").
function TalentLink.Decode(parts, tbl)
  local ranks, flat, total = {}, {}, 0
  for ti = 1, 3 do
    ranks[ti] = {}
    local s = parts.trees[ti] or ""
    for i, t in ipairs(tbl[ti] or {}) do
      local d = tonumber(s:sub(i, i)) or 0
      if d > (t.max or 0) then d = t.max or 0 end
      ranks[ti][i] = d
      total = total + d
      flat[#flat + 1] = { ti, i }
    end
  end
  if total == 0 then return nil, "empty" end
  if total > TalentLink.MAX_POINTS then return nil, "tooMany" end
  -- Order from the code
  local order, taken = {}, {}
  local s, k = parts.order or "", 1
  while k <= #s do
    local ch = s:sub(k, k)
    local f = TalentLink.SYMS:find(ch, 1, true)
    local at = f and flat[f]
    if at then
      local key = at[1] .. ":" .. at[2]
      local n = ranks[at[1]][at[2]] - (taken[key] or 0)
      local nxt = s:sub(k + 1, k + 1)
      if nxt:match("^[1-4]$") then n = math.min(n, tonumber(nxt)); k = k + 1 end
      for _ = 1, math.max(0, n) do order[#order + 1] = { at[1], at[2] } end
      taken[key] = (taken[key] or 0) + math.max(0, n)
    end
    k = k + 1
  end
  -- Order missing (fully or partly): the rest tree by tree, top to bottom
  local guessed = #order < total
  if guessed then
    local treeOrder = { 1, 2, 3 }
    local sum = {}
    for ti = 1, 3 do sum[ti] = 0; for _, r in ipairs(ranks[ti]) do sum[ti] = sum[ti] + r end end
    table.sort(treeOrder, function(a, b) if sum[a] ~= sum[b] then return sum[a] > sum[b] end return a < b end)
    for _, ti in ipairs(treeOrder) do
      local idx = {}
      for i in ipairs(ranks[ti]) do idx[#idx + 1] = i end
      table.sort(idx, function(a, b)
        local ta, tb = tbl[ti][a], tbl[ti][b]
        if ta.row ~= tb.row then return ta.row < tb.row end
        return ta.col < tb.col
      end)
      for _, i in ipairs(idx) do
        local key = ti .. ":" .. i
        for _ = 1, ranks[ti][i] - (taken[key] or 0) do order[#order + 1] = { ti, i } end
        taken[key] = ranks[ti][i]
      end
    end
  end
  local points = {}
  for ti = 1, 3 do points[ti] = 0; for _, r in ipairs(ranks[ti]) do points[ti] = points[ti] + r end end
  return { class = parts.class, level = parts.level, ranks = ranks, order = order,
    guessed = guessed and #s == 0, partial = guessed and #s > 0, points = points }
end

local function copyText(t)
  if type(t) ~= "table" then return nil end
  local o = {}
  for k, v in pairs(t) do o[k] = v end
  return o
end

-- Builds a new guide from the decoded link and a base guide (same class, may be nil).
-- Talents already in the base guide (same cell) keep their names in all languages, note and spell.
function TalentLink.ToGuide(link, tbl, base)
  local byCell = {}
  for _, t in ipairs(base and base.talents or {}) do
    if t.tree and t.row and t.col then byCell[t.tree .. ":" .. t.row .. ":" .. t.col] = t end
  end
  local talents, keyOf = {}, {}
  for ti = 1, 3 do
    for i, r in ipairs(link.ranks[ti]) do
      if r > 0 then
        local d = tbl[ti][i]
        local old = byCell[ti .. ":" .. d.row .. ":" .. d.col]
        local name = old and copyText(old.name) or {}
        if not name.en then name.en = d.name end
        local key = ("t%d_%d"):format(ti, i)
        keyOf[ti .. ":" .. i] = key
        talents[#talents + 1] = { key = key, tree = ti, row = d.row, col = d.col, max = d.max, name = name,
          note = old and copyText(old.note) or nil, spell = d.spell or (old and old.spell) or nil }
      end
    end
  end
  local order = {}
  for _, o in ipairs(link.order) do order[#order + 1] = keyOf[o[1] .. ":" .. o[2]] end
  local g = {}
  if base then for k, v in pairs(base) do g[k] = v end end
  g.source = nil
  g.format, g.version, g.class = "mentor-guide", 1, link.class
  local baseId = (base and base.id or link.class:lower()):gsub("%-link$", "")
  g.id = baseId:sub(1, 43):gsub("%-+$", "") .. "-link"
  local title = {}
  for code, text in pairs(base and base.title or { en = link.class }) do title[code] = text .. " · talentsforever" end
  g.title = title
  g.updated = date and date("%Y-%m-%d") or nil
  -- Stamped with the player's own game version; always edition 1, so a new link replaces the last one.
  g.game = ns.Guides and ns.Guides.ClientGame and ns.Guides.ClientGame() or nil
  g.edition = nil
  g.talents, g.talentOrder = talents, order
  g.wowhead = nil
  return g
end

-- Everything in one step for the import window. Returns (guide, info) or (nil, reason).
-- info: { points = {a,b,c}, guessed, partial, base = base guide or nil, link = decoded link }
function TalentLink.Import(text, base)
  local parts, why = TalentLink.Split(text)
  if not parts then return nil, why end
  local d, dwhy = Data.Load()
  if not d then return nil, dwhy == "combat" and "combat" or "data" end
  local tbl = d.Talents and d.Talents[parts.class]
  if type(tbl) ~= "table" or #tbl ~= 3 then return nil, "noTalents" end
  local link, lwhy = TalentLink.Decode(parts, tbl)
  if not link then return nil, lwhy end
  if base and base.class ~= parts.class then base = nil end
  local g = TalentLink.ToGuide(link, tbl, base)
  return g, { points = link.points, guessed = link.guessed, partial = link.partial, base = base, link = link }
end
