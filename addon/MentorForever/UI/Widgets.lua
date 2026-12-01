-- Mentor Forever: wiederverwendbare Bausteine der Oberfläche.
local _, ns = ...
local W = {}
ns.Widgets = W

-- Einfacher Knopf im Spielstil. Der Knopf passt sich seinem Text an, damit lange Übersetzungen nicht
-- über den Rand ragen: erst breiter (von width bis maxWidth), dann kleinere Schrift, zuletzt gekürzt mit „…“.
-- Ohne maxWidth bleibt die Breite fest. Die Breite gilt nach jedem SetText (b:GetWidth()).
local FIT_PAD = 20 -- Platz für die Knopfenden links und rechts

local function textWidth(fs)
  if fs.GetUnboundedStringWidth then return fs:GetUnboundedStringWidth() or 0 end
  return fs:GetStringWidth() or 0
end

local function setFonts(b, small)
  b:SetNormalFontObject(small and GameFontNormalSmall or GameFontNormal)
  b:SetHighlightFontObject(small and GameFontHighlightSmall or GameFontHighlight)
  b:SetDisabledFontObject(small and GameFontDisableSmall or GameFontDisable)
end

function W.FitButton(b)
  local fs = b.GetFontString and b:GetFontString()
  if not fs then return end
  setFonts(b, false)
  fs:ClearAllPoints()
  fs:SetPoint("CENTER")
  fs:SetWidth(0)
  local w = textWidth(fs)
  local width = math.max(b.minWidth, math.min(b.maxWidth, math.ceil(w + FIT_PAD)))
  b:SetWidth(width)
  if w + FIT_PAD > width then
    setFonts(b, true)
    if textWidth(fs) + FIT_PAD > width then
      fs:SetWordWrap(false)
      fs:SetWidth(width - FIT_PAD)
    end
  end
end

function W.Button(parent, text, width, maxWidth)
  local b = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
  b.minWidth = width or 110
  b.maxWidth = math.max(b.minWidth, maxWidth or b.minWidth)
  b:SetSize(b.minWidth, 22)
  hooksecurefunc(b, "SetText", W.FitButton)
  b:SetText(text or "")
  return b
end

-- Mehrzeiliges Textfeld mit Bildlauf. readOnly: Text lässt sich markieren und kopieren, aber nicht ändern.
function W.TextBox(parent, readOnly)
  local scroll = CreateFrame("ScrollFrame", nil, parent, "UIPanelScrollFrameTemplate")
  local bg = scroll:CreateTexture(nil, "BACKGROUND")
  bg:SetPoint("TOPLEFT", -4, 4)
  bg:SetPoint("BOTTOMRIGHT", 4, -4)
  bg:SetColorTexture(0, 0, 0, 0.45)
  local edit = CreateFrame("EditBox", nil, scroll)
  edit:SetMultiLine(true)
  edit:SetAutoFocus(false)
  edit:SetFontObject(ChatFontNormal)
  edit:SetMaxLetters(0)
  edit:SetWidth(400)
  edit:SetScript("OnEscapePressed", edit.ClearFocus)
  scroll:SetScrollChild(edit)
  scroll:SetScript("OnSizeChanged", function(self, w) edit:SetWidth(math.max(50, w - 4)) end)
  scroll:EnableMouse(true)
  scroll:SetScript("OnMouseDown", function() edit:SetFocus() end)
  if readOnly then
    edit:SetScript("OnTextChanged", function(self, user)
      if user and self.fixedText then self:SetText(self.fixedText); self:HighlightText() end
    end)
    edit:SetScript("OnEditFocusGained", function(self) self:HighlightText() end)
  end
  function scroll:SetText(t)
    edit.fixedText = readOnly and t or nil
    edit:SetText(t or "")
    edit:SetCursorPosition(0)
  end
  function scroll:GetText() return edit:GetText() end
  function scroll:SelectAll() edit:SetFocus(); edit:HighlightText() end
  scroll.edit = edit
  return scroll
end

-- Einzeiliges Feld für einen Link: lässt sich markieren und kopieren, aber nicht ändern.
-- Beim Anklicken ist der ganze Link markiert, damit Strg+C reicht.
function W.LinkBox(parent)
  local edit = CreateFrame("EditBox", nil, parent, "InputBoxTemplate")
  edit:SetAutoFocus(false)
  edit:SetHeight(22)
  edit:SetMaxLetters(0)
  edit:SetFontObject(ChatFontNormal)
  edit:SetScript("OnEscapePressed", edit.ClearFocus)
  edit:SetScript("OnEnterPressed", edit.ClearFocus)
  edit:SetScript("OnTextChanged", function(self, user)
    if user and self.fixedText then self:SetText(self.fixedText); self:HighlightText() end
  end)
  edit:SetScript("OnEditFocusGained", function(self) self:HighlightText() end)
  edit:SetScript("OnEditFocusLost", function(self) self:HighlightText(0, 0) end)
  function edit:SetLink(t)
    self.fixedText = t or ""
    self:SetText(self.fixedText)
    self:SetCursorPosition(0)
  end
  function edit:SelectAll() self:SetFocus(); self:HighlightText() end
  return edit
end

-- Fenster zum Kopieren eines Textes (Export, Talent-Auslese, Fehlersuche)
local copy
function W.ShowCopy(title, text)
  if not copy then
    copy = CreateFrame("Frame", "MentorForeverCopyFrame", UIParent, "BasicFrameTemplateWithInset")
    copy:SetSize(560, 420)
    copy:SetPoint("CENTER")
    copy:SetFrameStrata("DIALOG")
    copy:SetMovable(true)
    copy:EnableMouse(true)
    copy:RegisterForDrag("LeftButton")
    copy:SetScript("OnDragStart", copy.StartMoving)
    copy:SetScript("OnDragStop", copy.StopMovingOrSizing)
    copy:SetClampedToScreen(true)
    copy.title = copy:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    copy.title:SetPoint("TOP", 0, -5)
    copy.hint = copy:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    copy.hint:SetPoint("TOPLEFT", 14, -32)
    copy.box = W.TextBox(copy, true)
    copy.box:SetPoint("TOPLEFT", 14, -52)
    copy.box:SetPoint("BOTTOMRIGHT", -32, 40)
    copy.close = W.Button(copy, ns.L.CLOSE, 100, 180)
    copy.close:SetPoint("BOTTOMRIGHT", -12, 10)
    copy.close:SetScript("OnClick", function() copy:Hide() end)
    tinsert(UISpecialFrames, "MentorForeverCopyFrame")
  end
  copy.title:SetText(title or ns.L.COPY_TITLE)
  copy.hint:SetText(ns.L.COPY_HINT)
  copy.close:SetText(ns.L.CLOSE)
  copy.box:SetText(text or "")
  copy:Show()
  copy.box:SelectAll()
end

-- Tooltip-Helfer
function W.Tooltip(frame, lines)
  frame:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    local l = type(lines) == "function" and lines(self) or lines
    for i, line in ipairs(l or {}) do
      if i == 1 then GameTooltip:SetText(line, 1, 1, 1, 1, true) else GameTooltip:AddLine(line, nil, nil, nil, true) end
    end
    GameTooltip:Show()
  end)
  frame:SetScript("OnLeave", GameTooltip_Hide)
end
