-- Mentor Forever: 3D-Vorschau eines Tiers neben dem Guide-Fenster (Reiter „Zähmen“).
-- Technik: PlayerModel:SetCreature(npcID). Die Funktion steht in der API-Beschreibung des Forever-Clients
-- (FrameAPICharacterModelBase). Kennt der Client das Tier noch nicht, fragt ns.Data.NpcName es beim Server an;
-- bis das Modell geladen ist (oder wenn es gar nicht kommt), zeigt die Vorschau das Symbol der Tierfamilie.
-- Eigene Bilddateien gibt es bewusst nicht: das Bild kommt aus dem Spiel.
local _, ns = ...
local L = ns.L

local Preview = {}
ns.ModelPreview = Preview

local WIDTH, HEIGHT = 220, 250
local TURN = 0.6        -- Drehung in Bogenmaß je Sekunde
local RETRIES = 4       -- so oft nachfragen, wenn das Modell noch fehlt
local RETRY_DELAY = 0.4

local frame, current

local function hasModel()
  local ok, id = pcall(frame.model.GetModelFileID, frame.model)
  return ok and id ~= nil and id ~= 0
end

-- Das Modell bleibt sichtbar (nur durchsichtig), damit der Client es auch während des Wartens lädt.
local function showModel(loaded)
  frame.model:SetAlpha(loaded and 1 or 0)
  frame.icon:SetShown(not loaded)
  frame.wait:SetShown(not loaded)
end

local function load(npc, tries)
  if current ~= npc or not frame:IsShown() then return end
  ns.Data.NpcName(npc) -- fragt die Kreatur beim Server an, falls der Client sie noch nicht kennt
  pcall(frame.model.SetCreature, frame.model, npc)
  if hasModel() then showModel(true); return end
  if tries < RETRIES and C_Timer then
    C_Timer.After(RETRY_DELAY, function() load(npc, tries + 1) end)
  end
end

local function create()
  frame = CreateFrame("Frame", "MentorForeverModelPreview", UIParent, "TooltipBackdropTemplate")
  frame:SetSize(WIDTH, HEIGHT)
  frame:SetFrameStrata("TOOLTIP")
  frame:SetClampedToScreen(true)
  frame:Hide()

  frame.name = frame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
  frame.name:SetPoint("TOPLEFT", 10, -10)
  frame.name:SetPoint("TOPRIGHT", -10, -10)
  frame.name:SetJustifyH("CENTER")
  frame.name:SetWordWrap(true)

  frame.model = CreateFrame("PlayerModel", nil, frame)
  frame.model:SetPoint("TOPLEFT", 8, -30)
  frame.model:SetPoint("BOTTOMRIGHT", -8, 26)
  frame.model:SetScript("OnModelLoaded", function() if current then showModel(true) end end)
  frame.model:SetScript("OnUpdate", function(self, elapsed)
    self:SetFacing(((self:GetFacing() or 0) + TURN * elapsed) % (2 * math.pi))
  end)

  frame.icon = frame:CreateTexture(nil, "ARTWORK")
  frame.icon:SetSize(64, 64)
  frame.icon:SetPoint("CENTER", frame.model, "CENTER", 0, 0)
  frame.wait = frame:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
  frame.wait:SetPoint("TOP", frame.icon, "BOTTOM", 0, -6)
  frame.wait:SetWidth(WIDTH - 24)

  frame.place = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
  frame.place:SetPoint("BOTTOMLEFT", 10, 9)
  frame.place:SetPoint("BOTTOMRIGHT", -10, 9)
  frame.place:SetJustifyH("CENTER")
end

-- Zeigt die Vorschau neben owner (das Guide-Fenster): rechts davon, oder links, wenn rechts kein Platz ist.
-- e ist ein Zähm-Eintrag (npc, family, …), place ein fertiger Text für die Fußzeile.
function Preview.Show(owner, e, place)
  if type(e) ~= "table" or type(e.npc) ~= "number" then return end
  if not frame then create() end
  current = e.npc
  frame:ClearAllPoints()
  local right = owner and owner.GetRight and owner:GetRight()
  local screen = UIParent.GetWidth and UIParent:GetWidth()
  if right and screen and right + WIDTH + 8 > screen then
    frame:SetPoint("TOPRIGHT", owner, "TOPLEFT", -4, 0)
  else
    frame:SetPoint("TOPLEFT", owner, "TOPRIGHT", 4, 0)
  end
  frame.name:SetText(ns.MapPins.CreatureName(e))
  local _, icon = ns.MapPins.FamilyName(e.family)
  frame.icon:SetTexture(icon or ns.Media("icon", "zaehm-ort"))
  frame.wait:SetText(L.TAMING_PREVIEW_WAIT)
  frame.place:SetText(place or "")
  pcall(frame.model.ClearModel, frame.model)
  showModel(false)
  frame:Show()
  load(e.npc, 0)
end

function Preview.Hide()
  current = nil
  if frame then frame:Hide() end
end

function Preview.IsShown() return frame ~= nil and frame:IsShown() end
