-- Mentor Forever: the "Feedback" window. Shows the link to the form (no sign-in), the link to GitHub and the
-- info block, all selectable for copying, because the game cannot open links. Nothing here is blocked in combat.
local _, ns = ...
local L = ns.L
local W = ns.Widgets

local FeedbackUI = {}
ns.FeedbackUI = FeedbackUI

local frame

local function showCopyHint() frame.copyHint:SetText(L.SETTINGS_PROMPT_COPY_HINT) end
local function clearCopyHint() frame.copyHint:SetText("") end

local function label(anchor, gap)
  local fs = frame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
  fs:SetPoint("TOPLEFT", anchor, "BOTTOMLEFT", 0, -(gap or 12))
  fs:SetPoint("RIGHT", frame, "RIGHT", -14, 0)
  fs:SetJustifyH("LEFT")
  return fs
end

-- Link field with a "Select all" button to its right
local function linkRow(anchor)
  local box = W.LinkBox(frame)
  box:SetPoint("TOPLEFT", anchor, "BOTTOMLEFT", 6, -4)
  local sel = W.Button(frame, "", 110, 170)
  sel:SetPoint("TOPRIGHT", anchor, "BOTTOMRIGHT", 0, -4)
  box:SetPoint("RIGHT", sel, "LEFT", -10, 0)
  sel:SetScript("OnClick", function() box:SelectAll(); showCopyHint() end)
  box:HookScript("OnEditFocusLost", clearCopyHint)
  return box, sel
end

local function create()
  frame = CreateFrame("Frame", "MentorForeverFeedbackFrame", UIParent, "BasicFrameTemplateWithInset")
  frame:SetSize(560, 450)
  frame:SetPoint("CENTER")
  frame:SetFrameStrata("DIALOG")
  frame:SetMovable(true)
  frame:SetClampedToScreen(true)
  frame:EnableMouse(true)
  frame:RegisterForDrag("LeftButton")
  frame:SetScript("OnDragStart", frame.StartMoving)
  frame:SetScript("OnDragStop", frame.StopMovingOrSizing)
  tinsert(UISpecialFrames, "MentorForeverFeedbackFrame")

  frame.title = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
  frame.title:SetPoint("TOP", 0, -5)
  frame.intro = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
  frame.intro:SetPoint("TOPLEFT", 14, -34)
  frame.intro:SetPoint("RIGHT", -14, 0)
  frame.intro:SetJustifyH("LEFT")
  frame.intro:SetWordWrap(true)

  -- Form
  frame.formLabel = label(frame.intro, 14)
  frame.formBox, frame.formSelect = linkRow(frame.formLabel)
  frame.formMissing = frame:CreateFontString(nil, "OVERLAY", "GameFontDisable")
  frame.formMissing:SetPoint("TOPLEFT", frame.formLabel, "BOTTOMLEFT", 0, -8)
  frame.formMissing:SetPoint("RIGHT", -14, 0)
  frame.formMissing:SetJustifyH("LEFT")

  -- GitHub
  frame.ghLabel = label(frame.formLabel, 40)
  frame.ghBox, frame.ghSelect = linkRow(frame.ghLabel)

  -- Info block
  frame.infoLabel = label(frame.ghLabel, 40)
  frame.infoNote = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
  frame.infoNote:SetPoint("TOPLEFT", frame.infoLabel, "BOTTOMLEFT", 0, -4)
  frame.infoNote:SetPoint("RIGHT", -14, 0)
  frame.infoNote:SetJustifyH("LEFT")
  frame.infoNote:SetWordWrap(true)
  frame.info = W.TextBox(frame, true)
  frame.info:SetPoint("TOPLEFT", frame.infoNote, "BOTTOMLEFT", 4, -8)
  frame.info:SetPoint("BOTTOMRIGHT", -32, 44)
  frame.info.edit:HookScript("OnEditFocusLost", clearCopyHint)

  frame.infoSelect = W.Button(frame, "", 110, 170)
  frame.infoSelect:SetPoint("BOTTOMLEFT", 12, 12)
  frame.infoSelect:SetScript("OnClick", function() frame.info:SelectAll(); showCopyHint() end)
  frame.copyHint = frame:CreateFontString(nil, "OVERLAY", "GameFontGreen")
  frame.copyHint:SetPoint("LEFT", frame.infoSelect, "RIGHT", 10, 0)
  frame.close = W.Button(frame, "", 100, 180)
  frame.close:SetPoint("BOTTOMRIGHT", -12, 12)
  frame.close:SetScript("OnClick", function() frame:Hide() end)
  frame:SetScript("OnHide", clearCopyHint)
end

-- Set texts and links again (on opening and after a language change)
function FeedbackUI.Refresh()
  if not frame then return end
  local F = ns.Feedback
  local info = F.Info()
  local link = F.FormLink(info)
  frame.title:SetText(L.FEEDBACK_TITLE)
  frame.intro:SetText(L.FEEDBACK_INTRO)
  frame.formLabel:SetText(L.FEEDBACK_FORM)
  frame.formBox:SetShown(link ~= nil)
  frame.formSelect:SetShown(link ~= nil)
  frame.formMissing:SetShown(link == nil)
  frame.formMissing:SetText(L.FEEDBACK_FORM_MISSING)
  if link then frame.formBox:SetLink(link) end
  frame.ghLabel:SetText(L.FEEDBACK_GITHUB)
  frame.ghBox:SetLink(F.ISSUES_URL)
  frame.infoLabel:SetText(L.FEEDBACK_INFO)
  frame.infoNote:SetText(F.Prefilled() and L.FEEDBACK_INFO_IN_LINK or L.FEEDBACK_INFO_PASTE)
  frame.info:SetText(info)
  for _, b in ipairs({ frame.formSelect, frame.ghSelect, frame.infoSelect }) do b:SetText(L.SETTINGS_PROMPT_SELECT) end
  frame.close:SetText(L.CLOSE)
end

function FeedbackUI.Open()
  if not frame then create() end
  frame:Show()
  FeedbackUI.Refresh()
end

function FeedbackUI.Toggle()
  if frame and frame:IsShown() then frame:Hide() else FeedbackUI.Open() end
end

function FeedbackUI.IsShown() return frame and frame:IsShown() or false end
