-- Mentor Forever: Pfade zu den eigenen Grafiken, mit Spielsymbolen als Ersatz, solange eine Datei fehlt.
-- Welche Dateien fertig sind, meldet Media/Ready.lua (ns.MediaReady).
local _, ns = ...

local BASE = "Interface\\AddOns\\MentorForever\\Media\\"
local DIRS = { icon = "Icons\\", iconSmall = "Icons\\Small\\", frame = "Frames\\", glow = "Glow\\", flipbook = "Flipbooks\\" }

-- Ersatz aus dem Spiel, falls die eigene Datei fehlt
local FALLBACK = {
  mentor = "Interface\\Icons\\INV_Misc_Book_09",
  minimap = "Interface\\Icons\\INV_Misc_Book_09",
  talentpunkt = "Interface\\Icons\\Ability_Marksmanship",
  lehrer = "Interface\\Icons\\INV_Misc_Book_11",
  makro = "Interface\\Icons\\INV_Misc_Note_01",
  ["makro-anlegen"] = "Interface\\Icons\\INV_Misc_Note_01",
  tipp = "Interface\\Icons\\INV_Misc_Note_05",
  begleiter = "Interface\\Icons\\Ability_Hunter_BeastCall",
  stufenaufstieg = "Interface\\Icons\\Achievement_Level_10",
  umskillen = "Interface\\Icons\\INV_Misc_Book_07",
  nachschlagen = "Interface\\Icons\\INV_Misc_Book_09",
  feedback = "Interface\\Icons\\INV_Letter_15", -- noch kein eigenes Symbol
  ["status-lernen"] = "Interface\\RaidFrame\\ReadyCheck-Ready",
  ["status-erledigt"] = "Interface\\RaidFrame\\ReadyCheck-Ready",
  ["status-ueberspringen"] = "Interface\\RaidFrame\\ReadyCheck-NotReady",
  ["status-optional"] = "Interface\\RaidFrame\\ReadyCheck-Waiting",
  ["status-nachholen"] = "Interface\\RaidFrame\\ReadyCheck-Waiting",
}

-- kind: icon, iconSmall, frame, glow, flipbook. Gibt einen Pfad zurück oder nil (dann nichts anzeigen).
function ns.Media(kind, slug)
  local ready = ns.MediaReady and ns.MediaReady[kind]
  if ready and ready[slug] and DIRS[kind] then
    return BASE .. DIRS[kind] .. slug .. ".tga"
  end
  if kind == "icon" or kind == "iconSmall" then return FALLBACK[slug] or "Interface\\Icons\\INV_Misc_QuestionMark" end
  return nil
end
