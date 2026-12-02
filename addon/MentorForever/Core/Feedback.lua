-- Mentor Forever: feedback. The game cannot open links, so Mentor shows the addresses for copying,
-- plus an info block with the technical details needed to reproduce a bug.
-- The info block never names characters, realms or guilds.
local _, ns = ...
local Game = ns.Game

local Feedback = {}
ns.Feedback = Feedback

-- Form without sign-in (Google Forms). FORM_URL is the ".../viewform" address, FORM_INFO_ENTRY the ID
-- of the "Infoblock" field (from the prefilled link, e.g. "entry.123456789"). Empty: Mentor shows only GitHub.
Feedback.FORM_URL =
  "https://docs.google.com/forms/d/e/1FAIpQLSfcNUWUXN-MdAI8t14Nvf9e949K8x4NzOGU659ZVoz_pIS9Cg/viewform"
Feedback.FORM_INFO_ENTRY = "entry.22048560"
-- For everyone with a GitHub account
Feedback.ISSUES_URL = "https://github.com/DocCr0c/mentor-forever/issues/new/choose"

-- Percent-encoding for the part after "=" in an address (RFC 3986, unreserved characters are kept).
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
  parts[#parts + 1] = "edition " .. tostring(ns.Guides.Edition and ns.Guides.Edition(src) or 1)
  if src.game then parts[#parts + 1] = "game " .. tostring(src.game) end
  parts[#parts + 1] = kind
  -- g ~= src only says "race view"; guides made from a talent link carry the ID suffix "-link" (Core/TalentLink.lua).
  if type(src.id) == "string" and src.id:match("%-link$") then parts[#parts + 1] = "from talent link" end
  return table.concat(parts, ", ")
end

-- Info block in English, so anyone handling the bug can read it.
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

-- Link to the form; with a field ID the info block is filled in already. nil while no form is set up.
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
