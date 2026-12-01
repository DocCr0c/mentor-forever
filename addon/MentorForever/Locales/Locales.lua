-- Mentor Forever: Sprachmechanik. Lädt als erste Datei (siehe MentorForever.toc).
--
-- Zugriff im Kern:   local L = ns.L ; L.CLOSE ; L.LEVEL_HEADER:format(12)
-- Sprache wählen:     ns.SetLanguage("auto" | "deDE" | "enUS" | "frFR" | "esES" | "esMX" | "ptBR" | "ruRU")
-- Abfragen:           ns.GetLanguage() -> aktive Sprache, ns.GetLanguageSetting() -> Einstellung
-- Auswahlliste:       ns.GetLanguages() -> { { code = "deDE", name = "Deutsch" }, ... }
-- Rückruf:            ns.OnLanguageChanged(function(code) ... end)
--
-- Suche nach einem Text:
--   aktive Sprache -> Englisch (nur wenn die aktive Sprache nicht Deutsch ist)
--   -> Deutsch -> ns.LDefaults (Kern, Core/LocaleDefaults.lua)
--   -> Englisch (nur bei Deutsch, als letzte Rettung vor dem Schlüssel) -> der Schlüssel selbst.
-- Im deutschen Client fällt also alles still auf Deutsch zurück, sonst auf Englisch.
-- ns.LDefaults wird bei jeder Suche neu gelesen, weil der Kern die Tabelle erst nach
-- diesen Dateien anlegt.

local _, ns = ...

local ORDER = { "deDE", "enUS", "frFR", "esES", "esMX", "ptBR", "ruRU" }

-- Namen in der jeweiligen Sprache selbst, wie in Sprachauswahlen üblich.
local NAMES = {
  deDE = "Deutsch",
  enUS = "English",
  frFR = "Français",
  esES = "Español (España)",
  esMX = "Español (Latinoamérica)",
  ptBR = "Português (Brasil)",
  ruRU = "Русский",
}

-- Client-Sprachen, die wir nicht eigens haben, auf die nächste vorhandene abbilden.
local CLIENT_MAP = {
  enGB = "enUS",
  enCN = "enUS",
  enTW = "enUS",
  ptPT = "ptBR",
}

local tables = {}
local active = "enUS"
local setting = "auto"
local listeners = {}
local missing = {}

ns.Locales = tables

-- Legt die Tabelle einer Sprache an (aus den erzeugten Dateien Locales/<code>.lua).
function ns.NewLocale(code)
  assert(NAMES[code], "Mentor Forever: unbekannte Sprache " .. tostring(code))
  local t = tables[code]
  if not t then
    t = {}
    tables[code] = t
  end
  return t
end

local function clientLocale()
  local loc = (type(GetLocale) == "function" and GetLocale()) or "enUS"
  if NAMES[loc] then
    return loc
  end
  return CLIENT_MAP[loc] or "enUS"
end

local function resolve(code)
  if code == nil or code == "auto" or not NAMES[code] then
    return clientLocale()
  end
  return code
end

local function lookup(key)
  local t = tables[active]
  local v = t and t[key]
  if v == nil and active ~= "deDE" then
    t = tables.enUS
    v = t and t[key]
  end
  if v == nil then
    t = tables.deDE
    v = t and t[key]
  end
  if v == nil then
    local defaults = ns.LDefaults
    v = type(defaults) == "table" and defaults[key] or nil
  end
  if v == nil and active == "deDE" then
    t = tables.enUS
    v = t and t[key]
  end
  if v == nil then
    missing[key] = true
    return key
  end
  return v
end

ns.L = setmetatable({}, {
  __index = function(_, key)
    return lookup(key)
  end,
  __newindex = function(_, key)
    error("Mentor Forever: ns.L ist nur zum Lesen da. Neue Texte gehören nach Core/LocaleDefaults.lua (Kern) bzw. tools/locales/texts.py (Schlüssel " .. tostring(key) .. ").", 2)
  end,
})

local function notify()
  local handler = (type(geterrorhandler) == "function" and geterrorhandler()) or print
  for _, func in ipairs(listeners) do
    local ok, err = pcall(func, active)
    if not ok then
      handler(err)
    end
  end
end

-- code: "auto" oder einer der sieben Sprachcodes. Unbekanntes gilt als "auto".
function ns.SetLanguage(code)
  if code ~= "auto" and not NAMES[code] then
    code = "auto"
  end
  setting = code
  local new = resolve(code)
  local changed = new ~= active
  active = new
  if changed then
    notify()
  end
  return active
end

function ns.GetLanguage()
  return active
end

function ns.GetLanguageSetting()
  return setting
end

function ns.GetLanguages()
  local list = {}
  for i, code in ipairs(ORDER) do
    list[i] = { code = code, name = NAMES[code] }
  end
  return list
end

function ns.OnLanguageChanged(func)
  assert(type(func) == "function", "Mentor Forever: OnLanguageChanged braucht eine Funktion")
  listeners[#listeners + 1] = func
end

-- Für /mentor debug: Schlüssel, die in keiner Tabelle standen (nur seit dem Laden).
-- Und je Sprache die Schlüssel, die in Deutsch stehen, dort aber fehlen.
function ns.GetMissingTexts(code)
  if code == nil then
    local list = {}
    for key in pairs(missing) do
      list[#list + 1] = key
    end
    table.sort(list)
    return list
  end
  local list, base, t = {}, tables.deDE or {}, tables[code] or {}
  for key in pairs(base) do
    if t[key] == nil then
      list[#list + 1] = key
    end
  end
  table.sort(list)
  return list
end

active = resolve("auto")
