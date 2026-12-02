-- Mentor Forever: 3D preview of a creature next to the guide window (e.g. the hunter module's "Taming" tab).
-- Uses PlayerModel:SetCreature(npcID), which is in the API documentation of the Forever client
-- (FrameAPICharacterModelBase). If the client does not know the beast yet, ns.Data.NpcName asks the server;
-- until the model has loaded (or if it never arrives), the preview shows the beast family's icon.
-- No image files of our own on purpose: the picture comes from the game.
local _, ns = ...
local L = ns.L

local Preview = {}
ns.ModelPreview = Preview

local WIDTH, HEIGHT = 220, 250
local TURN = 0.6        -- rotation in radians per second
local RETRIES = 4       -- how often to ask again while the model is still missing
local RETRY_DELAY = 0.4

local frame, current

local function hasModel()
  local ok, id = pcall(frame.model.GetModelFileID, frame.model)
  return ok and id ~= nil and id ~= 0
end

-- The model stays shown (just transparent) so the client keeps loading it while we wait.
local function showModel(loaded)
  frame.model:SetAlpha(loaded and 1 or 0)
  frame.icon:SetShown(not loaded)
  frame.wait:SetShown(not loaded)
end

local function load(npc, tries)
  if current ~= npc or not frame:IsShown() then return end
  ns.Data.NpcName(npc) -- asks the server for the creature in case the client does not know it yet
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

-- Shows the preview next to owner (the guide window): to its right, or to its left if there is no room on the right.
-- e is any table with the creature's npc ID; place, name and icon are finished values from the caller
-- (footer text, title, fallback icon while the model loads).
function Preview.Show(owner, e, place, name, icon)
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
  frame.name:SetText(name or ns.Data.NpcName(e.npc) or ("#" .. e.npc))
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
