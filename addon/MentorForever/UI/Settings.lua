-- Mentor Forever: settings in the game menu (Options › AddOns › Mentor Forever).
-- Language, choose/delete/export guides, import, minimap button, feedback and the guide with AI prompt.
local _, ns = ...
local L = ns.L
local Util, Game, W = ns.Util, ns.Game, ns.Widgets

local Settings_ = {}
ns.Settings = Settings_

local panel, inner, category
local guideRows = {}

local FALLBACK_LANGS = { { code = "auto" }, { code = "deDE", name = "Deutsch" }, { code = "enUS", name = "English" } }

local function languages()
  local list = {}
  local src = ns.GetLanguages and ns.GetLanguages()
  if type(src) == "table" then
    for k, v in pairs(src) do
      if type(v) == "table" and v.code then list[#list + 1] = { code = v.code, name = v.name or v.code }
      elseif type(k) == "string" then list[#list + 1] = { code = k, name = tostring(v) }
      elseif type(v) == "string" then list[#list + 1] = { code = v, name = v } end
    end
    table.sort(list, function(a, b) return a.code < b.code end)
    if list[1] == nil or list[1].code ~= "auto" then
      local hasAuto = false
      for _, l in ipairs(list) do if l.code == "auto" then hasAuto = true end end
      if not hasAuto then table.insert(list, 1, { code = "auto" }) end
    end
  else
    list = FALLBACK_LANGS
  end
  return list
end

local function currentSetting()
  if ns.GetLanguageSetting then return ns.GetLanguageSetting() end
  return MentorForeverDB and MentorForeverDB.language or "auto"
end

local function setLanguage(code)
  if MentorForeverDB then MentorForeverDB.language = code end
  if ns.SetLanguage then ns.SetLanguage(code) end
  Settings_.Refresh()
  if ns.Window then ns.Window.Refresh(true) end
  if ns.FeedbackUI then ns.FeedbackUI.Refresh() end
end

local function header(text, anchor, gap)
  local fs = inner:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
  fs:SetPoint("TOPLEFT", anchor, "BOTTOMLEFT", 0, -(gap or 18))
  fs:SetText(text)
  return fs
end

local function checkbox(label, anchor, get, set)
  local cb = CreateFrame("CheckButton", nil, inner, "UICheckButtonTemplate")
  cb:SetPoint("TOPLEFT", anchor, "BOTTOMLEFT", -2, -6)
  cb.text = cb.text or cb.Text or cb:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
  cb.text:ClearAllPoints()
  cb.text:SetPoint("LEFT", cb, "RIGHT", 2, 0)
  cb.label = label
  cb:SetScript("OnShow", function(self) self:SetChecked(get()) end)
  cb:SetScript("OnClick", function(self) set(self:GetChecked() and true or false) end)
  return cb
end

local function create()
  panel = CreateFrame("Frame")
  panel.name = "Mentor Forever"
  local scroll = CreateFrame("ScrollFrame", nil, panel, "UIPanelScrollFrameTemplate")
  scroll:SetPoint("TOPLEFT", 4, -4)
  scroll:SetPoint("BOTTOMRIGHT", -28, 4)
  inner = CreateFrame("Frame", nil, scroll)
  inner:SetSize(600, 1160)
  scroll:SetScrollChild(inner)
  scroll:SetScript("OnSizeChanged", function(_, w) inner:SetWidth(w) end)

  local title = inner:CreateFontString(nil, "OVERLAY", "GameFontNormalHuge")
  title:SetPoint("TOPLEFT", 12, -10)
  panel.title = title
  local logo = inner:CreateTexture(nil, "OVERLAY")
  logo:SetSize(32, 32)
  logo:SetPoint("LEFT", title, "RIGHT", 8, 0)
  panel.logo = logo
  -- Feedback (UI/Feedback.lua)
  panel.feedback = W.Button(inner, "", 110, 220)
  panel.feedback:SetPoint("TOPRIGHT", inner, "TOPRIGHT", -16, -12)
  panel.feedback:SetScript("OnClick", function() ns.FeedbackUI.Open() end)
  W.Tooltip(panel.feedback, function() return { L.FEEDBACK_BUTTON, L.FEEDBACK_TOOLTIP } end)

  -- Language
  panel.langHeader = header("", title, 16)
  panel.langButtons = {}

  -- Toggles
  panel.minimap = checkbox("SETTINGS_MINIMAP", panel.langHeader,
    function() return not (MentorForeverDB.minimap and MentorForeverDB.minimap.hide) end,
    function(v) MentorForeverDB.minimap = MentorForeverDB.minimap or {}; MentorForeverDB.minimap.hide = not v;
      if ns.Minimap then ns.Minimap.Update() end end)
  panel.minimap:ClearAllPoints()
  panel.minimap:SetPoint("TOPLEFT", panel.langHeader, "BOTTOMLEFT", -2, -40)
  panel.openOnLevel = checkbox("SETTINGS_OPEN_ON_LEVEL", panel.minimap,
    function() return MentorForeverDB.openOnLevelUp == true end,
    function(v) MentorForeverDB.openOnLevelUp = v and true or false end)
  panel.tomtom = checkbox("SETTINGS_TOMTOM", panel.openOnLevel,
    function() return MentorForeverDB.useTomTom ~= false end,
    function(v) MentorForeverDB.useTomTom = v end)
  -- Settings of modules (module interface) come after these and are made in Settings.Refresh.
  panel.moduleBoxes = {}
  -- Trainer advisor (UI/TrainerAdvisor.lua); nil counts as on
  panel.trainerAdvisor = checkbox("SETTINGS_TRAINER_COLORS", panel.tomtom,
    function() return MentorForeverDB.trainerAdvisor ~= false end,
    function(v) MentorForeverDB.trainerAdvisor = v; if ns.TrainerAdvisor then ns.TrainerAdvisor.Refresh() end end)
  -- Mark the talent window according to the guide (UI/TalentAdvisor.lua); nil counts as on
  panel.talentAdvisor = checkbox("SETTINGS_TALENT_COLORS", panel.trainerAdvisor,
    function() return MentorForeverDB.talentAdvisor ~= false end,
    function(v) MentorForeverDB.talentAdvisor = v; if ns.TalentAdvisor then ns.TalentAdvisor.Refresh() end end)
  -- Recommended gear in the character frame, item tooltips and chat (UI/Playstyle.lua); nil counts as on
  panel.gearHints = checkbox("SETTINGS_GEAR_HINTS", panel.talentAdvisor,
    function() return MentorForeverDB.gearHints ~= false end,
    function(v) MentorForeverDB.gearHints = v; if ns.PlaystyleTab then ns.PlaystyleTab.Refresh() end end)

  -- Guides
  panel.guideHeader = header("", panel.gearHints, 20)
  panel.guideHeader:SetPoint("TOPLEFT", panel.gearHints, "BOTTOMLEFT", 2, -20)
  panel.guideList = CreateFrame("Frame", nil, inner)
  panel.guideList:SetPoint("TOPLEFT", panel.guideHeader, "BOTTOMLEFT", 0, -8)
  panel.guideList:SetPoint("RIGHT", inner, "RIGHT", -12, 0)
  panel.guideList:SetHeight(30)
  panel.import = W.Button(inner, "", 180, 280)
  panel.import:SetPoint("TOPLEFT", panel.guideList, "BOTTOMLEFT", 0, -8)
  panel.import:SetScript("OnClick", function() ns.Import.Open() end)

  -- Create your own guide
  panel.createHeader = header("", panel.import, 24)
  panel.howto = inner:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
  panel.howto:SetPoint("TOPLEFT", panel.createHeader, "BOTTOMLEFT", 0, -8)
  panel.howto:SetPoint("RIGHT", inner, "RIGHT", -16, 0)
  panel.howto:SetJustifyH("LEFT")
  panel.howto:SetWordWrap(true)
  panel.select = W.Button(inner, "", 150, 260)
  panel.select:SetPoint("TOPLEFT", panel.howto, "BOTTOMLEFT", 0, -10)
  panel.copyHint = inner:CreateFontString(nil, "OVERLAY", "GameFontGreen")
  panel.copyHint:SetPoint("LEFT", panel.select, "RIGHT", 10, 0)
  panel.prompt = W.TextBox(inner, true)
  panel.prompt:SetPoint("TOPLEFT", panel.select, "BOTTOMLEFT", 4, -10)
  panel.prompt:SetPoint("RIGHT", inner, "RIGHT", -36, 0)
  panel.prompt:SetHeight(260)
  panel.select:SetScript("OnClick", function()
    panel.prompt:SelectAll(); panel.copyHint:SetText(L.SETTINGS_PROMPT_COPY_HINT)
  end)
  panel.prompt.edit:HookScript("OnEditFocusLost", function() panel.copyHint:SetText("") end)

  panel:SetScript("OnShow", function() Settings_.Refresh() end)

  if Settings and Settings.RegisterCanvasLayoutCategory then
    category = Settings.RegisterCanvasLayoutCategory(panel, panel.name)
    Settings.RegisterAddOnCategory(category)
  end
end

local function guideRow(i)
  local r = guideRows[i]
  if r then return r end
  r = CreateFrame("Frame", nil, panel.guideList)
  r:SetHeight(26)
  r.text = r:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
  r.text:SetPoint("LEFT", 4, 0)
  r.text:SetJustifyH("LEFT")
  r.use = W.Button(r, "", 100, 170)
  r.export = W.Button(r, "", 90, 170)
  r.delete = W.Button(r, "", 80, 170)
  r.delete:SetPoint("RIGHT", 0, 0)
  r.export:SetPoint("RIGHT", r.delete, "LEFT", -4, 0)
  r.use:SetPoint("RIGHT", r.export, "LEFT", -4, 0)
  r.text:SetPoint("RIGHT", r.use, "LEFT", -6, 0)
  guideRows[i] = r
  return r
end

function Settings_.Refresh()
  if not panel then return end
  panel.title:SetText("Mentor Forever  |cff999999" .. (ns.VERSION or "") .. "|r")
  panel.logo:SetTexture(ns.Media("icon", "mentor"))
  panel.feedback:SetText(L.FEEDBACK_BUTTON)

  -- Language buttons: width from the text, wrap at the right edge
  panel.langHeader:SetText(L.SETTINGS_LANGUAGE)
  for _, b in ipairs(panel.langButtons) do b:Hide() end
  local x, y = 0, -8
  local maxX = math.max(330, (inner:GetWidth() or 600) - 36)
  local cur = currentSetting()
  for i, lang in ipairs(languages()) do
    local b = panel.langButtons[i] or W.Button(inner, "", 104, 240)
    panel.langButtons[i] = b
    b:SetText(lang.code == "auto" and L.SETTINGS_LANGUAGE_AUTO or lang.name or lang.code)
    local w = b:GetWidth()
    if x > 0 and x + w > maxX then x = 0; y = y - 26 end
    b:ClearAllPoints()
    b:SetPoint("TOPLEFT", panel.langHeader, "BOTTOMLEFT", x, y)
    b:SetScript("OnClick", function() setLanguage(lang.code) end)
    if lang.code == cur then b:LockHighlight() else b:UnlockHighlight() end
    b:Show()
    x = x + w + 4
  end
  panel.minimap:ClearAllPoints()
  panel.minimap:SetPoint("TOPLEFT", panel.langHeader, "BOTTOMLEFT", -2, y - 32)
  panel.minimap.text:SetText(L.SETTINGS_MINIMAP)
  panel.openOnLevel.text:SetText(L.SETTINGS_OPEN_ON_LEVEL)
  panel.minimap:SetChecked(not (MentorForeverDB.minimap and MentorForeverDB.minimap.hide))
  panel.openOnLevel:SetChecked(MentorForeverDB.openOnLevelUp == true)
  panel.tomtom.text:SetText(L.SETTINGS_TOMTOM)
  panel.tomtom:SetChecked(MentorForeverDB.useTomTom ~= false)
  -- Settings of loaded modules, one checkbox each, below "TomTom"
  local prev = panel.tomtom
  for i, s in ipairs(ns.Modules and ns.Modules.settings or {}) do
    local cb = panel.moduleBoxes[i]
    if not cb then
      cb = checkbox(s.text, prev, function() return s.get() == true end, function(v) s.set(v) end)
      panel.moduleBoxes[i] = cb
    end
    local shown = not s.visible or s.visible() == true
    cb.text:SetText(L[s.text])
    cb:SetChecked(s.get() == true)
    cb:ClearAllPoints()
    cb:SetPoint("TOPLEFT", prev, "BOTTOMLEFT", 0, -6)
    cb:SetShown(shown)
    if shown then prev = cb end
  end
  panel.trainerAdvisor.text:SetText(L.SETTINGS_TRAINER_COLORS)
  panel.trainerAdvisor:SetChecked(MentorForeverDB.trainerAdvisor ~= false)
  panel.trainerAdvisor:ClearAllPoints()
  panel.trainerAdvisor:SetPoint("TOPLEFT", prev, "BOTTOMLEFT", 0, -6)
  panel.talentAdvisor.text:SetText(L.SETTINGS_TALENT_COLORS)
  panel.talentAdvisor:SetChecked(MentorForeverDB.talentAdvisor ~= false)
  panel.talentAdvisor:ClearAllPoints()
  panel.talentAdvisor:SetPoint("TOPLEFT", panel.trainerAdvisor, "BOTTOMLEFT", 0, -6)
  panel.gearHints.text:SetText(L.SETTINGS_GEAR_HINTS)
  panel.gearHints:SetChecked(MentorForeverDB.gearHints ~= false)
  panel.gearHints:ClearAllPoints()
  panel.gearHints:SetPoint("TOPLEFT", panel.talentAdvisor, "BOTTOMLEFT", 0, -6)
  panel.guideHeader:ClearAllPoints()
  panel.guideHeader:SetPoint("TOPLEFT", panel.gearHints, "BOTTOMLEFT", 2, -20)

  -- Guides of the player's class
  panel.guideHeader:SetText(L.SETTINGS_GUIDES)
  -- One row per guide, below it one row per older edition (they stay selectable, maintainer's rule).
  local list = {}
  for _, g in ipairs(ns.Guides.ForClass(Game.Class())) do
    list[#list + 1] = { guide = g }
    for _, ed in ipairs(ns.Guides.Editions(g.id)) do
      if not ed.current then list[#list + 1] = { guide = ed.guide, edition = ed.edition } end
    end
  end
  local active = ns.activeGuide and (ns.activeGuide.source or ns.activeGuide)
  for _, r in ipairs(guideRows) do r:Hide() end
  for i, entry in ipairs(list) do
    local g, old = entry.guide, entry.edition
    local r = guideRow(i)
    r:ClearAllPoints()
    r:SetPoint("TOPLEFT", 0, -(i - 1) * 28)
    r:SetPoint("RIGHT", panel.guideList, "RIGHT", 0, 0)
    local builtin = ns.Guides.IsBuiltin(g) or (old and ns.Guides.archived[g.id]
      and ns.Guides.archived[g.id][old] == g) or false
    local kind = old and L.SETTINGS_OLD_EDITION or (builtin and L.SETTINGS_BUILTIN or L.SETTINGS_IMPORTED)
    local label = (old and "    " or "") .. Util.Text(g.title) .. "  |cff999999(" .. kind .. ")|r"
    local stamp = ns.Guides.StampText(g)
    if stamp then label = label .. "  |cff999999" .. stamp .. "|r" end
    -- An imported copy older than the built-in guide with the same ID does not apply (Guides.Get); say so
    -- instead of only greying out the button.
    local shadowed = not old and not builtin and ns.Guides.Get(g.id) ~= g
    if shadowed then label = label .. "  |cffff9020" .. L.SETTINGS_SHADOWED .. "|r" end
    local isActive = active and active.id == g.id and ns.Guides.Edition(active) == ns.Guides.Edition(g)
    -- Marks the active guide with a small texture: the game font has no glyph like "►" (empty box).
    if isActive then
      label = "|T" .. ns.Media("iconSmall", "status-erledigt") .. ":14:14|t " .. label .. "  |cff7fd17f"
        .. L.SETTINGS_ACTIVE .. "|r"
    end
    r.text:SetText(label)
    r.use:SetText(L.SETTINGS_USE)
    r.use:SetEnabled(not isActive and not shadowed)
    r.use:SetScript("OnClick", function() Settings_.ConfirmUse(g) end)
    r.export:SetText(L.SETTINGS_EXPORT)
    r.export:SetScript("OnClick", function() Settings_.Export(g) end)
    r.delete:SetText(L.SETTINGS_DELETE)
    r.delete:SetShown(not builtin)
    r.delete:SetScript("OnClick", function() Settings_.ConfirmDelete(g, old) end)
    r:Show()
  end
  panel.guideList:SetHeight(math.max(1, #list * 28))
  panel.import:SetText(L.SETTINGS_IMPORT)

  -- How-to and prompt
  panel.createHeader:SetText(L.SETTINGS_CREATE_TITLE)
  panel.howto:SetText(L.SETTINGS_CREATE_HOWTO)
  panel.select:SetText(L.SETTINGS_PROMPT_SELECT)
  panel.prompt:SetText(ns.Prompt.Text())
end

-- Delete an imported guide only after asking (game dialog, as when destroying an item).
-- Without StaticPopup (other client) nothing is deleted.
-- Export with the choice "only my language" (on by default: a built-in guide in all six languages is up to
-- 220,000 characters long). The choice is remembered in MentorForeverDB.exportAllLanguages.
function Settings_.Export(g)
  local function text(one) return ns.Format.Export(g, one and Util.LanguageCode() or nil) end
  local one = not (MentorForeverDB and MentorForeverDB.exportAllLanguages)
  W.ShowCopy(Util.Text(g.title), text(one), { label = L.EXPORT_ONE_LANGUAGE, on = one, toggle = function(on)
    if MentorForeverDB then MentorForeverDB.exportAllLanguages = not on or nil end
    return text(on)
  end }, function() Settings_.Export(g) end)
end

-- Preview before a guide change (point 3): talent points to reset, trainer spells still missing with their
-- gold, key items missing. Text only; the numbers come from Core/Switch.lua.
function Settings_.PreviewText(g)
  local Switch = ns.Switch
  local level = Game.Level() or 1
  -- Only what applies to this character's race (e.g. priest racial spells), as the guide will show it.
  g = ns.Guides.ForRace(g, Game.Race()) or g
  local p = Switch.Preview(g, level, {
    nodes = Game.TalentNodes(),
    nodeOf = function(t) local n = Game.TalentNode(t, g.class); return n and n.nodeID end,
    known = Game.SpellKnown, priceOf = Switch.Price, hasItem = Game.HasItem,
    respecCost = MentorForeverDB and MentorForeverDB.respecCost,
  })
  local lines = {}
  if not Game.TalentNodes() then
    lines[#lines + 1] = L.SWITCH_TALENTS_NO_DATA
  elseif p.talents.move > 0 or p.talents.missing > 0 then
    lines[#lines + 1] = L.SWITCH_TALENTS:format(p.talents.move, p.talents.missing)
    if p.talents.move > 0 then
      local cost = p.respecCost and Util.Money(p.respecCost) or L.SWITCH_RESPEC_UNKNOWN
      lines[#lines + 1] = L.SWITCH_RESPEC:format(cost)
    end
  else
    lines[#lines + 1] = L.SWITCH_TALENTS_SAME
  end
  if #p.spells > 0 then
    local gold = p.unknownCost == #p.spells and L.SWITCH_PRICES_UNKNOWN
      or (L.SWITCH_GOLD:format(Util.Money(p.cost))
        .. (p.unknownCost > 0 and (" " .. L.TRAINER_GOLD_SOME_UNKNOWN:format(p.unknownCost)) or ""))
    lines[#lines + 1] = L.SWITCH_SPELLS:format(#p.spells) .. " " .. gold
  else
    lines[#lines + 1] = L.SWITCH_SPELLS_NONE
  end
  for _, k in ipairs(p.items) do
    lines[#lines + 1] = L.SWITCH_ITEM_MISSING:format(Game.ItemName(k.item) or L.SWITCH_ITEM_ID:format(k.item))
  end
  return table.concat(lines, "\n"), p
end

-- "Use" asks first and shows the preview. Without StaticPopup (other client) the guide is used directly.
local USE_POPUP = "MENTORFOREVER_USE_GUIDE"
function Settings_.ConfirmUse(g)
  local function use()
    ns.Guides.SetActive(g.id, ns.Guides.Edition(g)); ns.SelectGuide(); Settings_.Refresh()
  end
  if not (StaticPopupDialogs and StaticPopup_Show) then use(); return end
  StaticPopupDialogs[USE_POPUP] = StaticPopupDialogs[USE_POPUP] or {
    button1 = OKAY or YES, button2 = CANCEL or NO,
    OnAccept = function(_, data) if data and data.use then data.use() end end,
    timeout = 0, whileDead = true, hideOnEscape = true, preferredIndex = 3,
  }
  StaticPopupDialogs[USE_POPUP].text = L.SWITCH_CONFIRM
  StaticPopupDialogs[USE_POPUP].button1 = L.SETTINGS_USE
  StaticPopup_Show(USE_POPUP, Util.Text(g.title), (Settings_.PreviewText(g)), { use = use })
end

local POPUP = "MENTORFOREVER_DELETE_GUIDE"
function Settings_.ConfirmDelete(g, edition)
  if not (StaticPopupDialogs and StaticPopup_Show) then return end
  StaticPopupDialogs[POPUP] = StaticPopupDialogs[POPUP] or {
    button1 = DELETE or YES, button2 = CANCEL or NO,
    OnAccept = function(_, data)
      if data and data.id then ns.Guides.Remove(data.id, data.edition); ns.SelectGuide(); Settings_.Refresh() end
    end,
    timeout = 0, whileDead = true, hideOnEscape = true, showAlert = true, preferredIndex = 3,
  }
  StaticPopupDialogs[POPUP].text = L.SETTINGS_DELETE_CONFIRM
  StaticPopup_Show(POPUP, Util.Text(g.title), nil, { id = g.id, edition = edition })
end

function Settings_.Init()
  if not panel then create() end
end

function Settings_.Open()
  if not panel then create() end
  if Settings and Settings.OpenToCategory and category then
    Settings.OpenToCategory(category.GetID and category:GetID() or category.ID)
  end
end
