-- Mentor: alles, was aus dem Spiel gelesen oder im Spiel getan wird.
-- Jede Spielfunktion wird vorsichtig aufgerufen: fehlt sie in Forever, liefert Mentor „unbekannt“ statt eines Fehlers.
local _, ns = ...
local Game = {}
ns.Game = Game
local Try = ns.Util.Try

-- Spieler -------------------------------------------------------------------

function Game.Level() return UnitLevel("player") or 1 end
function Game.Class() local _, token = UnitClass("player"); return token end
function Game.ClassName() local name = UnitClass("player"); return name end
-- Volk als Kennung des Guide-Formats (HUMAN, NIGHTELF, UNDEAD …); nil, wenn das Spiel nichts liefert.
function Game.Race()
  if not UnitRace then return nil end
  local _, token = UnitRace("player")
  if type(token) ~= "string" then return nil end
  token = token:upper()
  if token == "SCOURGE" then token = "UNDEAD" end
  return token
end
function Game.InCombat() return InCombatLockdown and InCombatLockdown() or false end

-- Zauber -----------------------------------------------------------------

-- Kennt der Spieler (oder mit bank = Enum.SpellBookSpellBank.Pet der Begleiter) den Zauber?
-- C_SpellBook.IsSpellKnown fragt, ob der Zauber gelernt ist, IsSpellInSpellBook, ob er im Zauberbuch steht
-- (ohne Überschreibungen durch Talente). Beides zusammen deckt ab, was früher IsPlayerSpell und IsSpellKnown taten.
local function spellBookKnows(id, bank)
  if not (C_SpellBook and C_SpellBook.IsSpellKnown) then return nil end
  local ok, r = pcall(C_SpellBook.IsSpellKnown, id, bank)
  if ok and r then return true end
  if C_SpellBook.IsSpellInSpellBook then
    local ok2, r2 = pcall(C_SpellBook.IsSpellInSpellBook, id, bank, false)
    if ok2 and r2 then return true end
  end
  -- Nicht „ok and false or nil“: das ergibt in Lua immer nil, nie false.
  if ok then return false end
  return nil
end

-- true/false, oder nil, wenn das Spiel keine Auskunft gibt.
function Game.SpellKnown(id)
  local bank = Enum and Enum.SpellBookSpellBank and Enum.SpellBookSpellBank.Player
  return spellBookKnows(id, bank)
end

function Game.SpellExists(id)
  if C_Spell and C_Spell.DoesSpellExist then
    local ok, r = pcall(C_Spell.DoesSpellExist, id)
    if ok then return r and true or false end
  end
  return nil
end

-- Zauberdaten, die Mentor beim Spiel angefordert hat: "waiting" bis SPELL_DATA_LOAD_RESULT kommt, dann "done".
local requested = {}
local function request(id)
  if requested[id] then return end
  requested[id] = "waiting"
  if C_Spell and C_Spell.RequestLoadSpellData then pcall(C_Spell.RequestLoadSpellData, id) end
end

-- Für SPELL_DATA_LOAD_RESULT: true, wenn Mentor auf genau diesen Zauber gewartet hat. Daten, die andere Addons
-- oder Tooltips anfordern, lösen so kein Neuzeichnen aus.
function Game.SpellDataArrived(id)
  if requested[id] ~= "waiting" then return false end
  requested[id] = "done"
  return true
end

-- Name des Zaubers in der Sprache des Clients, ohne Rang. nil, solange das Spiel ihn noch nicht geladen hat.
function Game.SpellName(id)
  local name
  if C_Spell and C_Spell.GetSpellName then name = Try(C_Spell.GetSpellName, id) end
  if not name or name == "" then request(id); return nil end
  return name
end

-- Rang-Text, z. B. „Rang 3“, wie ihn das Spiel zeigt (kann leer sein).
function Game.SpellRank(id)
  local sub
  if C_Spell and C_Spell.GetSpellSubtext then sub = Try(C_Spell.GetSpellSubtext, id) end
  return sub or ""
end

function Game.SpellIcon(id)
  if C_Spell and C_Spell.GetSpellTexture then return Try(C_Spell.GetSpellTexture, id) end
  return nil
