-- Mentor Forever: minimap button and the entry in the game's AddOn menu at the minimap (AddonCompartmentFrame).
-- Left click opens the window, right click the settings, dragging moves the button. The button follows round
-- and square minimaps (GetMinimapShape, which minimap addons provide); the menu entry stays when it is hidden.
local _, ns = ...
local L = ns.L

local Minimap_ = {}
ns.Minimap = Minimap_

local button

local function db()
  MentorForeverDB.minimap = MentorForeverDB.minimap or { angle = 200 }
  return MentorForeverDB.minimap
end

-- Which quarters of the minimap are round, per shape from GetMinimapShape(). Quarters: TL, TR, BL, BR.
local ROUND = { TL = true, TR = true, BL = true, BR = true }
local SHAPES = {
  ROUND = ROUND,
  SQUARE = {},
  ["CORNER-TOPLEFT"] = { TL = true }, ["CORNER-TOPRIGHT"] = { TR = true },
  ["CORNER-BOTTOMLEFT"] = { BL = true }, ["CORNER-BOTTOMRIGHT"] = { BR = true },
  ["SIDE-LEFT"] = { TL = true, BL = true }, ["SIDE-RIGHT"] = { TR = true, BR = true },
  ["SIDE-TOP"] = { TL = true, TR = true }, ["SIDE-BOTTOM"] = { BL = true, BR = true },
  ["TRICORNER-TOPLEFT"] = { TL = true, TR = true, BL = true },
  ["TRICORNER-TOPRIGHT"] = { TL = true, TR = true, BR = true },
  ["TRICORNER-BOTTOMLEFT"] = { TL = true, BL = true, BR = true },
  ["TRICORNER-BOTTOMRIGHT"] = { TR = true, BL = true, BR = true },
}

-- Offset of the button from the minimap's centre for an angle in degrees. On a round quarter it sits on the
-- circle; on a square quarter it slides along the edge, so it never floats beside a square minimap.
function Minimap_.Offset(angle, w, h, shape)
  local a = math.rad(angle or 200)
  local cx, cy = math.cos(a), math.sin(a)
  local quarter = (cy > 0 and "T" or "B") .. (cx < 0 and "L" or "R")
  local rw, rh = w / 2 + 6, h / 2 + 6
  if (SHAPES[shape] or ROUND)[quarter] then return cx * rw, cy * rh end
  local m = math.max(math.abs(cx), math.abs(cy))
  return cx / m * rw, cy / m * rh
end

local function place()
  local shape = GetMinimapShape and GetMinimapShape() or "ROUND"
  local x, y = Minimap_.Offset(db().angle, Minimap:GetWidth(), Minimap:GetHeight(), shape)
  button:ClearAllPoints()
  button:SetPoint("CENTER", Minimap, "CENTER", x, y)
end

-- Tooltip of the button and of the menu entry; only the button can be dragged.
local function showTooltip(owner, draggable)
  GameTooltip:SetOwner(owner, "ANCHOR_LEFT")
  GameTooltip:SetText(L.WINDOW_TITLE, 1, 1, 1)
  local n = ns.Window.OpenCount()
  if n > 0 then GameTooltip:AddLine(L.MINIMAP_OPEN_COUNT:format(n), 1, 0.6, 0.2) end
  GameTooltip:AddLine(L.MINIMAP_LEFT, nil, nil, nil, true)
  GameTooltip:AddLine(L.MINIMAP_RIGHT, nil, nil, nil, true)
  if draggable then GameTooltip:AddLine(L.MINIMAP_DRAG, nil, nil, nil, true) end
  GameTooltip:Show()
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
  button:SetScript("OnEnter", function(self) showTooltip(self, true) end)
  button:SetScript("OnLeave", GameTooltip_Hide)
end

-- Entry in the AddOn menu at the minimap. Registered once; the menu shows it even if the button is hidden.
local registered
function Minimap_.RegisterCompartment()
  if registered or not (AddonCompartmentFrame and AddonCompartmentFrame.RegisterAddon) then return registered end
  registered = true
  AddonCompartmentFrame:RegisterAddon({
    text = L.WINDOW_TITLE,
    icon = ns.Media("icon", "minimap"),
    notCheckable = true,
    func = function(_, input)
      if input and input.buttonName == "RightButton" then ns.Settings.Open() else ns.Window.Toggle() end
    end,
    funcOnEnter = function(owner) showTooltip(owner, false) end,
    funcOnLeave = function() GameTooltip:Hide() end,
  })
  return true
end

function Minimap_.Update()
  Minimap_.RegisterCompartment()
  if not Minimap then return end
  if not button then create() end
  if db().hide then button:Hide(); return end
  button.icon:SetTexture(ns.Media("icon", "minimap"))
  local n = ns.Window.OpenCount()
  button.count:SetText(n > 0 and tostring(n) or "")
  place()
  button:Show()
end
