-- Mentor Forever: Werkzeug-Makros. Mentor-Funktionen (Fenster, Lehrer finden, Tierausbilder finden, Zähmen) als Makro,
-- das man in die Aktionsleiste zieht. Das Makro ruft nur den Slash-Befehl auf; angelegt wird es wie die Guide-Makros
-- (Game.EnsureMacro, nur außerhalb des Kampfes). Befehle auf Englisch, damit sie in jeder Client-Sprache gleich sind.
local _, ns = ...
local L, Util, Game = ns.L, ns.Util, ns.Game

local ToolMacros = {}
ns.ToolMacros = ToolMacros

-- Symbole: Datei-IDs von Zaubersymbolen aus den Spieldaten (tools/guides/gamedata.json):
-- 132172 Adlerauge, 132212 Mal des Jägers, 132164 Wildtier zähmen, 132328 Wildtiere aufspüren.
ToolMacros.LIST = {
  { key = "window", body = "/mentor", icon = 132172, name = "TOOL_WINDOW_NAME", title = "TOOL_WINDOW", hint = "TOOL_WINDOW_HINT" },
  { key = "trainer", body = "/mentor trainer", icon = 132212, name = "TOOL_TRAINER_NAME", title = "BTN_FIND_TRAINER", hint = "TOOL_TRAINER_HINT" },
  { key = "pettrainer", body = "/mentor pettrainer", icon = 132164, name = "TOOL_PET_TRAINER_NAME", title = "BTN_FIND_PET_TRAINER",
    hint = "TOOL_PET_TRAINER_HINT", class = "HUNTER" },
  { key = "tame", body = "/mentor tame", icon = 132328, name = "TOOL_TAME_NAME", title = "TOOL_TAME", hint = "TOOL_TAME_HINT",
    class = "HUNTER" },
}

-- Werkzeuge für diese Klasse (Tierausbilder nur für Jäger).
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

-- Makro-Tabelle im Format der Guide-Makros. Der Name folgt der Sprache; der Name, unter dem Mentor das Makro
-- zuletzt angelegt hat, zählt beim Suchen mit, damit ein Sprachwechsel kein zweites Makro anlegt.
function ToolMacros.Macro(t)
  local names = { [Util.LanguageCode()] = L[t.name] }
  local db = saved()
  if db and type(db[t.key]) == "string" then names.previous = db[t.key] end
  return { key = "tool_" .. t.key, name = names, body = t.body, icon = t.icon }
end

-- Gehört ein vorhandenes Makro mit diesem Namen dem Spieler selbst (ruft nicht /mentor auf)? Dann rührt Mentor es nicht an.
local function foreign(m)
  local idx = Game.FindMacro(m)
  if not idx or not GetMacroInfo then return false end
  local _, _, body = GetMacroInfo(idx)
  return type(body) == "string" and not body:find("/mentor", 1, true)
end

-- Legt das Makro an oder aktualisiert es. Gibt (index) oder (nil, grund, makro) zurück wie Game.EnsureMacro,
-- zusätzlich Grund "taken", wenn ein eigenes Makro des Spielers schon so heißt.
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

-- Anlegen und an den Mauszeiger hängen.
function ToolMacros.Pickup(t)
  local idx, why, m = ToolMacros.Ensure(t)
  if idx and PickupMacro then PickupMacro(idx) end
  return idx, why, m
end

function ToolMacros.Exists(t)
  local m = ToolMacros.Macro(t)
  return Game.FindMacro(m) ~= nil and not foreign(m)
end
