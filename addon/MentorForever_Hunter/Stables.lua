-- Mentor Forever – Hunter: stable masters. Mentor remembers every stable master the hunter visits (like trainers,
-- Trainers.Remember with kind "stable"), shows them on the world map (MapPins.lua) and finds the nearest one.
-- Also the events of this module: stable visits, the pet's happiness and the ammo supply.
local _, ns = ...
local core = MentorForever
local Game = core.Game
local PetCare, Ammo = ns.PetCare, ns.Ammo

local Stables = {}
ns.Stables = Stables

-- Known stable masters of the player's faction with a valid place: data module plus own visits.
function Stables.List()
  local list = core.Trainers.List("stable")
  local faction = UnitFactionGroup and UnitFactionGroup("player") or nil
  local out = {}
  for _, e in ipairs(list) do
    if e.faction == nil or e.faction == "Neutral" or faction == nil or e.faction == faction then out[#out + 1] = e end
  end
  return out
end

function Stables.Find() return core.Trainers.FindAndMark("stable") end

function Stables.MapEnabled()
  local d = core.Modules.Storage("hunter")
  return not (d and d.mapStable == false)
end

function Stables.SetMapEnabled(on)
  local d = core.Modules.Storage("hunter")
  if d then d.mapStable = on and true or false end
  if ns.MapPins then ns.MapPins.Refresh() end
end

-- Stable visit: remember the stable master and the pets in the stable.
function Stables.OnShow()
  if Game.Class() ~= "HUNTER" then return end
  core.Trainers.Remember("stable")
  PetCare.RememberStable()
  if ns.MapPins then ns.MapPins.Refresh() end
  if core.Window and core.Window.Refresh then core.Window.Refresh() end
end

-- Events ------------------------------------------------------------------------------------------------------------
-- BAG_UPDATE_DELAYED comes once after a batch of bag changes; the ammo check waits a moment more so a stack being
-- moved does not warn.
local ammoPending
local function checkAmmoSoon()
  if ammoPending then return end
  ammoPending = true
  local function run() ammoPending = false; Ammo.Check() end
  if C_Timer then C_Timer.After(1, run) else run() end
end

-- PET_STABLE_UPDATE can also come while no stable is open; then the game lists no stabled pets, and remembering that
-- would wipe the saved stable. Only a visit counts (flag from PET_STABLE_SHOW, or C_StableInfo.IsAtStableMaster).
local atStable = false
function Stables.AtStable()
  if atStable then return true end
  if C_StableInfo and C_StableInfo.IsAtStableMaster then
    local ok, at = pcall(C_StableInfo.IsAtStableMaster)
    return ok and at == true
  end
  return false
end

-- The "Pets" tab shows the pet's happiness; redraw it (throttled) when that changes.
local function refreshPetsTab()
  local w = core.Window
  if w and w.tab == "pets" and w.Refresh then w.Refresh() end
end

local events = CreateFrame("Frame")
events:SetScript("OnEvent", function(_, event, unit)
  if Game.Class() ~= "HUNTER" then return end
  if event == "PET_STABLE_SHOW" then
    atStable = true
    Stables.OnShow()
  elseif event == "PET_STABLE_CLOSED" then
    atStable = false
  elseif event == "PET_STABLE_UPDATE" then
    if Stables.AtStable() and PetCare.RememberStable() and core.Window and core.Window.Refresh then
      core.Window.Refresh()
    end
  elseif event == "UNIT_HAPPINESS" then
    if unit == nil or unit == "pet" then
      PetCare.CheckHappiness()
      refreshPetsTab()
    end
  elseif event == "UNIT_PET" then
    if unit == "player" then PetCare.ResetHappiness() end
  elseif event == "BAG_UPDATE_DELAYED" or event == "PLAYER_EQUIPMENT_CHANGED" then
    checkAmmoSoon() -- the window itself is redrawn by the core on bag, gear and item-name events
  end
end)
-- Event names from the Forever game documentation (StableInfo, Unit, Container, PaperDollInfo).
for _, e in ipairs({ "PET_STABLE_SHOW", "PET_STABLE_CLOSED", "PET_STABLE_UPDATE", "UNIT_HAPPINESS", "UNIT_PET",
  "BAG_UPDATE_DELAYED", "PLAYER_EQUIPMENT_CHANGED" }) do
  pcall(events.RegisterEvent, events, e)
end
PetCare.ResetHappiness()
