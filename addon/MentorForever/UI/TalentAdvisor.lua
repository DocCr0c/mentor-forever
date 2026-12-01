-- Mentor Forever: Talentfenster nach dem Guide markieren.
-- Forevers Talentfenster ist PlayerSpellsFrame.TalentsFrame (Blizzard_PlayerSpells, Spieltyp „camelot“) mit
-- Knöpfen aus Blizzard_SharedTalentUI. Mentor zeichnet nur eigene Texturen auf die Knöpfe und hängt eine Zeile an
-- den Tooltip; es ruft keine Funktion auf, die Talente verteilt, und schreibt keine Felder in Blizzards Tabellen.
local _, ns = ...
local L, Util, Game = ns.L, ns.Util, ns.Game

local TA = {}
ns.TalentAdvisor = TA

-- Farben und Rahmen wie im Lehrerfenster (TrainerAdvisor.STATUS).
local function statusInfo(key)
  return ns.TrainerAdvisor and ns.TrainerAdvisor.STATUS[key]
end

-- Plan für alle Talente des Guides.
-- g: Guide, level: Stufe der Figur, rankOf(talent) -> aktueller Rang oder nil (keine Auskunft).
-- Gibt { [talent.key] = { status, level, rank, target, final } } zurück:
--   learn    der nächste Talentpunkt laut Guide (genau einer, sobald er fällig ist)
--   catchup  weitere fällige Punkte nach diesem
--   learned  alle Ränge erreicht, die der Guide vorsieht
--   locked   erst auf einer späteren Stufe dran (level = Stufe des nächsten Punkts)
function TA.Plan(g, level, rankOf)
  local out = {}
  if not (g and g.talentOrder and g.talents) then return out end
  local byKey = {}
  for _, t in ipairs(g.talents) do byKey[t.key] = t end
  local picks, counts = {}, {}
  for i, key in ipairs(g.talentOrder) do
    if byKey[key] then
      counts[key] = (counts[key] or 0) + 1
      picks[#picks + 1] = { key = key, level = i + 9, n = counts[key] }
    end
  end
  local ranks = {}
  for key, t in pairs(byKey) do ranks[key] = rankOf(t) end
  local first
  for _, p in ipairs(picks) do
    local r = ranks[p.key]
    if r ~= nil and r < p.n then
      local e = out[p.key]
      if not e then
        e = { level = p.level, rank = r, final = counts[p.key] }
        out[p.key] = e
        if p.level <= level and not first then first = p.key; e.status = "learn"
        elseif p.level <= level then e.status = "catchup"
        else e.status = "locked" end
      end
    end
  end
  for key, n in pairs(counts) do
    if not out[key] and ranks[key] ~= nil then
      out[key] = { status = "learned", rank = ranks[key], final = n }
    end
  end
  return out
end

local function enabled()
  return not (MentorForeverDB and MentorForeverDB.talentAdvisor == false)
end

local function talentsFrame()
  return PlayerSpellsFrame and PlayerSpellsFrame.TalentsFrame or nil
end

local function call(obj, method, ...)
  local f = obj and obj[method]
  if type(f) ~= "function" then return nil end
  local ok, a, b = pcall(f, obj, ...)
  if ok then return a, b end
  return nil
end

-- Zuordnung Knoten -> Guide-Talent und der Plan, neu berechnet bei jeder Aktualisierung.
local state = { byNode = {}, plan = {} }

-- Rang eines Knotens im Fenster, mit noch nicht übernommenen Punkten (currentRank).
local function nodeRank(nodeID)
  local frame = talentsFrame()
  local button = frame and call(frame, "GetTalentButtonByNodeID", nodeID)
  local info = button and call(button, "GetNodeInfo")
  if info then return info.currentRank or info.activeRank or info.ranksPurchased end
  return nil
end

function TA.Compute()
  state.byNode, state.plan = {}, {}
  local g = ns.activeGuide
  if not (enabled() and g and g.talents and g.talentOrder) then return state end
  Game.InvalidateTalents()
  for _, t in ipairs(g.talents) do
    local node = Game.TalentNode(t)
    if node and node.nodeID then state.byNode[node.nodeID] = t end
  end
  local nodeOf = {}
  for nodeID, t in pairs(state.byNode) do nodeOf[t] = nodeID end
  state.plan = TA.Plan(g, Game.Level() or 1, function(t)
    local nodeID = nodeOf[t]
    if not nodeID then return nil end
    return nodeRank(nodeID) or Game.TalentRank(t)
  end)
  return state
end

-- Status eines Knotens: Eintrag aus dem Plan und das Guide-Talent, oder nil.
function TA.ForNode(nodeID)
  local t = nodeID and state.byNode[nodeID]
  if not t then return nil end
  return state.plan[t.key], t
end

local function rgb(hex)
  return tonumber(hex:sub(3, 4), 16) / 255, tonumber(hex:sub(5, 6), 16) / 255, tonumber(hex:sub(7, 8), 16) / 255
end

-- Kurzes Wort über dem Knopf.
function TA.Word(e)
  if not e then return nil end
  if e.status == "learn" then return L.TALENT_WORD_NEXT end
  if e.status == "catchup" then return L.STATUS_CATCHUP end
  if e.status == "locked" then return L.TRAINER_LEVEL_SHORT:format(e.level) end
  return nil
end

-- Markierungen je Knopf in einer eigenen Tabelle (keine Felder an Blizzards Knöpfen).
local marks = setmetatable({}, { __mode = "k" })
function TA.Mark(button) return marks[button] end

local function hideMark(mark)
  if not mark then return end
  mark.frame:Hide(); mark.glow:Hide(); mark.label:Hide()
end

local function decorate(button)
  if type(button) ~= "table" then return end
  local mark = marks[button]
  local nodeID = call(button, "GetNodeID")
  local e = enabled() and TA.ForNode(nodeID) or nil
  if not e then hideMark(mark); return end
  if not mark then
    mark = {
      frame = button:CreateTexture(nil, "OVERLAY", nil, 7),
      glow = button:CreateTexture(nil, "OVERLAY", nil, 6),
      label = button:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall"),
    }
    mark.glow:SetBlendMode("ADD")
    marks[button] = mark
  end
  local st = statusInfo(e.status)
  -- Rahmen nur für jetzt, nachholen und fertig; spätere Punkte bekommen nur die Stufe als Wort.
  local framed = st and (e.status == "learn" or e.status == "catchup" or e.status == "learned")
  local path = framed and ns.Media("frame", st.frame)
  local icon = type(button.Icon) == "table" and button.Icon or nil
  local size = (icon and icon:GetWidth() or button:GetWidth() or 40) * 2
  if path then
    for _, tex in ipairs({ mark.frame, mark.glow }) do
      tex:SetSize(size, size)
      tex:ClearAllPoints()
      tex:SetPoint("CENTER", icon or button, "CENTER", 0, 0)
    end
    mark.frame:SetTexture(path)
    mark.frame:SetAlpha(e.status == "learned" and 0.8 or 1)
    mark.frame:Show()
    local glow = e.status ~= "learned" and ns.Media("glow", "schein")
    if glow then
      mark.glow:SetTexture(glow)
      mark.glow:SetVertexColor(rgb(st.color))
      mark.glow:SetAlpha(0.9)
      mark.glow:Show()
    else
      mark.glow:Hide()
    end
  else
    mark.frame:Hide(); mark.glow:Hide()
  end
  local word = TA.Word(e)
  mark.label:ClearAllPoints()
  mark.label:SetPoint("BOTTOM", button, "TOP", 0, 2)
  if word and st then
    mark.label:SetText("|c" .. st.color .. word .. "|r")
    mark.label:Show()
  else
    mark.label:Hide()
  end
end
TA.Decorate = decorate

-- Zeilen im Tooltip eines Talents: Status, ein Satz dazu und der Hinweis aus dem Guide.
function TA.TooltipLines(e, t)
  local lines = {}
  if not t then
    lines[1] = { L.TALENT_TIP_NOT_IN_GUIDE, 0.7, 0.7, 0.7 }
    return lines
  end
  local st = e and statusInfo(e.status)
  if st then
    lines[#lines + 1] = { L.ADDON_NAME .. ": |c" .. st.color .. L[st.text] .. "|r" }
  end
  if e and e.status == "learn" then
    lines[#lines + 1] = { L.TALENT_TIP_NEXT:format(e.rank + 1, e.final), 1, 1, 1 }
  elseif e and e.status == "catchup" then
    lines[#lines + 1] = { L.TALENT_TIP_CATCHUP:format(e.level, e.rank + 1, e.final), 1, 1, 1 }
  elseif e and e.status == "locked" then
    lines[#lines + 1] = { L.TALENT_TIP_LATER:format(e.rank + 1, e.level, e.final), 1, 1, 1 }
  elseif e and e.status == "learned" then
    lines[#lines + 1] = { L.TALENT_TIP_DONE:format(e.final), 1, 1, 1 }
  end
  local note = t.note and Util.Text(t.note) or ""
  if note ~= "" then lines[#lines + 1] = { note, 0.8, 0.8, 0.8 } end
  return lines
end

local function addTooltip(button, tooltip)
  if not enabled() or not ns.activeGuide or type(tooltip) ~= "table" then return end
  local e, t = TA.ForNode(call(button, "GetNodeID"))
  local lines = TA.TooltipLines(e, t)
  if #lines == 0 then return end
  tooltip:AddLine(" ")
  if not (e and statusInfo(e.status)) then tooltip:AddLine(L.ADDON_NAME, 1, 0.82, 0) end
  for _, l in ipairs(lines) do tooltip:AddLine(l[1], l[2], l[3], l[4], true) end
  tooltip:Show()
end
TA.AddTooltip = addTooltip

-- Alle Knöpfe neu berechnen und markieren.
local hookedButtons = setmetatable({}, { __mode = "k" })
function TA.Refresh()
  local frame = talentsFrame()
  if not frame or not frame:IsShown() then return end
  TA.Compute()
  local iter = call(frame, "EnumerateAllTalentButtons")
  if type(iter) ~= "function" then return end
  for button in iter do
    if not hookedButtons[button] and type(button.UpdateVisualState) == "function" then
      hookedButtons[button] = true
      -- Nach jeder Zustandsänderung des Knopfs (z. B. Punkt gesetzt, noch nicht übernommen) neu zeichnen
      hooksecurefunc(button, "UpdateVisualState", function(b) TA.RefreshSoon() end)
    end
    decorate(button)
  end
end

local pending
function TA.RefreshSoon()
  if pending then return end
  pending = true
  C_Timer.After(0, function() pending = false; TA.Refresh() end)
end

-- Haken, sobald Blizzard_PlayerSpells geladen ist ------------------------------------

local hooked
function TA.Hook()
  local frame = talentsFrame()
  if hooked or not frame then return end
  hooked = true
  frame:HookScript("OnShow", TA.RefreshSoon)
  if EventRegistry and EventRegistry.RegisterCallback then
    EventRegistry:RegisterCallback("TalentDisplay.TooltipCreated", function(_, button, tooltip)
      -- Nur Knöpfe aus dem Talentfenster selbst (das Ereignis kommt auch von anderen Talentanzeigen)
      local f = talentsFrame()
      local nodeID = type(button) == "table" and call(button, "GetNodeID")
      if f and f:IsShown() and nodeID and call(f, "GetTalentButtonByNodeID", nodeID) == button then
        addTooltip(button, tooltip)
      end
    end, TA)
  end
end

local events = CreateFrame("Frame")
events:SetScript("OnEvent", function(self, event, arg1)
  if event == "ADDON_LOADED" then
    if arg1 == "Blizzard_PlayerSpells" then TA.Hook() end
    if hooked then self:UnregisterEvent("ADDON_LOADED") end
  elseif event == "PLAYER_LOGIN" then
    TA.Hook()
  else
    TA.RefreshSoon()
  end
end)
for _, e in ipairs({ "ADDON_LOADED", "PLAYER_LOGIN", "TRAIT_CONFIG_UPDATED", "TRAIT_NODE_CHANGED", "PLAYER_LEVEL_UP" }) do
  pcall(events.RegisterEvent, events, e)
end
