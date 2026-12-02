-- Mentor Forever: Einstellungen im Spielmenü (Optionen › AddOns › Mentor Forever).
-- Sprache, Guides wählen/löschen/als Text ausgeben, Import, Minikarten-Knopf, Feedback und die Anleitung mit KI-Prompt.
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

  -- Sprache
  panel.langHeader = header("", title, 16)
  panel.langButtons = {}

  -- Schalter
  panel.minimap = checkbox("SETTINGS_MINIMAP", panel.langHeader, function() return not (MentorForeverDB.minimap and MentorForeverDB.minimap.hide) end,
    function(v) MentorForeverDB.minimap = MentorForeverDB.minimap or {}; MentorForeverDB.minimap.hide = not v; if ns.Minimap then ns.Minimap.Update() end end)
  panel.minimap:ClearAllPoints()
  panel.minimap:SetPoint("TOPLEFT", panel.langHeader, "BOTTOMLEFT", -2, -40)
  panel.openOnLevel = checkbox("SETTINGS_OPEN_ON_LEVEL", panel.minimap, function() return MentorForeverDB.openOnLevelUp == true end,
    function(v) MentorForeverDB.openOnLevelUp = v and true or false end)
  panel.tomtom = checkbox("SETTINGS_TOMTOM", panel.openOnLevel, function() return MentorForeverDB.useTomTom ~= false end,
    function(v) MentorForeverDB.useTomTom = v end)
  -- Zähm-Orte auf der Weltkarte (nur Jäger, UI/MapPins.lua)
  panel.mapTaming = checkbox("SETTINGS_MAP_TAMING", panel.tomtom, function() return ns.MapPins and ns.MapPins.Enabled() end,
    function(v) if ns.MapPins then ns.MapPins.SetEnabled(v) end end)
  -- Reiter „Zähmen“ mit besonderen Tieren im Fenster (nur Jäger, UI/Window.lua)
  panel.tamingTab = checkbox("SETTINGS_TAMING_TAB", panel.mapTaming, function() return ns.Window.TamingEnabled() end,
    function(v) ns.Window.SetTamingEnabled(v) end)
  -- Lehrer-Ratgeber (UI/TrainerAdvisor.lua); nil gilt als eingeschaltet
  panel.trainerAdvisor = checkbox("SETTINGS_TRAINER_COLORS", panel.tamingTab, function() return MentorForeverDB.trainerAdvisor ~= false end,
    function(v) MentorForeverDB.trainerAdvisor = v; if ns.TrainerAdvisor then ns.TrainerAdvisor.Refresh() end end)
  -- Talentfenster nach dem Guide markieren (UI/TalentAdvisor.lua); nil gilt als eingeschaltet
  panel.talentAdvisor = checkbox("SETTINGS_TALENT_COLORS", panel.trainerAdvisor, function() return MentorForeverDB.talentAdvisor ~= false end,
    function(v) MentorForeverDB.talentAdvisor = v; if ns.TalentAdvisor then ns.TalentAdvisor.Refresh() end end)

  -- Guides
  panel.guideHeader = header("", panel.talentAdvisor, 20)
  panel.guideHeader:SetPoint("TOPLEFT", panel.talentAdvisor, "BOTTOMLEFT", 2, -20)
  panel.guideList = CreateFrame("Frame", nil, inner)
  panel.guideList:SetPoint("TOPLEFT", panel.guideHeader, "BOTTOMLEFT", 0, -8)
  panel.guideList:SetPoint("RIGHT", inner, "RIGHT", -12, 0)
  panel.guideList:SetHeight(30)
  panel.import = W.Button(inner, "", 180, 280)
  panel.import:SetPoint("TOPLEFT", panel.guideList, "BOTTOMLEFT", 0, -8)
  panel.import:SetScript("OnClick", function() ns.Import.Open() end)

  -- Eigenen Guide erstellen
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
  panel.select:SetScript("OnClick", function() panel.prompt:SelectAll(); panel.copyHint:SetText(L.SETTINGS_PROMPT_COPY_HINT) end)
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

  -- Sprachknöpfe: Breite nach Text, Umbruch am rechten Rand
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
  local hunter = Game.Class() == "HUNTER" and ns.MapPins ~= nil
  panel.mapTaming.text:SetText(L.SETTINGS_MAP_TAMING)
  panel.mapTaming:SetChecked(hunter and ns.MapPins.Enabled())
  panel.mapTaming:SetShown(hunter)
  panel.tamingTab.text:SetText(L.SETTINGS_TAMING_TAB)
  panel.tamingTab:SetChecked(hunter and ns.Window.TamingEnabled())
  panel.tamingTab:SetShown(hunter)
  panel.trainerAdvisor.text:SetText(L.SETTINGS_TRAINER_COLORS)
  panel.trainerAdvisor:SetChecked(MentorForeverDB.trainerAdvisor ~= false)
  panel.trainerAdvisor:ClearAllPoints()
  panel.trainerAdvisor:SetPoint("TOPLEFT", hunter and panel.tamingTab or panel.tomtom, "BOTTOMLEFT", 0, -6)
  panel.talentAdvisor.text:SetText(L.SETTINGS_TALENT_COLORS)
  panel.talentAdvisor:SetChecked(MentorForeverDB.talentAdvisor ~= false)
  panel.talentAdvisor:ClearAllPoints()
  panel.talentAdvisor:SetPoint("TOPLEFT", panel.trainerAdvisor, "BOTTOMLEFT", 0, -6)
  panel.guideHeader:ClearAllPoints()
  panel.guideHeader:SetPoint("TOPLEFT", panel.talentAdvisor, "BOTTOMLEFT", 2, -20)

  -- Guides der eigenen Klasse
  panel.guideHeader:SetText(L.SETTINGS_GUIDES)
  local list = ns.Guides.ForClass(Game.Class())
  local active = ns.activeGuide and (ns.activeGuide.source or ns.activeGuide)
  for _, r in ipairs(guideRows) do r:Hide() end
  for i, g in ipairs(list) do
    local r = guideRow(i)
    r:ClearAllPoints()
    r:SetPoint("TOPLEFT", 0, -(i - 1) * 28)
    r:SetPoint("RIGHT", panel.guideList, "RIGHT", 0, 0)
    local builtin = ns.Guides.IsBuiltin(g)
    local label = Util.Text(g.title) .. "  |cff999999(" .. (builtin and L.SETTINGS_BUILTIN or L.SETTINGS_IMPORTED) .. ")|r"
    -- Markierung des aktiven Guides als kleine Grafik: Zeichen wie „►“ hat die Spielschrift nicht (leeres Kästchen).
    if g == active then label = "|T" .. ns.Media("iconSmall", "status-erledigt") .. ":14:14|t " .. label .. "  |cff7fd17f" .. L.SETTINGS_ACTIVE .. "|r" end
    r.text:SetText(label)
    r.use:SetText(L.SETTINGS_USE)
    -- Eine importierte Kopie, die älter ist als der eingebaute Guide gleicher Kennung, gilt nicht (Guides.Get).
    local shadowed = not builtin and ns.Guides.Get(g.id) ~= g
    r.use:SetEnabled(g ~= active and not shadowed)
    r.use:SetScript("OnClick", function() ns.Guides.SetActive(g.id); ns.SelectGuide(); Settings_.Refresh() end)
    r.export:SetText(L.SETTINGS_EXPORT)
    r.export:SetScript("OnClick", function() W.ShowCopy(Util.Text(g.title), ns.Format.Export(g)) end)
    r.delete:SetText(L.SETTINGS_DELETE)
    r.delete:SetShown(not builtin)
    r.delete:SetScript("OnClick", function() Settings_.ConfirmDelete(g) end)
    r:Show()
  end
  panel.guideList:SetHeight(math.max(1, #list * 28))
  panel.import:SetText(L.SETTINGS_IMPORT)

  -- Anleitung und Prompt
  panel.createHeader:SetText(L.SETTINGS_CREATE_TITLE)
  panel.howto:SetText(L.SETTINGS_CREATE_HOWTO)
  panel.select:SetText(L.SETTINGS_PROMPT_SELECT)
  panel.prompt:SetText(ns.Prompt.Text())
end

-- Importierten Guide erst nach Rückfrage löschen (Fenster des Spiels, wie beim Zerstören eines Gegenstands).
-- Ohne StaticPopup (anderer Client) wird nicht gelöscht.
local POPUP = "MENTORFOREVER_DELETE_GUIDE"
function Settings_.ConfirmDelete(g)
  if not (StaticPopupDialogs and StaticPopup_Show) then return end
  StaticPopupDialogs[POPUP] = StaticPopupDialogs[POPUP] or {
    button1 = DELETE or YES, button2 = CANCEL or NO,
    OnAccept = function(_, data)
      if data and data.id then ns.Guides.Remove(data.id); ns.SelectGuide(); Settings_.Refresh() end
    end,
    timeout = 0, whileDead = true, hideOnEscape = true, showAlert = true, preferredIndex = 3,
  }
  StaticPopupDialogs[POPUP].text = L.SETTINGS_DELETE_CONFIRM
  StaticPopup_Show(POPUP, Util.Text(g.title), nil, { id = g.id })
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
