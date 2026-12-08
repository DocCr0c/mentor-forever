-- Mentor Forever: reusable UI building blocks.
local _, ns = ...
local W = {}
ns.Widgets = W

-- Simple game-style button. It adapts to its text so long translations do not
-- overflow: first wider (from width up to maxWidth), then a smaller font, finally truncated with "…".
-- Without maxWidth the width stays fixed. The width is valid after each SetText (b:GetWidth()).
local FIT_PAD = 20 -- room for the button ends on the left and right

local function textWidth(fs)
  if fs.GetUnboundedStringWidth then return fs:GetUnboundedStringWidth() or 0 end
  return fs:GetStringWidth() or 0
end

-- Highlight font = the normal font in white. With GameFontHighlight, the selected window tab (LockHighlight) showed
-- a smaller label sitting higher than the other tabs in the Forever client (play test 1.10.1). A copy of the normal
-- font keeps size and position and only changes the colour.
local whiteFonts = {}
local function whiteCopy(base, name)
  if whiteFonts[name] == nil then
    local f = CreateFont and base and CreateFont(name)
    if f then
      f:SetFontObject(base)
      f:SetTextColor(1, 1, 1)
    end
    whiteFonts[name] = f or false
  end
  return whiteFonts[name] or nil
end

local function setFonts(b, small)
  local normal = small and GameFontNormalSmall or GameFontNormal
  b:SetNormalFontObject(normal)
  b:SetHighlightFontObject(whiteCopy(normal, small and "MentorForeverButtonFontWhiteSmall"
    or "MentorForeverButtonFontWhite") or (small and GameFontHighlightSmall or GameFontHighlight))
  b:SetDisabledFontObject(small and GameFontDisableSmall or GameFontDisable)
end

-- b.smallFont = true: always the small font (a row of buttons that should look alike, see the window tabs).
function W.FitButton(b)
  local fs = b.GetFontString and b:GetFontString()
  if not fs then return end
  local small = b.smallFont == true
  setFonts(b, small)
  fs:ClearAllPoints()
  fs:SetPoint("CENTER")
  fs:SetWidth(0)
  local w = textWidth(fs)
  local width = math.max(b.minWidth, math.min(b.maxWidth, math.ceil(w + FIT_PAD)))
  b:SetWidth(width)
  if not small and w + FIT_PAD > width then
    setFonts(b, true)
    small = true
  end
  if small and textWidth(fs) + FIT_PAD > width then
    fs:SetWordWrap(false)
    fs:SetWidth(width - FIT_PAD)
  end
end

-- Width a button needs for its text in the normal font (to give a row of buttons one common width).
function W.NeededWidth(b)
  local fs = b.GetFontString and b:GetFontString()
  if not fs then return 0 end
  setFonts(b, false)
  fs:SetWidth(0)
  return math.ceil(textWidth(fs) + FIT_PAD)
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

-- Multi-line scrolling text box. readOnly: the text can be selected and copied, but not changed.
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

-- Single-line field for a link: can be selected and copied, but not changed.
-- Clicking it selects the whole link, so Ctrl+C is enough.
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

-- Window for copying a text (export, talent readout, debugging)
local copy
-- option (optional): a checkbox below the text, { label = text, on = bool, toggle = function(on) -> new text }.
-- rebuild (optional): function that opens the window again with fresh texts, used after a language change.
function W.ShowCopy(title, text, option, rebuild)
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
    copy.option = CreateFrame("CheckButton", nil, copy, "UICheckButtonTemplate")
    copy.option:SetSize(24, 24)
    copy.option:SetPoint("BOTTOMLEFT", 10, 8)
    copy.option.label = copy.option.text or copy.option.Text
      or copy.option:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    copy.option.label:ClearAllPoints()
    copy.option.label:SetPoint("LEFT", copy.option, "RIGHT", 2, 0)
    copy.option:SetScript("OnClick", function(self)
      local opt = copy.current
      if not opt then return end
      opt.on = self:GetChecked() and true or false
      copy.box:SetText(opt.toggle(opt.on) or "")
      copy.box:SelectAll()
    end)
    tinsert(UISpecialFrames, "MentorForeverCopyFrame")
  end
  copy.current = option
  copy.rebuild = rebuild
  copy.option:SetShown(option ~= nil)
  if option then
    copy.option.label:SetText(option.label)
    copy.option:SetChecked(option.on == true)
  end
  copy.title:SetText(title or ns.L.COPY_TITLE)
  copy.hint:SetText(ns.L.COPY_HINT)
  copy.close:SetText(ns.L.CLOSE)
  copy.box:SetText(text or "")
  copy:Show()
  copy.box:SelectAll()
end

-- After a language change: an open copy window shows its texts in the new language.
function W.RefreshCopy()
  if not (copy and copy:IsShown()) then return end
  if copy.rebuild then return copy.rebuild() end
  copy.hint:SetText(ns.L.COPY_HINT)
  copy.close:SetText(ns.L.CLOSE)
end

-- Tooltip helpers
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
