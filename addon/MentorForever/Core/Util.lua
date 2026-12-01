-- Mentor: kleine Helfer, die überall gebraucht werden.
local _, ns = ...
local Util = {}
ns.Util = Util

-- Kurzcodes für Texte in Guides: { de = "...", en = "...", fr = "...", es = "...", pt = "...", ru = "..." }
Util.TEXT_CODES = { de = true, en = true, fr = true, es = true, pt = true, ru = true }
local CODE_OF = { deDE = "de", enUS = "en", enGB = "en", frFR = "fr", esES = "es", esMX = "es", ptBR = "pt", ruRU = "ru" }

-- Die Sprache, in der Texte gezeigt werden: eingestellte Sprache, sonst die des Clients.
function Util.LanguageCode()
  local lang = (ns.GetLanguage and ns.GetLanguage()) or (GetLocale and GetLocale()) or "deDE"
  return CODE_OF[lang] or "en"
end

-- Text aus einem Guide-Textfeld in der aktiven Sprache.
-- Rückfall wie bei der Oberfläche: aktive Sprache → Englisch (außer im deutschen Client) → Deutsch → irgendeine.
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

-- Meldung im Chatfenster, mit Namen vorne.
function Util.Print(msg, ...)
  if select("#", ...) > 0 then msg = msg:format(...) end
  local f = DEFAULT_CHAT_FRAME
  if f then f:AddMessage("|cff7fd17fMentor Forever:|r " .. tostring(msg)) end
end

-- Aufruf, der bei fehlender Funktion oder Fehler nil liefert, statt das Addon anzuhalten.
function Util.Try(fn, ...)
  if type(fn) ~= "function" then return nil end
  local res = { pcall(fn, ...) }
  if not res[1] then return nil end
  return unpack(res, 2, table.maxn(res))
end

function Util.Clamp(v, lo, hi)
  if v < lo then return lo elseif v > hi then return hi end
  return v
end

-- Flache Kopie, für Einstellungen mit Standardwerten.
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