end

-- „Name (Rang 3)“ oder Ersatztext, solange der Name lädt.
function Game.SpellLabel(id)
  local name = Game.SpellName(id)
  if not name then return ns.L.SPELL_LOADING:format(id) end
  local rank = Game.SpellRank(id)
  if rank ~= "" then return name .. " (" .. rank .. ")" end
  return name
end

-- Talente ------------------------------------------------------------------
-- Mentor liest die Talentbäume über C_Traits und ordnet die Talente des Guides über ihren Namen zu
-- (Spielname in Client-Sprache gegen die Namen im Guide). Gefundene Zuordnungen merkt es sich je Klasse.

local function norm(s)
  s = tostring(s or ""):lower()
  s = s:gsub("^verb%.%s*", "verb "):gsub("^verbessert%a*%s+", "verb ")
  s = s:gsub("^improved%s+", "imp ")
  s = s:gsub("[%s%p]+", " "):gsub("^%s+", ""):gsub("%s+$", "")
  return s
end
Game.NormName = norm

local function activeConfig()
  if not C_Traits then return nil end
  if C_ClassTalents and C_ClassTalents.GetActiveConfigID then
    local cfg = Try(C_ClassTalents.GetActiveConfigID)
    if cfg then return cfg end
  end
  return nil
end

-- Liest alle Talentknoten: { nodeID, name, spellID, rank, max, posX, posY }. nil, wenn das Spiel nichts liefert.
function Game.ReadTalents()
  local cfg = activeConfig()
  if not cfg or not C_Traits.GetConfigInfo then return nil end
  local info = Try(C_Traits.GetConfigInfo, cfg)
  if not info or not info.treeIDs then return nil end
  local out = {}
  for _, treeID in ipairs(info.treeIDs) do
    local nodes = Try(C_Traits.GetTreeNodes, treeID) or {}
    for _, nodeID in ipairs(nodes) do
      local n = Try(C_Traits.GetNodeInfo, cfg, nodeID)
      if n and n.ID and n.ID ~= 0 and n.entryIDs and n.entryIDs[1] then
        local e = Try(C_Traits.GetEntryInfo, cfg, n.entryIDs[1])
        local d = e and e.definitionID and Try(C_Traits.GetDefinitionInfo, e.definitionID)
        local spellID = d and (d.spellID or d.overriddenSpellID)
        local name = (d and d.overrideName and d.overrideName ~= "" and d.overrideName) or (spellID and Game.SpellName(spellID))
        out[#out + 1] = { nodeID = nodeID, treeID = treeID, name = name, spellID = spellID,
          rank = n.activeRank or n.currentRank or 0, max = n.maxRanks or 0, posX = n.posX, posY = n.posY }
      end
    end
  end
  if #out == 0 then return nil end
  return out
end

local cache = { time = 0 }
function Game.InvalidateTalents() cache.time = 0; cache.list = nil end

