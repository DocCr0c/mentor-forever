-- Mentor: small helpers used everywhere.
local _, ns = ...
local Util = {}
ns.Util = Util

-- Short codes for texts in guides: { de = "...", en = "...", fr = "...", es = "...", pt = "...", ru = "..." }
Util.TEXT_CODES = { de = true, en = true, fr = true, es = true, pt = true, ru = true }
local CODE_OF = { deDE = "de", enUS = "en", enGB = "en", frFR = "fr", esES = "es", esMX = "es", ptBR = "pt",
  ruRU = "ru" }

-- The language texts are shown in: the chosen language, otherwise the client's.
function Util.LanguageCode()
  local lang = (ns.GetLanguage and ns.GetLanguage()) or (GetLocale and GetLocale()) or "deDE"
  return CODE_OF[lang] or "en"
end

-- Text from a guide text field in the active language.
-- Same fallback as the UI: active language -> English (except in the German client) -> German -> any.
function Util.Text(t, code)
  if t == nil then return "" end
  if type(t) == "string" then return t end
  if type(t) ~= "table" then return tostring(t) end
  code = code or Util.LanguageCode()
  local v = t[code]
  if v and v ~= "" then return v end
  if code ~= "de" and t.en and t.en ~= "" then return t.en end
  if t.de and t.de ~= "" then return t.de end
  for k in pairs(Util.TEXT_CODES) do if t[k] and t[k] ~= "" then return t[k] end end
  return ""
end

-- Message in the chat window, with the name in front.
function Util.Print(msg, ...)
  if select("#", ...) > 0 then msg = msg:format(...) end
  local f = DEFAULT_CHAT_FRAME
  if f then f:AddMessage("|cff7fd17fMentor Forever:|r " .. tostring(msg)) end
end

-- Call that returns nil on a missing function or an error instead of stopping the addon.
function Util.Try(fn, ...)
  if type(fn) ~= "function" then return nil end
  local res = { pcall(fn, ...) }
  if not res[1] then return nil end
  return unpack(res, 2, table.maxn(res))
end

-- Amount of money in copper as coins (game function), otherwise as "1g 20s 5c".
function Util.Money(copper)
  copper = math.floor(tonumber(copper) or 0)
  if C_CurrencyInfo and C_CurrencyInfo.GetCoinTextureString then
    local s = Util.Try(C_CurrencyInfo.GetCoinTextureString, copper)
    if s then return s end
  end
  local g, s, c = math.floor(copper / 10000), math.floor(copper / 100) % 100, copper % 100
  local parts = {}
  if g > 0 then parts[#parts + 1] = g .. "g" end
  if s > 0 then parts[#parts + 1] = s .. "s" end
  if c > 0 or #parts == 0 then parts[#parts + 1] = c .. "c" end
  return table.concat(parts, " ")
end

function Util.Clamp(v, lo, hi)
  if v < lo then return lo elseif v > hi then return hi end
  return v
end

-- Fills in missing settings from the defaults (nested tables included).
function Util.Defaults(t, defaults)
  for k, v in pairs(defaults) do
    if t[k] == nil then
      if type(v) == "table" then local c = {}; Util.Defaults(c, v); t[k] = c else t[k] = v end
    elseif type(v) == "table" and type(t[k]) == "table" then
      Util.Defaults(t[k], v)
    end
  end
  return t
end
