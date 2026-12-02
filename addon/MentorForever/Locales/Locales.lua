-- Mentor Forever: language mechanics. Loads as the first file (see MentorForever.toc).
--
-- Access in the core:  local L = ns.L ; L.CLOSE ; L.LEVEL_HEADER:format(12)
-- Choose language:     ns.SetLanguage("auto" | "deDE" | "enUS" | "frFR" | "esES" | "esMX" | "ptBR" | "ruRU")
-- Query:               ns.GetLanguage() -> active language, ns.GetLanguageSetting() -> setting
-- Choice list:         ns.GetLanguages() -> { { code = "deDE", name = "Deutsch" }, ... }
-- Callback:            ns.OnLanguageChanged(function(code) ... end)
--
-- Lookup of a text:
--   active language -> English (only if the active language is not German)
--   -> German -> ns.LDefaults (core, Core/LocaleDefaults.lua)
--   -> English (only for German, as a last resort before the key) -> the key itself.
-- So in the German client everything silently falls back to German, otherwise to English.
-- ns.LDefaults is read again on every lookup because the core creates the table only after
-- these files.

local _, ns = ...

local ORDER = { "deDE", "enUS", "frFR", "esES", "esMX", "ptBR", "ruRU" }

-- Names in their own language, as usual in language pickers.
local NAMES = {
  deDE = "Deutsch",
  enUS = "English",
  frFR = "Français",
  esES = "Español (España)",
  esMX = "Español (Latinoamérica)",
  ptBR = "Português (Brasil)",
  ruRU = "Русский",
}

-- Map client languages we do not have to the closest one we do.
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

-- Creates the table of a language (from the generated files Locales/<code>.lua).
function ns.NewLocale(code)
  assert(NAMES[code], "Mentor Forever: unknown language " .. tostring(code))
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
    error("Mentor Forever: ns.L is read-only. New texts belong in Core/LocaleDefaults.lua (core) or tools/locales/texts.py (key " -- rule F1: long text
      .. tostring(key) .. ").", 2)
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

-- code: "auto" or one of the seven language codes. Anything unknown counts as "auto".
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
  assert(type(func) == "function", "Mentor Forever: OnLanguageChanged needs a function")
  listeners[#listeners + 1] = func
end

-- For /mentor debug: keys that were in no table (since loading only).
-- And per language the keys that exist in German but are missing there.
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
