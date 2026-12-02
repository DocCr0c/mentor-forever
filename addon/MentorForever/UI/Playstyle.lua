-- Mentor Forever: the "Playstyle" tab of the guide window (explanation, rotation, stat priority, gear list) and
-- the gear hints outside the window: marks in the character frame, a line in item tooltips and a chat hint
-- when a recommended item lands in the bags. Logic in Core/Playstyle.lua; only adds to Blizzard frames (G5).
local _, ns = ...
local L = ns.L
local Util, Game, P = ns.Util, ns.Game, ns.Playstyle

local PlaystyleTab = {}
ns.PlaystyleTab = PlaystyleTab

local GREEN, GREY, GOLD = "|cff7fd17f", "|cffaaaaaa", "|cffffd100"
-- Texture escapes instead of symbols: the game fonts have no check mark.
local CHECK = "|TInterface\\RaidFrame\\ReadyCheck-Ready:0|t "
local ARROW = "|TInterface\\RaidFrame\\ReadyCheck-Waiting:0|t "

local function guide() return ns.activeGuide end
local function playstyle() local g = guide(); return g and g.playstyle end
local function hintsOn() return not MentorForeverDB or MentorForeverDB.gearHints ~= false end
local function owned(id) return Game.ItemOwned(id) end
-- Worn item at least as good as a recommended one, by item level (nil while the game does not know one of them).
local function atLeast(worn, recommended)
  local a, b = Game.ItemLevel(worn), Game.ItemLevel(recommended)
  if not (a and b) then return nil end
  return a >= b
end
-- Worn item ID when it is at least as good as the gear entry (counts as covered, see Core WornBetterFor).
local function better(it) return P.WornBetterFor(it, Game.EquippedItem, atLeast) end

-- Texts ----------------------------------------------------------------------

-- Text for a value of an enumerated field (STAT_AGI, GEAR_HOW_DROP ...). ns.L answers a missing key with the key
-- itself, so an unknown value (imported guide, newer format) shows as written. Non-strings never crash the tab.
local function valueText(prefix, v, upper)
  if type(v) ~= "string" then return tostring(v) end
  local key = prefix .. (upper and v:upper() or v)
  local t = L[key]
  return (t and t ~= key) and t or v
end

local function statLine(order)
  local parts = {}
  for i, k in ipairs(order or {}) do parts[i] = valueText("STAT_", k) end
  return table.concat(parts, "  >  ")
end

local function itemName(id)
  return Game.ItemName(id) or ("#" .. tostring(id))
end

