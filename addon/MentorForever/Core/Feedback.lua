-- Mentor Forever: Rückmeldungen. Das Spiel kann keine Links öffnen, deshalb zeigt Mentor die Adressen zum Kopieren
-- und einen Infoblock mit den technischen Angaben, die man zum Nachvollziehen eines Fehlers braucht.
-- Der Infoblock nennt keine Charakternamen, Realms oder Gilden.
local _, ns = ...
local Game = ns.Game

local Feedback = {}
ns.Feedback = Feedback

-- Formular ohne Anmeldung (Google Forms). FORM_URL ist die Adresse „…/viewform“, FORM_INFO_ENTRY die Kennung
-- des Felds „Infoblock“ (aus dem vorausgefüllten Link, z. B. "entry.123456789"). Leer: Mentor zeigt nur GitHub.
Feedback.FORM_URL = "https://docs.google.com/forms/d/e/1FAIpQLSfcNUWUXN-MdAI8t14Nvf9e949K8x4NzOGU659ZVoz_pIS9Cg/viewform"
Feedback.FORM_INFO_ENTRY = "entry.22048560"
-- Für alle mit GitHub-Konto
Feedback.ISSUES_URL = "https://github.com/DocCr0c/mentor-forever/issues/new/choose"

-- Prozentkodierung für den Teil hinter „=“ in einer Adresse (RFC 3986, ungeschützte Zeichen bleiben).
function Feedback.Encode(s)
  return (tostring(s or ""):gsub("[^%w%-%._~]", function(c) return ("%%%02X"):format(c:byte()) end))
end

local function guideLine()
  local g = ns.activeGuide
  if not g then return "-" end
  local src = g.source or g
  local kind = (ns.Guides.IsBuiltin and ns.Guides.IsBuiltin(src)) and "builtin" or "imported"
  local parts = { tostring(g.id or "?") }
  if src.updated then parts[#parts + 1] = tostring(src.updated) end
  parts[#parts + 1] = kind
  if g ~= src then parts[#parts + 1] = "from talent link" end
  return table.concat(parts, ", ")
end

-- Infoblock auf Englisch, damit ihn jeder lesen kann, der den Fehler bearbeitet.
function Feedback.Info()
  local version, build, _, toc
  if GetBuildInfo then version, build, _, toc = GetBuildInfo() end
  local lines = {
    "Mentor Forever " .. tostring(ns.VERSION or "?"),
    ("Game: %s (%s), Interface %s"):format(tostring(version or "?"), tostring(build or "?"), tostring(toc or "?")),
    ("Language: client %s, Mentor %s"):format(tostring(GetLocale and GetLocale() or "?"),
      tostring(ns.GetLanguage and ns.GetLanguage() or "?")),
    ("Character: %s, level %s, %s, %s"):format(tostring(Game.Class() or "?"), tostring(Game.Level() or "?"),
      tostring(Game.Race() or "?"), tostring(UnitFactionGroup and UnitFactionGroup("player") or "?")),
    "Guide: " .. guideLine(),
  }
  if ns.moduleProblem then lines[#lines + 1] = "Module problem: " .. tostring(ns.moduleProblem) end
  return table.concat(lines, "\n")
end

function Feedback.HasForm() return type(Feedback.FORM_URL) == "string" and Feedback.FORM_URL ~= "" end

-- Link zum Formular; mit Feldkennung gleich mit eingetragenem Infoblock. nil, solange kein Formular eingerichtet ist.
function Feedback.FormLink(info)
  if not Feedback.HasForm() then return nil end
  local entry = Feedback.FORM_INFO_ENTRY
  if type(entry) ~= "string" or entry == "" then return Feedback.FORM_URL end
  local sep = Feedback.FORM_URL:find("?", 1, true) and "&" or "?"
  return Feedback.FORM_URL .. sep .. "usp=pp_url&" .. entry .. "=" .. Feedback.Encode(info or Feedback.Info())
end

function Feedback.Prefilled()
  return Feedback.HasForm() and type(Feedback.FORM_INFO_ENTRY) == "string" and Feedback.FORM_INFO_ENTRY ~= ""
end
