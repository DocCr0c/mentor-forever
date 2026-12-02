-- Mentor Forever – Hunter: registers the hunter features with the core through the module interface
-- (Core/Modules.lua): the "Taming" tab, the taming spots on the world map, two settings, the command
-- /mentor tame and the matching tool macro. The guide itself registers in Guide.lua.
local ADDON, ns = ...
local core = MentorForever
local L, Util = core.L, core.Util
local MapPins, Tab = ns.MapPins, ns.TamingTab

-- The module's version lives only in its TOC (rule W3).
local VERSION = C_AddOns and C_AddOns.GetAddOnMetadata and C_AddOns.GetAddOnMetadata(ADDON, "Version") or "?"

local function openTab()
  if not Tab.Enabled() then Util.Print(L.TAMING_TAB_OFF) else core.Window.Show("tame") end
end

core.RegisterModule({
  name = "hunter",
  api = 1,
  version = VERSION,
  tabs = {
    { key = "tame", text = "WINDOW_TAB_TAMING", visible = Tab.Enabled, build = Tab.Build },
  },
  settings = {
    { key = "mapTaming", text = "SETTINGS_MAP_TAMING", get = MapPins.Enabled, set = MapPins.SetEnabled },
    { key = "tamingTab", text = "SETTINGS_TAMING_TAB", get = Tab.Enabled, set = Tab.SetEnabled },
  },
  mapProviders = { MapPins.provider },
  -- rule T1: German command aliases, typed by players, not shown
  commands = {
    { words = { "tame", "taming", "zaehmen", "zähmen" }, run = openTab }, -- rule T1
  },
  -- Icon 132328 is Track Beasts (tools/guides/gamedata.json).
  tools = {
    { key = "tame", body = "/mentor tame", icon = 132328, name = "TOOL_TAME_NAME", title = "TOOL_TAME",
      hint = "TOOL_TAME_HINT", class = "HUNTER" },
  },
  -- For /mentor debug and the tests
  MapPins = MapPins,
  TamingTab = Tab,
})
