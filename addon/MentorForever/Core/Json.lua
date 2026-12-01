-- Mentor: kleiner JSON-Leser und -Schreiber für Import-Texte.
-- Liest nur Daten und führt nie Code aus. Merkt sich zu jeder Tabelle die Zeile, in der sie beginnt,
-- damit Prüffehler eine Zeilennummer nennen können.
local _, ns = ...
local Json = {}
ns.Json = Json

local MAX_DEPTH = 32
local MAX_LENGTH = 400000

local byte, sub, find, char, concat = string.byte, string.sub, string.find, string.char, table.concat
local tonumber, type, pairs, ipairs, floor = tonumber, type, pairs, ipairs, math.floor

local ESCAPES = { [34] = '"', [92] = "\\", [47] = "/", [98] = "\b", [102] = "\f", [110] = "\n", [114] = "\r", [116] = "\t" }

-- Ein Leser über einen Text. lines[tabelle] = Zeile, in der die Tabelle beginnt.
local function newReader(text)
  return { s = text, i = 1, line = 1, lines = {}, depth = 0 }
end

local function fail(r, code, extra)
  error({ mentorJson = true, code = code, line = r.line, extra = extra }, 0)
end

local function skip(r)
  local s, i = r.s, r.i
  while true do
    local c = byte(s, i)
    if c == 10 then r.line = r.line + 1; i = i + 1
    elseif c == 32 or c == 9 or c == 13 then i = i + 1
    else break end
  end
  r.i = i
end

local function utf8char(cp)
  if cp < 0x80 then return char(cp)
  elseif cp < 0x800 then return char(0xC0 + floor(cp / 0x40), 0x80 + cp % 0x40)
  elseif cp < 0x10000 then return char(0xE0 + floor(cp / 0x1000), 0x80 + floor(cp / 0x40) % 0x40, 0x80 + cp % 0x40)
  else return char(0xF0 + floor(cp / 0x40000), 0x80 + floor(cp / 0x1000) % 0x40, 0x80 + floor(cp / 0x40) % 0x40, 0x80 + cp % 0x40) end
end

local readValue

local function readString(r)
  local s, i = r.s, r.i + 1
  local parts, n = {}, 0
  while true do
    local j = find(s, '["\\\n]', i)
    if not j then fail(r, "string") end
    local c = byte(s, j)
    if c == 10 then fail(r, "newline") end
    n = n + 1; parts[n] = sub(s, i, j - 1)
    if c == 34 then r.i = j + 1; return concat(parts) end
    local e = byte(s, j + 1)
    if e == 117 then
      local hex = sub(s, j + 2, j + 5)
      if not find(hex, "^%x%x%x%x$") then fail(r, "escape") end
      local cp = tonumber(hex, 16)
      local nextI = j + 6
      if cp >= 0xD800 and cp <= 0xDBFF and sub(s, nextI, nextI + 1) == "\\u" then
        local lo = tonumber(sub(s, nextI + 2, nextI + 5), 16)
        if lo and lo >= 0xDC00 and lo <= 0xDFFF then cp = 0x10000 + (cp - 0xD800) * 0x400 + (lo - 0xDC00); nextI = nextI + 6 end
      end
      n = n + 1; parts[n] = utf8char(cp)
      i = nextI
    elseif ESCAPES[e] then
      n = n + 1; parts[n] = ESCAPES[e]
      i = j + 2
    else
      fail(r, "escape")
    end
  end
end

local function readNumber(r)
  local s, i = r.s, r.i
  local a, b = find(s, "^-?%d+%.?%d*[eE]?[-+]?%d*", i)
  if not a then fail(r, "value") end
  local v = tonumber(sub(s, a, b))
  if not v then fail(r, "number") end
  r.i = b + 1
  return v
end

local function readArray(r)
  r.depth = r.depth + 1
  if r.depth > MAX_DEPTH then fail(r, "depth") end
  local t, n = {}, 0
  r.lines[t] = r.line
  r.i = r.i + 1
  skip(r)
  if byte(r.s, r.i) == 93 then r.i = r.i + 1; r.depth = r.depth - 1; return t end
  while true do
    n = n + 1
    t[n] = readValue(r)
    skip(r)
    local c = byte(r.s, r.i)
    if c == 93 then r.i = r.i + 1; break end
    if c ~= 44 then fail(r, "comma") end
    r.i = r.i + 1
    skip(r)
  end
  r.depth = r.depth - 1
  return t
end

