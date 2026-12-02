-- Mentor Forever – Hunter: registers the hunter features with the core through the module interface
-- (Core/Modules.lua): the tabs "Taming" and "Pets", taming spots and stable masters on the world map, the
-- settings, the commands /mentor tame, /mentor pets and /mentor stable and the matching tool macros. The guide
-- itself registers in Guide.lua.
local ADDON, ns = ...
local core = MentorForever
local L, Util = core.L, core.Util
local MapPins, Tab, PetTab = ns.MapPins, ns.TamingTab, ns.PetTab
local PetCare, Ammo, Stables = ns.PetCare, ns.Ammo, ns.Stables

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
    { key = "pets", text = "WINDOW_TAB_PETS", visible = PetTab.Enabled, build = PetTab.Build },
  },
  settings = {
    { key = "mapTaming", text = "SETTINGS_MAP_TAMING", get = MapPins.Enabled, set = MapPins.SetEnabled },
    { key = "tamingTab", text = "SETTINGS_TAMING_TAB", get = Tab.Enabled, set = Tab.SetEnabled },
    { key = "mapStable", text = "SETTINGS_MAP_STABLE", get = Stables.MapEnabled, set = Stables.SetMapEnabled },
    { key = "petRemind", text = "SETTINGS_PET_REMIND", get = PetCare.RemindEnabled, set = PetCare.SetRemindEnabled },
    { key = "ammoRemind", text = "SETTINGS_AMMO_REMIND", get = Ammo.RemindEnabled, set = Ammo.SetRemindEnabled },
  },
  mapProviders = { MapPins.provider },
  -- rule T1: German command aliases, typed by players, not shown
  commands = {
    { words = { "tame", "taming", "zaehmen", "zähmen" }, run = openTab }, -- rule T1
    { words = { "pets", "begleiter" }, run = function() core.Window.Show("pets") end },
    { words = { "stable", "stall", "stallmeister" }, run = Stables.Find },
  },
  -- Icons from tools/guides/gamedata.json: 132328 Track Beasts, 132161 Call Pet.
  tools = {
    { key = "tame", body = "/mentor tame", icon = 132328, name = "TOOL_TAME_NAME", title = "TOOL_TAME",
      hint = "TOOL_TAME_HINT", class = "HUNTER" },
    { key = "stable", body = "/mentor stable", icon = 132161, name = "TOOL_STABLE_NAME", title = "STABLE_FIND",
      hint = "TOOL_STABLE_HINT", class = "HUNTER" },
  },
  -- For /mentor debug and the tests
  MapPins = MapPins,
  TamingTab = Tab,
  PetTab = PetTab,
  PetCare = PetCare,
  Ammo = Ammo,
  Stables = Stables,
})
