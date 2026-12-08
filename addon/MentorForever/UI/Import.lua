-- Mentor Forever: import a guide. Paste text, check it, read the preview, apply it.
local _, ns = ...
local L = ns.L
local Util, Game, W = ns.Util, ns.Game, ns.Widgets

local Import = {}
ns.Import = Import

local frame, parsed

-- Turns a report message into text in the active language
local function messageText(e)
  local tmpl = L["IMPORT_ERR_" .. e.code]
  local args = {}
  for i, a in ipairs(e.args or {}) do args[i] = tostring(a) end
  local ok, text = pcall(string.format, tmpl, unpack(args))
  if not ok then text = tmpl end
  if e.line then return L.IMPORT_LINE:format(e.line, text) end
  return text
end
Import.Message = messageText

local function countOrder(g) return g.talentOrder and #g.talentOrder or 0 end

local function className(token)
  local names = LOCALIZED_CLASS_NAMES_MALE
  return (names and names[token]) or token
end

local function showResult(g, rep, extra)
  local lines = {}
  if g then
    lines[#lines + 1] = "|cff7fd17f" .. L.IMPORT_OK:format(Util.Text(g.title), className(g.class), countOrder(g),
      #(g.trainer or {}), #(g.macros or {})) .. "|r"
    for _, x in ipairs(extra or {}) do lines[#lines + 1] = x end
    local stamp = ns.Guides.StampText(g)
    if stamp then lines[#lines + 1] = stamp end
    local old = MentorForeverDB and MentorForeverDB.guides and MentorForeverDB.guides[g.id]
    if old then
      -- A different edition never replaces anything (Guides.Store); say what happens to which one.
      local eNew, eOld = ns.Guides.Edition(g), ns.Guides.Edition(old)
      if eNew == eOld then lines[#lines + 1] = L.IMPORT_REPLACES
      elseif eNew > eOld then lines[#lines + 1] = L.IMPORT_KEEPS_EDITION:format(eOld)
      else lines[#lines + 1] = "|cffff9020" .. L.IMPORT_OLDER_EDITION:format(eNew, eOld) .. "|r" end
    end
    -- Same ID as a built-in guide: say which one applies afterwards.
    local builtin = ns.Guides.Builtin(g.id)
    if builtin then
      local date = ns.Guides.FormatDate(builtin.updated)
      if ns.Guides.ImportNewer(g, builtin) then
        lines[#lines + 1] = "|cffffd100" .. L.IMPORT_REPLACES_BUILTIN:format(date) .. "|r"
      else lines[#lines + 1] = "|cffff9020" .. L.IMPORT_OLDER_THAN_BUILTIN:format(date) .. "|r" end
    end
  end
  if #rep.errors > 0 then
    lines[#lines + 1] = "|cffff6060" .. L.IMPORT_ERRORS:format(#rep.errors) .. "|r"
    for i, e in ipairs(rep.errors) do
      if i > 30 then lines[#lines + 1] = "…"; break end
      lines[#lines + 1] = "• " .. messageText(e)
    end
  end
  if #rep.warnings > 0 then
    lines[#lines + 1] = "|cffffd100" .. L.IMPORT_WARNINGS:format(#rep.warnings) .. "|r"
    for i, e in ipairs(rep.warnings) do
      if i > 20 then lines[#lines + 1] = "…"; break end
      lines[#lines + 1] = "• " .. messageText(e)
    end
  end
  frame.result:SetText(table.concat(lines, "\n"))
  frame.resultScroll:SetVerticalScroll(0)
  if g and #rep.errors == 0 then frame.apply:Enable() else frame.apply:Disable() end
end

local function gameCheck(g, rep)
  return ns.Format.CheckGame(g, {
    SpellExists = Game.SpellExists,
    ItemExists = Game.ItemExists,
    PlayerClass = Game.Class,
    TalentByName = function(t) return Game.TalentNode(t, g.class) end,
  }, rep)
end

-- Talent link from talentsforever.com: replaces the talent part of this class's guide.
local function checkLink(text)
  local parts = ns.TalentLink.Split(text)
  local base = parts and ns.Guides.Active(parts.class, true) or nil
  if base and base.source then base = base.source end
  local g, info = ns.TalentLink.Import(text, base)
  if not g then
    parsed = nil
    showResult(nil, { errors = { { code = "link_" .. tostring(info) } }, warnings = {} })
    return
  end
  local rep = gameCheck(g, ns.Format.Validate(g))
  if #rep.errors > 0 then g = nil end
  parsed = g
  local p = info.points
  local extra = { L.LINK_POINTS:format(p[1], p[2], p[3]) }
  if info.guessed then extra[#extra + 1] = "|cffffd100" .. L.LINK_ORDER_GUESSED .. "|r"
  elseif info.partial then extra[#extra + 1] = "|cffffd100" .. L.LINK_ORDER_PARTIAL .. "|r" end
  extra[#extra + 1] = info.base and L.LINK_BASE:format(Util.Text(info.base.title)) or L.LINK_NO_BASE
  showResult(g, rep, extra)
end
Import.CheckLink = checkLink

local function check()
  parsed = nil
  local text = frame.box:GetText()
  if ns.TalentLink and ns.TalentLink.IsLink(text) and not text:find(ns.Format.HEADER, 1, true) then
    return checkLink(text)
  end
  local g, rep = ns.Format.Parse(text)
  if g then
    rep = gameCheck(g, rep)
    if #rep.errors > 0 then g = nil end
  end
  parsed = g
  showResult(g, rep)
end

local function apply()
  if not parsed then return end
  local ok = ns.Guides.Store(parsed)
  if ok then
    if parsed.class == Game.Class() then
      ns.Guides.SetActive(parsed.id, ns.Guides.Edition(parsed)); ns.SelectGuide()
    end
    Util.Print(L.IMPORT_SAVED, Util.Text(parsed.title))
    frame:Hide()
    if ns.Settings then ns.Settings.Refresh() end
  end
end

local function create()
  frame = CreateFrame("Frame", "MentorForeverImportFrame", UIParent, "BasicFrameTemplateWithInset")
  frame:SetSize(600, 520)
  frame:SetPoint("CENTER")
  frame:SetFrameStrata("DIALOG")
  frame:SetMovable(true)
  frame:SetClampedToScreen(true)
  frame:EnableMouse(true)
  frame:RegisterForDrag("LeftButton")
  frame:SetScript("OnDragStart", frame.StartMoving)
  frame:SetScript("OnDragStop", frame.StopMovingOrSizing)
  tinsert(UISpecialFrames, "MentorForeverImportFrame")
  frame.title = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
  frame.title:SetPoint("TOP", 0, -5)
  frame.hint = frame:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
  frame.hint:SetPoint("TOPLEFT", 14, -32)
  frame.hint:SetPoint("RIGHT", -14, 0)
  frame.hint:SetJustifyH("LEFT")

  frame.box = W.TextBox(frame, false)
  frame.box:SetPoint("TOPLEFT", 14, -54)
  frame.box:SetPoint("RIGHT", -32, 0)
  frame.box:SetHeight(220)
  frame.box.edit:SetScript("OnTextChanged", function(_, user) if user then frame.apply:Disable(); parsed = nil end end)

  frame.resultScroll = CreateFrame("ScrollFrame", nil, frame, "UIPanelScrollFrameTemplate")
  frame.resultScroll:SetPoint("TOPLEFT", frame.box, "BOTTOMLEFT", 0, -12)
  frame.resultScroll:SetPoint("BOTTOMRIGHT", -32, 44)
  local holder = CreateFrame("Frame", nil, frame.resultScroll)
  holder:SetSize(500, 10)
  frame.resultScroll:SetScrollChild(holder)
  frame.result = holder:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
  frame.result:SetPoint("TOPLEFT")
  frame.result:SetJustifyH("LEFT")
  frame.result:SetWordWrap(true)
  frame.resultScroll:SetScript("OnSizeChanged", function(_, w)
    frame.result:SetWidth(w - 4); holder:SetWidth(w - 4)
    holder:SetHeight(frame.result:GetStringHeight() + 4)
  end)
  hooksecurefunc(frame.result, "SetText", function() holder:SetHeight(frame.result:GetStringHeight() + 4) end)

  frame.check = W.Button(frame, "", 110, 200)
  frame.check:SetPoint("BOTTOMLEFT", 12, 12)
  frame.check:SetScript("OnClick", check)
  frame.clear = W.Button(frame, "", 90, 170)
  frame.clear:SetPoint("LEFT", frame.check, "RIGHT", 6, 0)
  frame.clear:SetScript("OnClick", function()
    frame.box:SetText(""); frame.result:SetText(""); frame.apply:Disable(); parsed = nil
  end)
  frame.apply = W.Button(frame, "", 130, 220)
  frame.apply:SetPoint("BOTTOMRIGHT", -12, 12)
  frame.apply:SetScript("OnClick", apply)
  frame.apply:Disable()
end

local function labels()
  frame.title:SetText(L.IMPORT_TITLE)
  frame.hint:SetText(L.IMPORT_HINT .. " " .. L.IMPORT_HINT_LINK)
  frame.check:SetText(L.IMPORT_CHECK)
  frame.clear:SetText(L.IMPORT_CLEAR)
  frame.apply:SetText(L.IMPORT_APPLY)
end

-- After a language change: an open import window shows labels and the check result in the new language.
function Import.Refresh()
  if not (frame and frame:IsShown()) then return end
  labels()
  local shown = frame.result:GetText()
  if shown and shown ~= "" then check() end
end

function Import.Open(text)
  if not frame then create() end
  labels()
  if text then frame.box:SetText(text) end
  frame:Show()
  frame.box.edit:SetFocus()
end
