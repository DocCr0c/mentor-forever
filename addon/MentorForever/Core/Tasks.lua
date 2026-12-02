-- Mentor: Aufgaben je Stufe aus einem Guide bauen und automatisch abhaken.
-- Keine Haken von Hand: Ob eine Aufgabe erledigt ist, liest Mentor aus dem Spiel
-- (Zauber bekannt, Talentrang, Makro vorhanden). Was sich nicht lesen lässt, zeigt Mentor als Hinweis.
local _, ns = ...
local Tasks = {}
ns.Tasks = Tasks

-- Schlüssel: p:<Stufe> Talentpunkt, t:<Stufe> Lehrer, a:<Stufe> Begleiter-Fähigkeiten, m:<Makro>
function Tasks.Build(g)
  local out = {}
  local byKey = {}
  for _, t in ipairs(g.talents or {}) do byKey[t.key] = t end
  local trainerAt, petAt = {}, {}
  for _, lv in ipairs(g.trainer or {}) do trainerAt[lv.level] = lv end
  for _, lv in ipairs(g.petAbilities or {}) do petAt[lv.level] = lv end
  local function learnItems(lv)
    local learn = {}
    for _, it in ipairs(lv and lv.items or {}) do if it["do"] == "learn" then learn[#learn + 1] = it end end
    return learn
  end
  local macrosAt = {}
  for _, m in ipairs(g.macros or {}) do
    macrosAt[m.level] = macrosAt[m.level] or {}
    table.insert(macrosAt[m.level], m)
  end
  local counts = {}
  for level = 1, 60 do
    local key = level >= 10 and g.talentOrder and g.talentOrder[level - 9]
    if key and byKey[key] then
      counts[key] = (counts[key] or 0) + 1
      out[#out + 1] = { key = "p:" .. level, level = level, kind = "talent", talent = byKey[key], rank = counts[key] }
    end
    local learn = learnItems(trainerAt[level])
    if #learn > 0 then out[#out + 1] = { key = "t:" .. level, level = level, kind = "trainer", items = learn } end
    learn = learnItems(petAt[level])
    if #learn > 0 then out[#out + 1] = { key = "a:" .. level, level = level, kind = "pet", items = learn } end
    for _, m in ipairs(macrosAt[level] or {}) do
      out[#out + 1] = { key = "m:" .. m.key, level = level, kind = "macro", macro = m }
    end
  end
  return out
end

-- Ist etwas aus dem Guide mit dieser Stufe schon dran? Nur, was zur eigenen Stufe passt: alles bis einschließlich
-- der eigenen Stufe, nichts darüber (auch unter Stufe 10). Gilt für den Reiter „Jetzt“ und das Stufenbuch gleich.
function Tasks.IsDue(taskLevel, level)
  return type(taskLevel) == "number" and type(level) == "number" and taskLevel <= level
end

-- Fällige Aufgaben bis zur eigenen Stufe. Ein ersetztes Makro entfällt, sobald das ersetzende fällig ist.
function Tasks.Due(g, tasks, level)
  local replacedBy = {}
  for _, m in ipairs(g.macros or {}) do if m.replaces then replacedBy[m.replaces] = m end end
  local out = {}
  for _, t in ipairs(tasks) do
    if Tasks.IsDue(t.level, level) then
      local r = t.kind == "macro" and replacedBy[t.macro.key]
      if not (r and Tasks.IsDue(r.level, level)) then out[#out + 1] = t end
    end
  end
  return out
end

-- Wie eine Aufgabe ihre Zauber prüft: Begleiter-Fähigkeiten über petKnown, alles andere über spellKnown.
local function knownCheck(t, state)
  if t.kind == "pet" then return state.petKnown end
  return state.spellKnown
end

-- Zustand einer Aufgabe: "done", "open" oder "unknown" (Spiel gibt keine Auskunft).
-- state: { level, spellKnown(id) -> true/false/nil, petKnown(id) -> true/nil, talentRank(talent) -> Zahl/nil,
--          macroExists(macro) -> true/false/nil, macroOnBar(macro) -> true/false/nil,
--          petLevel (Stufe des gerufenen Begleiters oder nil), petNeed(id) -> nötige Begleiterstufe oder nil }
-- Begleiter-Aufgaben haben zusätzlich "teach" (gekauft, noch beibringen), "petlevel" (Begleiter noch zu jung)
-- und "nopet" (kein Begleiter gerufen).
-- Ein Makro ist erst erledigt, wenn es angelegt ist und auf einer Aktionsleiste liegt. Angelegt, aber nicht auf der
-- Leiste, bleibt es offen (Fenster bietet dann „Auf Leiste ziehen“ an). Ohne Auskunft über die Leisten zählt „angelegt“.
function Tasks.Status(t, state)
  if t.kind == "talent" then
    local r = state.talentRank and state.talentRank(t.talent)
    if r == nil then return "unknown" end
    return r >= t.rank and "done" or "open"
  elseif t.kind == "pet" then
    -- Zwei Schritte: beim Tierausbilder kaufen (petBought), dann dem Begleiter beibringen (petKnown).
    -- Beides geht erst, wenn der Begleiter die nötige Stufe hat (Tasks.PetWaiting). Ohne gerufenen Begleiter
    -- kennt Mentor weder seine Stufe noch, was er schon kann: Status "nopet".
    local missing, teach, waiting = Tasks.MissingSpells(t, state), Tasks.ToTeach(t, state), Tasks.PetWaiting(t, state)
    if #missing == 0 and #teach == 0 and #waiting == 0 then return "done" end
    if state.petLevel == nil and state.petNeed then return "nopet" end
    if #missing > 0 then return "unknown" end
    if #teach > 0 then return "teach" end
    return "petlevel"
  elseif t.kind == "trainer" then
    local unknown = false
    local known = knownCheck(t, state)
    for _, it in ipairs(t.items) do
      for _, id in ipairs(it.spells or {}) do
        local k = known and known(id)
        if k == false then return "open" end
        if k == nil then unknown = true end
      end
    end
    return unknown and "unknown" or "done"
  elseif t.kind == "macro" then
    local e = state.macroExists and state.macroExists(t.macro)
    if e == nil then return "unknown" end
    if not e then return "open" end
    local bar = state.macroOnBar and state.macroOnBar(t.macro)
    if bar == false then return "open" end
    return "done"
  end
  return "unknown"
end

-- Offene fällige Aufgaben, älteste zuerst. Aufgaben ohne Auskunft zählen als offen.
function Tasks.Open(g, tasks, state)
  local out = {}
  for _, t in ipairs(Tasks.Due(g, tasks, state.level)) do
    local s = Tasks.Status(t, state)
    if s ~= "done" then t.status = s; out[#out + 1] = t end
  end
  return out
end

-- Reicht die Stufe des Begleiters für diese Begleiter-Fähigkeit? true, wenn das Spiel keine Auskunft gibt
-- (kein Begleiter da oder nötige Stufe unbekannt): dann entscheidet der Status "nopet" bzw. das Spiel selbst.
local function petReady(id, state)
  local need = state.petNeed and state.petNeed(id)
  if type(need) ~= "number" or type(state.petLevel) ~= "number" then return true, need end
  return need <= state.petLevel, need
end

-- Einzelne Zauber einer Lehrer-Aufgabe, die noch fehlen (für die Anzeige „noch zu lernen“).
-- Bei Begleiter-Fähigkeiten: noch nicht gekauft (weder gekauft noch dem Begleiter beigebracht) und für die Stufe
-- des Begleiters schon zu haben. Was auf eine höhere Begleiterstufe wartet, liefert Tasks.PetWaiting.
function Tasks.MissingSpells(t, state)
  local out = {}
  local known = knownCheck(t, state)
  for _, it in ipairs(t.items or {}) do
    for _, id in ipairs(it.spells or {}) do
      local have = known and known(id) == true
      if not have and t.kind == "pet" and state.petBought then have = state.petBought(id) == true end
      if not have and (t.kind ~= "pet" or petReady(id, state)) then out[#out + 1] = id end
    end
  end
  return out
end

-- Begleiter-Fähigkeiten, die der Jäger schon gekauft, dem Begleiter aber noch nicht beigebracht hat
-- (nur solche, für die der Begleiter alt genug ist).
function Tasks.ToTeach(t, state)
  local out = {}
  if t.kind ~= "pet" or not state.petBought then return out end
  for _, it in ipairs(t.items or {}) do
    for _, id in ipairs(it.spells or {}) do
      if state.petBought(id) == true and not (state.petKnown and state.petKnown(id) == true) and petReady(id, state) then
        out[#out + 1] = id
      end
    end
  end
  return out
end

-- Begleiter-Fähigkeiten einer Aufgabe, für die der Begleiter noch zu jung ist (noch nicht beigebracht).
-- Gibt (Liste der Zauber-IDs, niedrigste nötige Begleiterstufe) zurück; leer ohne Begleiter oder ohne Stufenangabe.
function Tasks.PetWaiting(t, state)
  local out, minNeed = {}, nil
  if t.kind ~= "pet" then return out end
  for _, it in ipairs(t.items or {}) do
    for _, id in ipairs(it.spells or {}) do
      local knows = state.petKnown and state.petKnown(id) == true
      local ready, need = petReady(id, state)
      if not knows and not ready then
        out[#out + 1] = id
        if not minNeed or need < minNeed then minNeed = need end
      end
    end
  end
  return out, minNeed
end

-- Alles, was der Guide zu einer Stufe sagt (für das Stufenbuch).
function Tasks.Level(g, level)
  local res = { level = level, trainer = {}, pet = {}, macros = {}, tips = {} }
  local key = level >= 10 and g.talentOrder and g.talentOrder[level - 9]
  if key then
    local n = 0
    for i = 1, level - 9 do if g.talentOrder[i] == key then n = n + 1 end end
    for _, t in ipairs(g.talents or {}) do if t.key == key then res.talent = t; res.rank = n end end
  end
  for _, lv in ipairs(g.trainer or {}) do if lv.level == level then res.trainer = lv.items end end
  for _, lv in ipairs(g.petAbilities or {}) do if lv.level == level then res.pet = lv.items end end
  for _, m in ipairs(g.macros or {}) do if m.level == level then res.macros[#res.macros + 1] = m end end
  for _, tp in ipairs(g.tips or {}) do if tp.level == level then res.tips[#res.tips + 1] = tp end end
  return res
end
