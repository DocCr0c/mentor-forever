-- Mentor Forever: Knopf an der Minikarte. Linksklick Fenster, Rechtsklick Einstellungen, Ziehen verschiebt ihn.
local _, ns = ...
local L = ns.L

local Minimap_ = {}
ns.Minimap = Minimap_

local button

local function db()
  MentorForeverDB.minimap = MentorForeverDB.minimap or { angle = 200 }
  return MentorForeverDB.minimap
end

local function place()
  local a = math.rad(db().angle or 200)
  local r = (Minimap:GetWidth() / 2) + 6
  button:ClearAllPoints()
  button:SetPoint("CENTER", Minimap, "CENTER", math.cos(a) * r, math.sin(a) * r)
end

local function onUpdateDrag()
  local mx, my = Minimap:GetCenter()
  local cx, cy = GetCursorPosition()
  local s = Minimap:GetEffectiveScale()
  db().angle = math.deg(math.atan2(cy / s - my, cx / s - mx)) % 360
  place()
end

local function create()
  button = CreateFrame("Button", "MentorForeverMinimapButton", Minimap)
  button:SetSize(31, 31)
  button:SetFrameStrata("MEDIUM")
  button:SetFrameLevel(8)
  button:RegisterForClicks("LeftButtonUp", "RightButtonUp")
  button:RegisterForDrag("LeftButton")
  button:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")
  local icon = button:CreateTexture(nil, "BACKGROUND")
  icon:SetSize(20, 20)
  icon:SetPoint("CENTER", 0, 1)
  button.icon = icon
  local border = button:CreateTexture(nil, "OVERLAY")
  border:SetSize(53, 53)
  border:SetPoint("TOPLEFT")
  border:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
  button.count = button:CreateFontString(nil, "OVERLAY", "NumberFontNormalSmall")
  button.count:SetPoint("BOTTOMRIGHT", -2, 2)
  button:SetScript("OnClick", function(_, btn)
    if btn == "RightButton" then ns.Settings.Open() else ns.Window.Toggle() end
  end)
  button:SetScript("OnDragStart", function(self) self:SetScript("OnUpdate", onUpdateDrag) end)
  button:SetScript("OnDragStop", function(self) self:SetScript("OnUpdate", nil) end)
  button:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_LEFT")
    GameTooltip:SetText(L.WINDOW_TITLE, 1, 1, 1)
    local n = ns.Window.OpenCount()
    if n > 0 then GameTooltip:AddLine(L.MINIMAP_OPEN_COUNT:format(n), 1, 0.6, 0.2) end
    GameTooltip:AddLine(L.MINIMAP_LEFT, nil, nil, nil, true)
    GameTooltip:AddLine(L.MINIMAP_RIGHT, nil, nil, nil, true)
    GameTooltip:AddLine(L.MINIMAP_DRAG, nil, nil, nil, true)
    GameTooltip:Show()
  end)
  button:SetScript("OnLeave", GameTooltip_Hide)
end

function Minimap_.Update()
  if not Minimap then return end
  if not button then create() end
  if db().hide then button:Hide(); return end
  button.icon:SetTexture(ns.Media("icon", "minimap"))
  local n = ns.Window.OpenCount()
  button.count:SetText(n > 0 and tostring(n) or "")
  place()
  button:Show()
end
