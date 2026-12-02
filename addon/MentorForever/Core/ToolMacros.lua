-- Mentor Forever: tool macros. Mentor functions (window, find trainer, find pet trainer, taming) as a macro
-- to drag onto the action bar. The macro only calls the slash command; it is created like the guide macros
-- (Game.EnsureMacro, only out of combat). Commands in English so they are the same in every client language.
local _, ns = ...
local L, Util, Game = ns.L, ns.Util, ns.Game

local ToolMacros = {}
ns.ToolMacros = ToolMacros

-- Icons: file IDs of spell icons from the game data (tools/guides/gamedata.json):
-- 132172 Eagle Eye, 132212 Hunter's Mark, 132164 Tame Beast, 132328 Track Beasts.
ToolMacros.LIST = {
  { key = "window", body = "/mentor", icon = 132172, name = "TOOL_WINDOW_NAME", title = "TOOL_WINDOW",
    hint = "TOOL_WINDOW_HINT" },
  { key = "trainer", body = "/mentor trainer", icon = 132212, name = "TOOL_TRAINER_NAME", title = "BTN_FIND_TRAINER",
    hint = "TOOL_TRAINER_HINT" },
  { key = "pettrainer", body = "/mentor pettrainer", icon = 132164, name = "TOOL_PET_TRAINER_NAME",
    title = "BTN_FIND_PET_TRAINER", hint = "TOOL_PET_TRAINER_HINT", class = "HUNTER" },
  { key = "tame", body = "/mentor tame", icon = 132328, name = "TOOL_TAME_NAME", title = "TOOL_TAME",
    hint = "TOOL_TAME_HINT", class = "HUNTER" },
}

-- Tools for this class (pet trainer only for hunters).
function ToolMacros.Available(class)
  local out = {}
  for _, t in ipairs(ToolMacros.LIST) do
    if not t.class or t.class == class then out[#out + 1] = t end
  end
  return out
end

local function saved()
  if not MentorForeverCharDB then return nil end
  if type(MentorForeverCharDB.toolMacros) ~= "table" then MentorForeverCharDB.toolMacros = {} end
  return MentorForeverCharDB.toolMacros
end

-- Macro table in the guide macro format. The name follows the language; the name Mentor last created the macro
-- under also counts when searching, so a language change does not create a second macro.
function ToolMacros.Macro(t)
  local names = { [Util.LanguageCode()] = L[t.name] }
  local db = saved()
  if db and type(db[t.key]) == "string" then names.previous = db[t.key] end
  return { key = "tool_" .. t.key, name = names, body = t.body, icon = t.icon }
end

-- Does an existing macro with this name belong to the player (does not call /mentor)? Then Mentor leaves it
-- alone.
local function foreign(m)
  local idx = Game.FindMacro(m)
  if not idx or not GetMacroInfo then return false end
  local _, _, body = GetMacroInfo(idx)
  return type(body) == "string" and not body:find("/mentor", 1, true)
end

-- Creates or updates the macro. Returns (index) or (nil, reason, macro) like Game.EnsureMacro,
-- plus reason "taken" if a macro of the player's own already has this name.
function ToolMacros.Ensure(t)
  local m = ToolMacros.Macro(t)
  if foreign(m) then return nil, "taken", m end
  local idx, why = Game.EnsureMacro(m)
  if idx then
    local db = saved()
    if db then db[t.key] = Game.MacroName(m) end
  end
  return idx, why, m
end

-- Create it and attach it to the cursor.
function ToolMacros.Pickup(t)
  local idx, why, m = ToolMacros.Ensure(t)
  if idx and PickupMacro then PickupMacro(idx) end
  return idx, why, m
end

function ToolMacros.Exists(t)
  local m = ToolMacros.Macro(t)
  return Game.FindMacro(m) ~= nil and not foreign(m)
end
