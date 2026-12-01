-- Mentor Forever: Talentverteilung aus einem Link von talentsforever.com übernehmen.
-- Der Link ersetzt nur den Talentteil des Guides; Lehrer, Makros, Tipps und Notizen bleiben.
--
-- Linkformat (talentsforever.com, Stand Code-Version 12, Dezember 2026):
--   https://talentsforever.com/<klasse>/<stufe>/<b1>-<b2>-<b3>[-<l1>-<l2>-<l3>][-<reihenfolge>]-12[?…]
--   b1..b3: eine Ziffer je Talent des Baums (Rang), Talente in der Reihenfolge der Seite
--           (data.json), Nullen am Ende weggelassen.
--   l1..l3: Legacy-Vorteile (für Mentor ohne Belang, werden übersprungen).
--   reihenfolge: ein Zeichen aus SYMS je Talent (Index über alle drei Bäume), danach optional
--           eine Ziffer 1–4 = so viele Punkte am Stück; ohne Ziffer alle restlichen Ränge.
--   Endziffer: Version des Codes. Ältere Versionen (2–11 oder keine) beziehen sich auf frühere
--           Talentbäume; Mentor liest nur die aktuelle und bittet sonst, den Link neu zu kopieren.
-- Die Talenttabelle je Klasse kommt aus dem Datenmodul (MentorForever_Data.Talents, aus
-- talentsforever.com/data.json, CC BY 4.0), in genau dieser Reihenfolge.
local _, ns = ...
local Util, Data = ns.Util, ns.Data

local TalentLink = {}
ns.TalentLink = TalentLink

TalentLink.CODE_VERSION = 12
TalentLink.SYMS = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz056789"
TalentLink.MAX_POINTS = 51

local CLASS_OF = { warrior = "WARRIOR", paladin = "PALADIN", hunter = "HUNTER", rogue = "ROGUE", priest = "PRIEST",
  shaman = "SHAMAN", mage = "MAGE", warlock = "WARLOCK", druid = "DRUID" }

-- Teilt an "-" und behält leere Teile (wie split in JavaScript).
local function split(s)
  local out, pos = {}, 1
  while true do
    local i = s:find("-", pos, true)
    if not i then out[#out + 1] = s:sub(pos); return out end
    out[#out + 1] = s:sub(pos, i - 1)
    pos = i + 1
  end
end

-- Steht im Text ein talentsforever-Link?
function TalentLink.IsLink(text)
  return type(text) == "string" and text:find("talentsforever%.com/") ~= nil
end

-- Zerlegt den Link ohne Talentdaten. Gibt { class, level, version, trees = {s1,s2,s3}, order = s } zurück
-- oder nil und einen Grund: "bad", "class", "oldVersion".
function TalentLink.Split(text)
  if not TalentLink.IsLink(text) then return nil, "bad" end
  local path = text:match("talentsforever%.com/([^%s\"'<>]*)")
  if not path then return nil, "bad" end
  path = path:gsub("%?.*$", ""):gsub("^index%.html", ""):gsub("^#", ""):gsub("#.*$", "")
  -- Sprachvorsatz der Seite (z. B. /de/hunter/…)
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
  return { class = class, level = tonumber(level), version = version, trees = { segs[1] or "", segs[2] or "", segs[3] or "" }, order = order }
end

-- Liest Ränge und Reihenfolge mit der Talenttabelle der Klasse.
-- tbl: { { {name, row, col, max, spell}, … }, … } (drei Bäume). Gibt { class, ranks, order, guessed, points } zurück
-- oder nil und Grund ("tooMany", "empty").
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
  -- Reihenfolge aus dem Code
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
  -- Fehlt die Reihenfolge (ganz oder teilweise): Rest Baum für Baum von oben nach unten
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
  return { class = parts.class, level = parts.level, ranks = ranks, order = order, guessed = guessed and #s == 0, partial = guessed and #s > 0, points = points }
end

local function copyText(t)
  if type(t) ~= "table" then return nil end
  local o = {}
  for k, v in pairs(t) do o[k] = v end
  return o
end

-- Baut aus dem gelesenen Link und einem Grund-Guide (gleiche Klasse, darf nil sein) einen neuen Guide.
-- Talente, die schon im Grund-Guide stehen (gleiches Feld), behalten Namen in allen Sprachen, Hinweis und spell.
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
  g.talents, g.talentOrder = talents, order
  g.wowhead = nil
  return g
end

-- Alles in einem Schritt für das Import-Fenster. Gibt (guide, info) oder (nil, grund) zurück.
-- info: { points = {a,b,c}, guessed, partial, base = Grund-Guide oder nil, link = gelesener Link }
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