local function readObject(r)
  r.depth = r.depth + 1
  if r.depth > MAX_DEPTH then fail(r, "depth") end
  local t = {}
  r.lines[t] = r.line
  r.i = r.i + 1
  skip(r)
  if byte(r.s, r.i) == 125 then r.i = r.i + 1; r.depth = r.depth - 1; return t end
  while true do
    if byte(r.s, r.i) ~= 34 then fail(r, "key") end
    local k = readString(r)
    skip(r)
    if byte(r.s, r.i) ~= 58 then fail(r, "colon") end
    r.i = r.i + 1
    skip(r)
    if t[k] ~= nil then fail(r, "duplicate", k) end
    local v = readValue(r)
    if v ~= Json.null then t[k] = v end
    skip(r)
    local c = byte(r.s, r.i)
    if c == 125 then r.i = r.i + 1; break end
    if c ~= 44 then fail(r, "comma") end
    r.i = r.i + 1
    skip(r)
  end
  r.depth = r.depth - 1
  return t
end

Json.null = setmetatable({}, { __tostring = function() return "null" end })

readValue = function(r)
  skip(r)
  local s, i = r.s, r.i
  local c = byte(s, i)
  if c == 123 then return readObject(r)
  elseif c == 91 then return readArray(r)
  elseif c == 34 then return readString(r)
  elseif c == 116 and sub(s, i, i + 3) == "true" then r.i = i + 4; return true
  elseif c == 102 and sub(s, i, i + 4) == "false" then r.i = i + 5; return false
  elseif c == 110 and sub(s, i, i + 3) == "null" then r.i = i + 4; return Json.null
  elseif c == 45 or (c and c >= 48 and c <= 57) then return readNumber(r)
  elseif not c then fail(r, "eof")
  end
  fail(r, "value")
end

-- Liest einen JSON-Text. Gibt (wert, zeilen) zurück oder (nil, fehlercode, zeile, extra).
-- startLine verschiebt die Zeilenzählung, wenn vor dem JSON noch eine Kopfzeile stand.
function Json.Decode(text, startLine)
  if type(text) ~= "string" then return nil, "empty", 1 end
  if #text > MAX_LENGTH then return nil, "toolong", 1 end
  local r = newReader(text)
  r.line = startLine or 1
  local ok, res = pcall(function()
    local v = readValue(r)
    skip(r)
    if r.i <= #r.s then fail(r, "trailing") end
    return v
  end)
  if ok then return res, r.lines end
  if type(res) == "table" and res.mentorJson then return nil, res.code, res.line, res.extra end
  return nil, "internal", r.line, tostring(res)
end

-- Schreiber: Schlüssel sortiert, damit derselbe Guide immer denselben Text ergibt.
local function isArray(t)
  local n = #t
  if n == 0 then return next(t) == nil end
  for k in pairs(t) do
    if type(k) ~= "number" or k < 1 or k > n or k % 1 ~= 0 then return false end
  end
  return true
end

local function encodeString(v)
  v = v:gsub('[%c"\\]', function(c)
    if c == '"' then return '\\"' elseif c == "\\" then return "\\\\"
    elseif c == "\n" then return "\\n" elseif c == "\r" then return "\\r" elseif c == "\t" then return "\\t"
    else return string.format("\\u%04x", byte(c)) end
  end)
  return '"' .. v .. '"'
end

local function encode(v, indent, depth, out)
  local tv = type(v)
  if v == nil or v == Json.null then out[#out + 1] = "null"
  elseif tv == "boolean" then out[#out + 1] = v and "true" or "false"
  elseif tv == "number" then
    if v ~= v or v == math.huge or v == -math.huge then out[#out + 1] = "null"
    elseif v % 1 == 0 and v > -1e15 and v < 1e15 then out[#out + 1] = string.format("%d", v)
    else out[#out + 1] = string.format("%.6g", v) end
  elseif tv == "string" then out[#out + 1] = encodeString(v)
  elseif tv == "table" then
    if depth > MAX_DEPTH then error("too deep") end
    local pad = indent and ("\n" .. string.rep(indent, depth + 1)) or ""
    local endPad = indent and ("\n" .. string.rep(indent, depth)) or ""
    if isArray(v) then
      if #v == 0 then out[#out + 1] = "[]"; return end
      out[#out + 1] = "["
      for i = 1, #v do
        if i > 1 then out[#out + 1] = "," end
        out[#out + 1] = pad
        encode(v[i], indent, depth + 1, out)
      end
      out[#out + 1] = endPad .. "]"
    else
      local keys = {}
      for k in pairs(v) do if type(k) == "string" then keys[#keys + 1] = k end end
      table.sort(keys)
      if #keys == 0 then out[#out + 1] = "{}"; return end
      out[#out + 1] = "{"
      for i, k in ipairs(keys) do
        if i > 1 then out[#out + 1] = "," end
        out[#out + 1] = pad .. encodeString(k) .. (indent and ": " or ":")
        encode(v[k], indent, depth + 1, out)
      end
      out[#out + 1] = endPad .. "}"
    end
  else
    out[#out + 1] = "null"
  end
end

-- indent: nil für kompakt, z. B. "  " für lesbar.
function Json.Encode(v, indent)
  local out = {}
  encode(v, indent, 0, out)
  return concat(out)
end