-- "Head · Blackrock Spire · Drop"
local function itemWhere(it)
  local parts = { valueText("SLOT_", it.slot) }
  if it.place then parts[#parts + 1] = Util.Text(it.place) end
  if it.how then parts[#parts + 1] = valueText("GEAR_HOW_", it.how, true) end
  return table.concat(parts, " · ")
end

PlaystyleTab.StatLine = statLine
PlaystyleTab.ItemWhere = itemWhere

-- Tab ------------------------------------------------------------------------

-- Gear row: border per the colour scheme. Gold worn, silver alternative worn, green in the bags (put it on),
-- orange missing in the group for the player's level, grey a group for a higher level. Silver also when the player
-- wears something at least as good.
local STATE_FRAME = { equipped = "gelernt", alt = "optional", better = "optional", bags = "empfohlen",
  missing = "nachholen" }
local STATE_TEXT = { equipped = "GEAR_STATE_EQUIPPED", alt = "GEAR_STATE_ALT", better = "GEAR_STATE_BETTER",
  bags = "GEAR_STATE_BAGS", missing = "GEAR_STATE_MISSING" }

local function gearEntry(it, current, future)
  local state, id = P.ItemState(it, owned, better)
  local lines = { itemWhere(it) }
  local st = STATE_TEXT[state]
  if st and not future then
    local text = L[st]
    if state == "alt" or state == "better" or (state == "bags" and id ~= it.item) then
      text = text .. ": " .. itemName(id)
    end
    lines[#lines + 1] = (state == "missing" and GREY or GREEN) .. text .. "|r"
  end
  if it.alt and #it.alt > 0 then
    local names = {}
    for i, a in ipairs(it.alt) do names[i] = itemName(a) end
    lines[#lines + 1] = GREY .. L.GEAR_ALTERNATIVES:format(table.concat(names, ", ")) .. "|r"
  end
  if it.note then lines[#lines + 1] = Util.Text(it.note) end
  -- Crafted: read the profession as where it comes from, not as a requirement (play test 1.10.2).
  if it.how == "craft" and (state == "missing" or state == "unknown") then
    lines[#lines + 1] = GREY .. L.GEAR_CRAFT_BUY .. "|r"
  end
  if it.derived then lines[#lines + 1] = GREY .. L.GEAR_DERIVED .. "|r" end
  local frame
  if future then frame = "gesperrt"
  elseif current or state == "equipped" or state == "alt" or state == "better" then frame = STATE_FRAME[state] end
  return { icon = Game.ItemIcon(it.item) or ns.Media("icon", "ausruestung"), frame = frame,
    title = itemName(it.item), detail = table.concat(lines, "\n"), item = it.item }
end

function PlaystyleTab.Build(g, out)
  local ps = g and g.playstyle
  local level = Game.Level()
  if not ps then
    out[#out + 1] = { icon = ns.Media("icon", "nachschlagen"), title = L.PLAYSTYLE_NONE,
      detail = L.PLAYSTYLE_NONE_HINT }
  else
    -- How this guide plays
    out[#out + 1] = { header = L.PLAYSTYLE_ABOUT }
    out[#out + 1] = { icon = ns.Media("icon", "plan-leveln"), title = Util.Text(g.title), detail = Util.Text(ps.about) }

    -- Rotation and priorities per level range; the range for the player's level gets the green border.
    if ps.phases and #ps.phases > 0 then
      out[#out + 1] = { header = L.PLAYSTYLE_ROTATION }
      local cur = P.CurrentSet(ps.phases, level)
      for i, ph in ipairs(ps.phases) do
        local icon = ph.spells and ph.spells[1] and Game.SpellIcon(ph.spells[1])
        local title = Util.Text(ph.title)
        if cur[i] then title = title .. "  " .. GREEN .. L.PLAYSTYLE_NOW .. "|r" end
        out[#out + 1] = { icon = icon or ns.Media("icon", "rotation"), frame = cur[i] and "empfohlen" or nil,
          title = title, detail = Util.Text(ph.text), spell = ph.spells and ph.spells[1] }
      end
    end

    -- Stat priority
    if ps.stats and #ps.stats > 0 then
      out[#out + 1] = { header = L.PLAYSTYLE_STATS }
      local cur = P.CurrentSet(ps.stats, level)
      for i, st in ipairs(ps.stats) do
        local title = st.title and Util.Text(st.title) or L.PLAYSTYLE_FROM_LEVEL:format(st.level)
        if st.title then title = title .. "  " .. GREY .. L.PLAYSTYLE_FROM_LEVEL:format(st.level) .. "|r" end
        local detail = GOLD .. statLine(st.order) .. "|r"
        if st.note then detail = detail .. "\n" .. Util.Text(st.note) end
        out[#out + 1] = { icon = ns.Media("icon", "werte"), frame = cur[i] and "empfohlen" or nil, title = title,
          detail = detail }
      end
    end

    -- Recommended gear, per group; groups for a higher level are grey.
    if ps.gear and #ps.gear > 0 then
      local cur = P.CurrentSet(ps.gear, level)
      for i, grp in ipairs(ps.gear) do
        local have, total = P.GroupSummary(grp, owned, better)
        local future = grp.level > level
        out[#out + 1] = { header = L.PLAYSTYLE_GEAR:format(Util.Text(grp.title), have, total) }
        if future then
          out[#out + 1] = { icon = ns.Media("icon", "ausruestung"), title = L.PLAYSTYLE_GEAR_LATER:format(grp.level),
            detail = L.PLAYSTYLE_GEAR_HINT }
        elseif cur[i] then
          out[#out + 1] = { icon = ns.Media("icon", "ausruestung"), title = L.PLAYSTYLE_GEAR_NOW,
            detail = L.PLAYSTYLE_GEAR_HINT }
        end
        for _, it in ipairs(grp.items or {}) do out[#out + 1] = gearEntry(it, cur[i], future) end
      end
    end

    if ps.sources and #ps.sources > 0 then
      out[#out + 1] = { header = L.PLAYSTYLE_SOURCES_HEADER }
      local stamp = ns.Guides.StampText(g)
      out[#out + 1] = { icon = ns.Media("icon", "nachschlagen"), title = table.concat(ps.sources, ", "),
        detail = L.PLAYSTYLE_SOURCES .. (stamp and ("\n" .. GREY .. stamp .. "|r") or "") }
    end
  end
  -- How the guide works (same for every guide)
  out[#out + 1] = { header = L.GUIDE_HOWTO_HEADER }
  out[#out + 1] = { icon = ns.Media("icon", "mentor"), title = L.GUIDE_HOWTO_TITLE, detail = L.GUIDE_HOWTO }
end

-- Character frame ------------------------------------------------------------

-- Small corner mark per slot: green check worn as recommended or something at least as good, green arrow in the
-- bags, orange missing.
local MARK_ICON = { bis = "status-erledigt", better = "status-erledigt", bags = "status-lernen",
  missing = "status-nachholen" }
local marked = {} -- slot button -> mark texture

local function markSlot(button)
  if not (button and button.GetID) then return end
  local slot = button:GetID()
  if type(slot) ~= "number" or slot < 1 or slot > 18 then return end
  local tex = marked[button]
  local ps = playstyle()
  local mark
  if ps and hintsOn() then mark = P.SlotMark(ps, Game.Level(), slot, Game.EquippedItem(slot), owned, atLeast) end
  if not mark then
    if tex then tex:Hide() end
    return
  end
  if not tex then
    tex = button:CreateTexture(nil, "OVERLAY", nil, 7)
    tex:SetSize(14, 14)
    tex:SetPoint("TOPRIGHT", button, "TOPRIGHT", 2, 2)
    marked[button] = tex
  end
  tex:SetTexture(ns.Media("iconSmall", MARK_ICON[mark]))
  tex:Show()
end

local function updateMarks()
  for button in pairs(marked) do markSlot(button) end
  PlaystyleTab.UpdateBadge()
end

-- Lines for the tooltip of a character slot: what the guide recommends there and whether the player has it.
local function slotLines(tooltip, slot)
  local ps = playstyle()
  if not (ps and hintsOn()) then return end
  local entries = P.SlotEntries(ps, Game.Level(), slot)
  if #entries == 0 then return end
  tooltip:AddLine(" ")
  if P.WornIsBetter(entries, Game.EquippedItem(slot), atLeast) then
    -- The worn item beats the recommendation: say so instead of suggesting a weaker one.
    tooltip:AddLine(GREEN .. "Mentor:|r " .. CHECK .. L.GEAR_TOOLTIP_BETTER, 1, 1, 1, true)
    local names = {}
    for i, e in ipairs(entries) do names[i] = itemName(e.item.item) end
    tooltip:AddLine(GREY .. L.GEAR_TOOLTIP_RECOMMENDED:format(table.concat(names, ", ")) .. "|r", 1, 1, 1, true)
    return
  end
  tooltip:AddLine(GREEN .. L.GEAR_TOOLTIP_SLOT .. "|r")
  for _, e in ipairs(entries) do
    local state = P.ItemState(e.item, owned)
    local mark = (state == "equipped" or state == "alt") and CHECK or (state == "bags" and ARROW or "")
    tooltip:AddDoubleLine(mark .. itemName(e.item.item), e.item.place and Util.Text(e.item.place) or "",
      1, 1, 1, 0.67, 0.67, 0.67)
  end
end

-- One line for any item tooltip: the item is in the guide's gear list.
local function itemLines(tooltip, id)
  local ps = playstyle()
  if not (ps and hintsOn()) then return end
  for _, f in ipairs(P.FindItem(ps, id)) do
    local key = f.alt and "GEAR_TOOLTIP_ALT" or "GEAR_TOOLTIP_BIS"
    tooltip:AddLine(GREEN .. "Mentor:|r " .. L[key]:format(L["SLOT_" .. f.item.slot] or f.item.slot,
      Util.Text(f.group.title)), 1, 1, 1, true)
  end
end

local isSlotOwner = {}

local function hookCharacterFrame()
  if PlaystyleTab.hooked or not PaperDollItemSlotButton_Update then return end
  PlaystyleTab.hooked = true
  -- Adds the lines once per tooltip build: the slot's OnEnter and the global function can both run in one frame.
  local lastButton, lastTime
  local function addSlotLines(button)
    if GameTooltip:GetOwner() ~= button then return end
    local now = GetTime and GetTime() or 0
    if lastButton == button and lastTime == now then return end
    lastButton, lastTime = button, now
    slotLines(GameTooltip, button:GetID())
    GameTooltip:Show()
  end
  hooksecurefunc("PaperDollItemSlotButton_Update", function(button)
    if not isSlotOwner[button] then
      -- Forever's PaperDollFrame.xml binds OnEnter to the function itself, so the global hook below only runs on
      -- the tooltip's 0.2 s refresh; hooking the slot's script adds the lines right away.
      button:HookScript("OnEnter", addSlotLines)
    end
    isSlotOwner[button] = true
    marked[button] = marked[button] or false
    markSlot(button)
  end)
  if PaperDollItemSlotButton_OnEnter then
    hooksecurefunc("PaperDollItemSlotButton_OnEnter", function(button)
      lastTime = nil -- the tooltip was built anew (refresh tick), add the lines again
      addSlotLines(button)
    end)
  end
  if TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall and Enum and Enum.TooltipDataType then
    TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Item, function(tooltip, data)
      if tooltip ~= GameTooltip and tooltip ~= ItemRefTooltip then return end
      if isSlotOwner[tooltip:GetOwner()] then return end -- the slot hook adds its own lines
      local id = data and data.id
      if type(id) == "number" and not (issecretvalue and issecretvalue(id)) then itemLines(tooltip, id) end
    end)
  end
end

-- Button next to the main hand slot: opens the playstyle tab; its tooltip counts the recommended gear.
function PlaystyleTab.UpdateBadge()
  local anchor = CharacterMainHandSlot
  local ps = playstyle()
  local show = anchor and ps and ps.gear and #ps.gear > 0 and hintsOn()
  local b = PlaystyleTab.badge
  if not show then
    if b then b:Hide() end
    return
  end
  if not b then
    b = CreateFrame("Button", nil, anchor:GetParent())
    b:SetSize(24, 24)
    b:SetPoint("RIGHT", anchor, "LEFT", -8, 0)
    b.icon = b:CreateTexture(nil, "ARTWORK")
    b.icon:SetAllPoints()
    b:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
    b:SetScript("OnClick", function() ns.Window.Show("playstyle") end)
    b:SetScript("OnEnter", function(self)
      local p = playstyle()
      GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
      GameTooltip:SetText(L.ADDON_NAME, 1, 1, 1)
      for _, i in ipairs(p and P.Current(p.gear, Game.Level()) or {}) do
        local have, total = P.GroupSummary(p.gear[i], owned, better)
        GameTooltip:AddDoubleLine(Util.Text(p.gear[i].title), have .. "/" .. total, 1, 0.82, 0, 1, 1, 1)
      end
      GameTooltip:AddLine(L.GEAR_BADGE_HINT, nil, nil, nil, true)
      GameTooltip:Show()
    end)
    b:SetScript("OnLeave", function() GameTooltip_Hide() end)
    PlaystyleTab.badge = b
  end
  b.icon:SetTexture(ns.Media("icon", "ausruestung"))
  b:Show()
end

-- Chat hint, once per item and session, when a recommended item for the player's level lands in the bags.
local announced
local function checkNewItems(silent)
  local ps = playstyle()
  if not (ps and ps.gear) then return end
  announced = announced or {}
  for _, i in ipairs(P.Current(ps.gear, Game.Level())) do
    for _, it in ipairs(ps.gear[i].items or {}) do
      local state, id = P.ItemState(it, owned, better)
      if state == "bags" and not announced[id] then
        announced[id] = true
        if not silent and hintsOn() then
          Util.Print(L.GEAR_CHAT_NEW, Game.ItemLink(id) or itemName(id), L["SLOT_" .. it.slot] or it.slot)
        end
      end
    end
  end
end

-- Events ---------------------------------------------------------------------

-- Bags, gear and item names also feed the key-item tasks ("Now", minimap count) and the "Pets" tab (food, ammo), so
-- those tabs are redrawn too (Window.Refresh is throttled and does nothing while the window is hidden).
local ITEM_TABS = { playstyle = true, now = true, pets = true }
function PlaystyleTab.Refresh()
  updateMarks()
  if ns.Window and ITEM_TABS[ns.Window.tab or "now"] then ns.Window.Refresh() end
  if ns.Minimap and ns.Minimap.Update then ns.Minimap.Update() end
end

local events = CreateFrame("Frame")
local pending = false
local function refreshSoon()
  if pending then return end
  pending = true
  C_Timer.After(0.5, function() pending = false; PlaystyleTab.Refresh() end)
end

events:SetScript("OnEvent", function(_, event)
  if event == "PLAYER_LOGIN" then
    hookCharacterFrame()
    C_Timer.After(3, function() checkNewItems(true) end) -- what is in the bags at login is not news
  elseif event == "BAG_UPDATE_DELAYED" then
    if announced then checkNewItems(false) end
    refreshSoon()
  else -- PLAYER_EQUIPMENT_CHANGED, GET_ITEM_INFO_RECEIVED, ITEM_DATA_LOAD_RESULT, PLAYER_LEVEL_UP
    refreshSoon()
  end
end)
-- ITEM_DATA_LOAD_RESULT answers C_Item.RequestLoadItemDataByID (Game.ItemName); both events are documented for
-- Forever, and the redraw is throttled, so it does not matter which one the client sends.
for _, e in ipairs({ "PLAYER_LOGIN", "BAG_UPDATE_DELAYED", "PLAYER_EQUIPMENT_CHANGED", "GET_ITEM_INFO_RECEIVED",
  "ITEM_DATA_LOAD_RESULT", "PLAYER_LEVEL_UP" }) do
  pcall(events.RegisterEvent, events, e)
end