-- Die Spieldaten von Forever enthalten einzelne Knoten mit unmöglicher Position (z. B. posX 102800 statt 10280,
-- verwaiste Doppel mit derselben Zauber-ID). Solche Knoten bekommen odd = true: Position mehr als dreimal so groß
-- wie der Median ihres Baums.
local function median(list)
  if #list == 0 then return nil end
  table.sort(list)
  return list[math.floor((#list + 1) / 2)]
end
function Game.MarkOddTalentNodes(list)
  local xs, ys = {}, {}
  for _, t in ipairs(list) do
    local tree = t.treeID or 0
    xs[tree], ys[tree] = xs[tree] or {}, ys[tree] or {}
    if type(t.posX) == "number" then table.insert(xs[tree], t.posX) end
    if type(t.posY) == "number" then table.insert(ys[tree], t.posY) end
  end
  local mx, my = {}, {}
  for tree in pairs(xs) do mx[tree], my[tree] = median(xs[tree]), median(ys[tree]) end
  for _, t in ipairs(list) do
    local tree = t.treeID or 0
    local x, y = t.posX, t.posY
    t.odd = (type(x) == "number" and mx[tree] and mx[tree] > 0 and x > 3 * mx[tree])
      or (type(y) == "number" and my[tree] and my[tree] > 0 and y > 3 * my[tree]) or nil
  end
  return list
end

local function talentList()
  local now = GetTime and GetTime() or 0
  if cache.list and now - cache.time < 2 then return cache.list end
  cache.list = Game.ReadTalents()
  cache.time = now
  cache.byNode = {}
  cache.byName = {}
  cache.bySpell = {}
  Game.MarkOddTalentNodes(cache.list or {})
  -- Bei doppelter Zauber-ID oder doppeltem Namen gewinnt der Knoten mit gültiger Position.
  local function put(tbl, k, t)
    local old = tbl[k]
    if not old or (old.odd and not t.odd) then tbl[k] = t end
  end
  for _, t in ipairs(cache.list or {}) do
    cache.byNode[t.nodeID] = t
    if t.spellID then put(cache.bySpell, t.spellID, t) end
    if t.name then put(cache.byName, norm(t.name), t) end
  end
  return cache.list
end

-- Knoten zu einem Guide-Talent: gemerkte Zuordnung, sonst über die Zauber-ID (Feld spell), sonst über den Namen in einer der Sprachen des Guides.
function Game.TalentNode(talent, class)
  if not talentList() then return nil end
  local map = MentorForeverDB and MentorForeverDB.talentMap
  local key = (class or Game.Class()) .. ":" .. tostring(talent.key) .. ":" .. tostring(talent.tree) .. ":" .. tostring(talent.row) .. ":" .. tostring(talent.col)
  local nodeID = map and map[key]
  if nodeID and cache.byNode[nodeID] then return cache.byNode[nodeID] end
  -- Zauber-ID der Talent-Definition: sprachunabhängig, daher zuerst
  if talent.spell and cache.bySpell[talent.spell] then
    local hit = cache.bySpell[talent.spell]
    if map then map[key] = hit.nodeID end
    return hit
  end
  if type(talent.name) == "table" then
    for _, n in pairs(talent.name) do
      local hit = cache.byName[norm(n)]
      if hit then
        if map then map[key] = hit.nodeID end
        return hit
      end
    end
  end
  return nil
end

-- Rang eines Guide-Talents; nil, wenn das Spiel oder die Zuordnung keine Auskunft gibt.
function Game.TalentRank(talent)
  local n = Game.TalentNode(talent)
  return n and n.rank or nil
end

-- Makros -----------------------------------------------------------------

Game.MACRO_NAME_MAX = 16
Game.MACRO_BODY_MAX = 255
local DEFAULT_ICON = 134400 -- Fragezeichen; mit #showtooltip zeigt das Spiel das Zaubersymbol

function Game.MacroName(m)
  local name = ns.Util.Text(m.name)
  if #name > Game.MACRO_NAME_MAX then
    -- UTF-8-sicher kürzen
    local cut = name:sub(1, Game.MACRO_NAME_MAX)
    while #cut > 0 and cut:byte(#cut) >= 0x80 and cut:byte(#cut) < 0xC0 do cut = cut:sub(1, -2) end
    if #cut > 0 and cut:byte(#cut) >= 0xC0 then cut = cut:sub(1, -2) end
    name = cut
  end
  return name
end

-- Makro-Text mit Zaubernamen in Client-Sprache. Gibt (text) oder (nil, grund) zurück.
function Game.MacroBody(m)
  local missing
  local body = m.body:gsub("{spell:(%d+)}", function(id)
    local name = Game.SpellName(tonumber(id))
    if not name then missing = id; return "" end
    return name
  end)
  if missing then return nil, "loading" end
  if #body > Game.MACRO_BODY_MAX then return nil, "toolong" end
  return body
end

-- Symbol für CreateMacro/EditMacro: immer eine Datei-ID. Ein voller Pfad („Interface\\Icons\\…“) ergibt im Spiel
-- einen leeren Rahmen; Symbolnamen werden deshalb über GetFileIDFromPath in eine ID umgerechnet.
function Game.MacroIcon(m)
  if type(m.icon) == "number" then return m.icon end
  if type(m.icon) == "string" and m.icon:match("^[%w_]+$") and GetFileIDFromPath then
    local id = Try(GetFileIDFromPath, "Interface\\Icons\\" .. m.icon)
    if type(id) == "number" and id > 0 then return id end
  end
  return DEFAULT_ICON
end
local macroIcon = Game.MacroIcon

-- Alle Namen, unter denen das Makro bestehen kann (jede Sprache des Guides, gekürzt).
local function candidateNames(m)
  local out, seen = {}, {}
  local saved = ns.Util.Text
  for _, v in pairs(type(m.name) == "table" and m.name or {}) do
    local n = Game.MacroName({ name = v })
    if not seen[n] then seen[n] = true; out[#out + 1] = n end
  end
  local cur = Game.MacroName(m)
  if not seen[cur] then table.insert(out, 1, cur) end
  return out
end

function Game.FindMacro(m)
  if not GetMacroIndexByName then return nil end
  for _, n in ipairs(candidateNames(m)) do
    local idx = GetMacroIndexByName(n)
    if idx and idx > 0 then return idx end
  end
  return nil
end

-- Welche Makros Mentor selbst angelegt hat: Schlüssel des Guide-Makros → Name, unter dem es angelegt wurde.
-- Je Charakter gespeichert; nur diese Makros darf Mentor ändern (eigene Makros gleichen Namens nie).
local function ownedMacros()
  if not MentorForeverCharDB then return nil end
  if type(MentorForeverCharDB.guideMacros) ~= "table" then MentorForeverCharDB.guideMacros = {} end
  return MentorForeverCharDB.guideMacros
end

-- Gehört das Makro an Stelle idx zu Mentor? Ja, wenn Mentor es unter diesem Namen für diesen Schlüssel angelegt hat,
-- oder wenn sein Text genau dem entspricht, was Mentor anlegen würde (Makros aus Version 1.0.0, die Mentor sich
-- noch nicht gemerkt hat, und kontoweite Makros von einem anderen Charakter). Solche Makros merkt sich Mentor dann.
local function ownsMacro(m, idx)
  if not (idx and GetMacroInfo) then return false end
  local name, _, body = GetMacroInfo(idx)
  local owned = ownedMacros()
  if owned and m.key and name and owned[m.key] == name then return true end
  local want = m.body and Game.MacroBody(m)
  if want and type(body) == "string" and body == want then
    if owned and m.key and name then owned[m.key] = name end
    return true
  end
  return false
end

-- Wie ownsMacro, zählt aber auch das Mentor-Makro, das m laut Guide ersetzt (gleicher Name möglich, z. B. „Angriff“).
local function replacedMacro(m, guide)
  if not (m.replaces and guide) then return nil end
  for _, old in ipairs(guide.macros or {}) do if old.key == m.replaces then return old end end
  return nil
end
local function ownsForGuide(m, idx, guide)
  if ownsMacro(m, idx) then return true end
  local old = replacedMacro(m, guide)
  return old ~= nil and ownsMacro(old, idx)
end

-- Gibt es ein eigenes Makro des Spielers mit dem Namen dieses Guide-Makros? Dann fasst Mentor es nicht an.
function Game.MacroTaken(m, guide)
  local idx = Game.FindMacro(m)
  return idx ~= nil and not ownsForGuide(m, idx, guide)
end

-- Gibt es das Makro schon (von Mentor angelegt) mit allen seinen Zaubern? true/false, nil ohne Auskunft.
-- Ein eigenes Makro des Spielers mit gleichem Namen zählt nicht.
function Game.MacroExists(m)
  if not GetMacroIndexByName then return nil end
  local idx = Game.FindMacro(m)
  if not idx or not ownsMacro(m, idx) then return false end
  local _, _, body = GetMacroInfo(idx)
  body = body or ""
  for id in m.body:gmatch("{spell:(%d+)}") do
    local name = Game.SpellName(tonumber(id))
    if name and not body:find(name, 1, true) then return false end
  end
  return true
end

-- Liegt das Makro auf einer Aktionsleiste? true/false, nil ohne Auskunft (Spiel bietet die Abfrage nicht).
-- Aktionsplätze 1 bis 180 umfassen alle Leisten. Ergebnis wird bis zur nächsten Änderung gemerkt.
Game.ACTION_SLOTS = 180
local onBarCache
function Game.InvalidateActionBars() onBarCache = nil end
function Game.MacroOnBar(m)
  if not (GetActionInfo and GetMacroIndexByName) then return nil end
  local idx = Game.FindMacro(m)
  if not idx then return false end
  if not onBarCache then
    onBarCache = { index = {}, name = {} }
    for slot = 1, Game.ACTION_SLOTS do
      local kind, id = GetActionInfo(slot)
      if kind == "macro" then
        if type(id) == "number" then onBarCache.index[id] = true end
        local text = GetActionText and GetActionText(slot)
        if type(text) == "string" and text ~= "" then onBarCache.name[text] = true end
      end
    end
  end
  if onBarCache.index[idx] then return true end
  local name = GetMacroInfo and GetMacroInfo(idx)
  return name ~= nil and onBarCache.name[name] == true
end

-- Legt das Makro an oder aktualisiert es. Ein Makro, das ein anderes ersetzt, übernimmt dessen Platz.
-- Gibt (index) oder (nil, grund) zurück: combat, loading, toolong, full, api, taken (eigenes Makro gleichen Namens).
function Game.EnsureMacro(m, guide)
  if Game.InCombat() then return nil, "combat" end
  if not (CreateMacro and EditMacro and GetMacroIndexByName) then return nil, "api" end
  local body, why = Game.MacroBody(m)
  if not body then return nil, why end
  local name = Game.MacroName(m)
  local idx = Game.FindMacro(m)
  -- Eigenes Makro des Spielers mit diesem Namen: nicht überschreiben, nichts anlegen (sonst zwei gleichnamige).
  if idx and not ownsForGuide(m, idx, guide) then return nil, "taken" end
  local owned = ownedMacros()
  local old = replacedMacro(m, guide)
  if old then
    -- Das ersetzte Mentor-Makro übernimmt den Platz; ein eigenes Makro gleichen Namens bleibt stehen.
    local oldIdx = idx or Game.FindMacro(old)
    if oldIdx and ownsMacro(old, oldIdx) then
      idx = oldIdx
      if owned then owned[old.key] = nil end
    end
  end
  if idx then
    local ok, res = pcall(EditMacro, idx, name, macroIcon(m), body)
    if not ok then return nil, "api" end
    if owned and m.key then owned[m.key] = name end
    return res or idx
  end
  local _, numChar = GetNumMacros()
  local maxChar = MAX_CHARACTER_MACROS or 18
  local perChar = (numChar or 0) < maxChar
  if not perChar then
    local numAcc = GetNumMacros()
    if (numAcc or 0) >= (MAX_ACCOUNT_MACROS or 120) then return nil, "full" end
  end
  local ok, res = pcall(CreateMacro, name, macroIcon(m), body, perChar)
  if not ok or not res then return nil, "full" end
  if owned and m.key then owned[m.key] = name end
  return res
end

-- Makro an den Mauszeiger hängen, damit man es in die Leiste ziehen kann.
function Game.PickupMacro(m, guide)
  local idx, why = Game.EnsureMacro(m, guide)
  if not idx then return nil, why end
  if PickupMacro then PickupMacro(idx) end
  return idx
end

-- Begleiter ---------------------------------------------------------------

-- Stufe des aktiven Begleiters oder nil (kein Begleiter da).
function Game.PetLevel()
  if not (UnitExists and UnitExists("pet")) then return nil end
  local lv = UnitLevel and UnitLevel("pet")
  if type(lv) == "number" and lv > 0 then return lv end
  return nil
end

-- Kennung des gerufenen Begleiters für das, was er gelernt hat: Name und Tierfamilie, oder nil ohne Begleiter.
-- Name und Familie bleiben beim Wegschicken und Rufen gleich; ob Forever eine dauerhafte Kennung (GUID) je Tier
-- liefert, ist noch zu prüfen. Zwei gleichnamige Tiere derselben Familie teilen sich daher die Liste.
function Game.PetKey()
  if not (UnitExists and UnitExists("pet")) then return nil end
  local name = UnitName and UnitName("pet")
  if type(name) ~= "string" or name == "" or name == UNKNOWNOBJECT then return nil end
  local family = UnitCreatureFamily and UnitCreatureFamily("pet")
  return name .. "|" .. tostring(family or "")
end

-- Liste der Fähigkeiten, die der gerufene Begleiter gelernt hat (Zauber-ID → true), oder nil ohne Begleiter.
-- Bis Version 1.0.0 merkte sich Mentor das je Charakter (petLearned); diese Liste geht einmalig an den ersten
-- Begleiter, den Mentor danach sieht, denn sie stammt fast immer von ihm.
local function petLearned(create)
  local char = MentorForeverCharDB
  local key = Game.PetKey()
  if not (char and key) then return nil end
  if type(char.petsLearned) ~= "table" then char.petsLearned = {} end
  if type(char.petLearned) == "table" then
    if not char.petsLearned[key] then char.petsLearned[key] = char.petLearned end
    char.petLearned = nil
  end
  if create and type(char.petsLearned[key]) ~= "table" then char.petsLearned[key] = {} end
  return char.petsLearned[key]
end
Game.PetLearnedList = petLearned

-- Kann der gerufene Begleiter diese Fähigkeit? true oder nil, nie false: Ob ein Rang erlernt ist, verrät das Spiel
-- nicht sicher. Mentor merkt sich deshalb je Begleiter, was die Wildtierausbildung als erlernt zeigt
-- (Game.RememberPetAbility), und schaut zusätzlich ins Zauberbuch des Jägers und des Begleiters.
-- Ohne gerufenen Begleiter: nil (Mentor weiß nicht, welches Tier gemeint ist).
function Game.PetAbilityKnown(id)
  local seen = petLearned(false)
  if type(seen) == "table" and seen[id] then return true end
  if Game.SpellKnown(id) == true then return true end
  local pet = Enum and Enum.SpellBookSpellBank and Enum.SpellBookSpellBank.Pet
  if pet and Game.PetLevel() and spellBookKnows(id, pet) then return true end
  return nil
end

function Game.RememberPetAbility(id)
  if type(id) ~= "number" then return end
  local list = petLearned(true)
  if list then list[id] = true end
end

-- Nötige Begleiterstufe einer Begleiter-Fähigkeit aus dem Datenmodul (petLevel), oder nil, wenn unbekannt.
function Game.PetAbilityLevel(id)
  local info = ns.Data and ns.Data.PetAbility and ns.Data.PetAbility(id)
  return info and type(info.petLevel) == "number" and info.petLevel or nil
end

-- Hat der Jäger diese Begleiter-Fähigkeit schon beim Tierausbilder gekauft (oder beim Zähmen gelernt)?
-- true oder nil. Quelle: was Mentor beim Tierausbilder gesehen hat (erlernt oder als erfüllte Voraussetzung eines
-- höheren Rangs). Kann der Begleiter sie schon, ist sie erst recht gekauft.
function Game.PetAbilityBought(id)
  local seen = MentorForeverCharDB and MentorForeverCharDB.petBought
  if type(seen) == "table" and seen[id] then return true end
  if Game.PetAbilityKnown(id) then return true end
  return nil
end

function Game.RememberPetBought(id)
  if not (MentorForeverCharDB and type(id) == "number") then return end
  if type(MentorForeverCharDB.petBought) ~= "table" then MentorForeverCharDB.petBought = {} end
  MentorForeverCharDB.petBought[id] = true
end

-- Gesamtzustand für die Aufgaben (siehe Tasks.Status)
function Game.State()
  return {
    level = Game.Level(),
    petLevel = Game.PetLevel(),
    petNeed = Game.PetAbilityLevel,
    spellKnown = Game.SpellKnown,
    petKnown = Game.PetAbilityKnown,
    petBought = Game.PetAbilityBought,
    talentRank = Game.TalentRank,
    macroExists = Game.MacroExists,
    macroOnBar = Game.MacroOnBar,
  }
end
