-- Mentor: everything that is read from the game or done in the game.
-- Every game function is called defensively: if Forever lacks it, Mentor returns "unknown" instead of an error.
local _, ns = ...
local Game = {}
ns.Game = Game
local Try = ns.Util.Try

-- Player -------------------------------------------------------------------

function Game.Level() return UnitLevel("player") or 1 end
function Game.Class() local _, token = UnitClass("player"); return token end
function Game.ClassName() local name = UnitClass("player"); return name end
-- Race as a guide format ID (HUMAN, NIGHTELF, UNDEAD ...); nil if the game returns nothing.
function Game.Race()
  if not UnitRace then return nil end
  local _, token = UnitRace("player")
  if type(token) ~= "string" then return nil end
  token = token:upper()
  if token == "SCOURGE" then token = "UNDEAD" end
  return token
end
function Game.InCombat() return InCombatLockdown and InCombatLockdown() or false end

-- Spells -----------------------------------------------------------------

-- Does the player (or, with bank = Enum.SpellBookSpellBank.Pet, the pet) know the spell?
-- C_SpellBook.IsSpellKnown asks whether the spell is learned, IsSpellInSpellBook whether it is in the spellbook
-- (without talent overrides). Together they cover what IsPlayerSpell and IsSpellKnown used to do.
local function spellBookKnows(id, bank)
  if not (C_SpellBook and C_SpellBook.IsSpellKnown) then return nil end
  local ok, r = pcall(C_SpellBook.IsSpellKnown, id, bank)
  if ok and r then return true end
  if C_SpellBook.IsSpellInSpellBook then
    local ok2, r2 = pcall(C_SpellBook.IsSpellInSpellBook, id, bank, false)
    if ok2 and r2 then return true end
  end
  -- Not "ok and false or nil": in Lua that always gives nil, never false.
  if ok then return false end
  return nil
end

-- true/false, or nil if the game gives no answer.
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

-- Spell data Mentor requested from the game: "waiting" until SPELL_DATA_LOAD_RESULT arrives, then "done".
local requested = {}
local function request(id)
  if requested[id] then return end
  requested[id] = "waiting"
  if C_Spell and C_Spell.RequestLoadSpellData then pcall(C_Spell.RequestLoadSpellData, id) end
end

-- For SPELL_DATA_LOAD_RESULT: true if Mentor was waiting for exactly this spell, so data requested by other addons
-- or tooltips does not trigger a redraw.
function Game.SpellDataArrived(id)
  if requested[id] ~= "waiting" then return false end
  requested[id] = "done"
  return true
end

-- Spell name in the client language, without rank. nil while the game has not loaded it yet.
function Game.SpellName(id)
  local name
  if C_Spell and C_Spell.GetSpellName then name = Try(C_Spell.GetSpellName, id) end
  if not name or name == "" then request(id); return nil end
  return name
end

-- Rank text as the game shows it, e.g. "Rank 3" (may be empty).
function Game.SpellRank(id)
  local sub
  if C_Spell and C_Spell.GetSpellSubtext then sub = Try(C_Spell.GetSpellSubtext, id) end
  return sub or ""
end

function Game.SpellIcon(id)
  if C_Spell and C_Spell.GetSpellTexture then return Try(C_Spell.GetSpellTexture, id) end
  return nil
end

-- "Name (Rank 3)", or a placeholder text while the name is loading.
function Game.SpellLabel(id)
  local name = Game.SpellName(id)
  if not name then return ns.L.SPELL_LOADING:format(id) end
  local rank = Game.SpellRank(id)
  if rank ~= "" then return name .. " (" .. rank .. ")" end
  return name
end

-- Talents ------------------------------------------------------------------
-- Mentor reads the talent trees via C_Traits and matches the guide's talents by name
-- (game name in the client language against the names in the guide). Matches found are remembered per class.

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

-- Reads all talent nodes: { nodeID, name, spellID, rank, max, posX, posY }. nil if the game returns nothing.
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
        local name = (d and d.overrideName and d.overrideName ~= "" and d.overrideName)
          or (spellID and Game.SpellName(spellID))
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

-- Forever's game data contains a few nodes with impossible positions (e.g. posX 102800 instead of 10280,
-- orphaned duplicates with the same spell ID). Such nodes get odd = true: position more than three times
-- the median of their tree.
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
  -- With a duplicate spell ID or name, the node with a valid position wins.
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

-- Node for a guide talent: remembered match, else by spell ID (field spell), else by name in one of the
-- guide's languages.
function Game.TalentNode(talent, class)
  if not talentList() then return nil end
  local map = MentorForeverDB and MentorForeverDB.talentMap
  local key = (class or Game.Class()) .. ":" .. tostring(talent.key) .. ":" .. tostring(talent.tree)
    .. ":" .. tostring(talent.row) .. ":" .. tostring(talent.col)
  local nodeID = map and map[key]
  if nodeID and cache.byNode[nodeID] then return cache.byNode[nodeID] end
  -- Spell ID of the talent definition: language-independent, so try it first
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

-- All talent nodes of the character { nodeID, name, spellID, rank, ... } or nil (game gives no answer).
function Game.TalentNodes()
  return talentList()
end

-- Rank of a guide talent; nil if the game or the match gives no answer.
function Game.TalentRank(talent)
  local n = Game.TalentNode(talent)
  return n and n.rank or nil
end

-- Macros -----------------------------------------------------------------

Game.MACRO_NAME_MAX = 16
Game.MACRO_BODY_MAX = 255
local DEFAULT_ICON = 134400 -- question mark; with #showtooltip the game shows the spell icon

function Game.MacroName(m)
  local name = ns.Util.Text(m.name)
  if #name > Game.MACRO_NAME_MAX then
    -- Shorten without splitting a UTF-8 character
    local cut = name:sub(1, Game.MACRO_NAME_MAX)
    while #cut > 0 and cut:byte(#cut) >= 0x80 and cut:byte(#cut) < 0xC0 do cut = cut:sub(1, -2) end
    if #cut > 0 and cut:byte(#cut) >= 0xC0 then cut = cut:sub(1, -2) end
    name = cut
  end
  return name
end

-- Macro text with spell names in the client language. Returns (text) or (nil, reason).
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

-- Icon for CreateMacro/EditMacro: always a file ID. A full path ("Interface\\Icons\\...") gives an empty frame
-- in the game, so icon names are converted to an ID via GetFileIDFromPath.
function Game.MacroIcon(m)
  if type(m.icon) == "number" then return m.icon end
  if type(m.icon) == "string" and m.icon:match("^[%w_]+$") and GetFileIDFromPath then
    local id = Try(GetFileIDFromPath, "Interface\\Icons\\" .. m.icon)
    if type(id) == "number" and id > 0 then return id end
  end
  return DEFAULT_ICON
end
local macroIcon = Game.MacroIcon

-- All names the macro may exist under (each language of the guide, shortened).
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

-- Which macros Mentor created itself: guide macro key -> name it was created under.
-- Saved per character; Mentor may only change these macros (never the player's own macros of the same name).
local function ownedMacros()
  if not MentorForeverCharDB then return nil end
  if type(MentorForeverCharDB.guideMacros) ~= "table" then MentorForeverCharDB.guideMacros = {} end
  return MentorForeverCharDB.guideMacros
end

-- Forgets remembered Mentor macros that no longer exist (deleted or renamed by the player). Otherwise a macro the
-- player later creates under the same name would count as Mentor's and could be overwritten. Called on UPDATE_MACROS.
-- With no macros at all (also before the game has loaded them at login) nothing is forgotten.
function Game.ForgetMissingMacros()
  local owned = ownedMacros()
  if not (owned and GetMacroIndexByName and GetNumMacros) then return end
  local numAcc, numChar = GetNumMacros()
  if (numAcc or 0) + (numChar or 0) == 0 then return end
  for key, name in pairs(owned) do
    local idx = GetMacroIndexByName(name)
    if not idx or idx == 0 then owned[key] = nil end
  end
end

-- Macro text in a comparable form: the game hands back a stored macro with its own line endings and may add a
-- line break at the end, so line endings, spaces at line ends and empty lines at the start and end do not count.
function Game.NormalizeMacroBody(body)
  if type(body) ~= "string" then return nil end
  body = body:gsub("\r\n?", "\n"):gsub("[ \t]+\n", "\n"):gsub("[ \t]+$", "")
  return (body:gsub("^\n+", ""):gsub("\n+$", ""))
end
local normalize = Game.NormalizeMacroBody

-- Does the macro at slot idx belong to Mentor? Yes if Mentor created it under this name for this key,
-- or if its text is what Mentor would create (macros from version 1.0.0 that Mentor has not remembered yet,
-- and account-wide macros from another character). Mentor then remembers such macros.
local function ownsMacro(m, idx)
  if not (idx and GetMacroInfo) then return false end
  local name, _, body = GetMacroInfo(idx)
  local owned = ownedMacros()
  if owned and m.key and name and owned[m.key] == name then return true end
  local want = m.body and Game.MacroBody(m)
  if want and type(body) == "string" and normalize(body) == normalize(want) then
    if owned and m.key and name then owned[m.key] = name end
    return true
  end
  return false
end

-- Like ownsMacro, but also counts the Mentor macro that m replaces per the guide (may share the name, e.g.
-- "Attack").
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

-- For /mentor debug: how Mentor sees a guide macro ("missing", "mentor", "foreign"; plus the slot).
function Game.MacroOwnerInfo(m, guide)
  local idx = Game.FindMacro(m)
  if not idx then return "missing" end
  return ownsForGuide(m, idx, guide) and "mentor" or "foreign", idx
end

-- Does the player have an own macro with the name of this guide macro? Then Mentor leaves it alone.
function Game.MacroTaken(m, guide)
  local idx = Game.FindMacro(m)
  return idx ~= nil and not ownsForGuide(m, idx, guide)
end

-- Does the macro already exist (created by Mentor) with all its spells? true/false, nil without an answer.
-- A player's own macro with the same name does not count.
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

-- Is the macro on an action bar? true/false, nil without an answer (the game does not offer the query).
-- Action slots 1 to 180 cover all bars. The result is cached until the next change.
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

-- Macro slots per character and per account. Forever's macro UI reads Constants.MacroConsts (30 and 120, checked in the
-- 1.60.1.71427 UI source, Blizzard_MacroUI and MacroConstantsDocumentation); the old
-- globals are only a fallback.
function Game.MacroLimits()
  local c = Constants and Constants.MacroConsts
  local maxChar = (c and c.MAX_CHARACTER_MACROS) or MAX_CHARACTER_MACROS or 30
  local maxAcc = (c and c.MAX_ACCOUNT_MACROS) or MAX_ACCOUNT_MACROS or 120
  return maxChar, maxAcc
end

-- Creates or updates the macro. A macro that replaces another one takes over its slot.
-- Returns (index) or (nil, reason): combat, loading, toolong, full, api, taken (own macro of the same name).
function Game.EnsureMacro(m, guide)
  if Game.InCombat() then return nil, "combat" end
  if not (CreateMacro and EditMacro and GetMacroIndexByName) then return nil, "api" end
  local body, why = Game.MacroBody(m)
  if not body then return nil, why end
  local name = Game.MacroName(m)
  local idx = Game.FindMacro(m)
  -- The player's own macro with this name: do not overwrite and do not create one (else two share the name).
  if idx and not ownsForGuide(m, idx, guide) then return nil, "taken" end
  local owned = ownedMacros()
  local old = replacedMacro(m, guide)
  if old then
    -- The replaced Mentor macro hands over its slot; a player's own macro of the same name stays.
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
  local maxChar, maxAcc = Game.MacroLimits()
  local perChar = (numChar or 0) < maxChar
  if not perChar then
    local numAcc = GetNumMacros()
    if (numAcc or 0) >= maxAcc then return nil, "full" end
  end
  local ok, res = pcall(CreateMacro, name, macroIcon(m), body, perChar)
  if not ok or not res then return nil, "full" end
  if owned and m.key then owned[m.key] = name end
  return res
end

-- Attach the macro to the cursor so it can be dragged onto a bar.
function Game.PickupMacro(m, guide)
  local idx, why = Game.EnsureMacro(m, guide)
  if not idx then return nil, why end
  if PickupMacro then PickupMacro(idx) end
  return idx
end

-- Pet ---------------------------------------------------------------

-- Level of the active pet, or nil (no pet out).
function Game.PetLevel()
  if not (UnitExists and UnitExists("pet")) then return nil end
  local lv = UnitLevel and UnitLevel("pet")
  if type(lv) == "number" and lv > 0 then return lv end
  return nil
end

-- Key of the summoned pet for what it has learned: name and pet family, or nil without a pet.
-- Name and family stay the same across dismiss and summon; whether Forever provides a lasting ID (GUID)
-- per pet is still to check. Two pets of the same name and family therefore share the list.
function Game.PetKey()
  if not (UnitExists and UnitExists("pet")) then return nil end
  local name = UnitName and UnitName("pet")
  if type(name) ~= "string" or name == "" or name == UNKNOWNOBJECT then return nil end
  local family = UnitCreatureFamily and UnitCreatureFamily("pet")
  return Game.PetKeyOf(name, family)
end

-- Key of any pet from its name and family name in the client language (as UnitCreatureFamily and the stable
-- give it), so pets in the stable share the list of the summoned pet.
function Game.PetKeyOf(name, family)
  return tostring(name) .. "|" .. tostring(family or "")
end

-- List of abilities the summoned pet has learned (spell ID -> true), or nil without a pet.
-- Up to version 1.0.0 Mentor kept this per character (petLearned); that list goes once to the first
-- pet Mentor sees afterwards, since it almost always came from that pet.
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

-- What Mentor remembers a pet has learned, by its key (Game.PetKeyOf), also for pets in the stable.
-- Returns the list (spell ID -> true) or nil.
function Game.PetLearnedByKey(key)
  local char = MentorForeverCharDB
  local list = char and type(char.petsLearned) == "table" and char.petsLearned[key]
  return type(list) == "table" and list or nil
end

-- Does the summoned pet know this ability? true or nil, never false: the game does not reliably tell
-- whether a rank is learned. So Mentor remembers per pet what the Beast Training window shows as learned
-- (Game.RememberPetAbility), and also checks the hunter's and the pet's spellbook.
-- Without a summoned pet: nil (Mentor does not know which beast is meant).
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

-- Pet level required for a pet ability, from the data module (petLevel), or nil if unknown.
function Game.PetAbilityLevel(id)
  local info = ns.Data and ns.Data.PetAbility and ns.Data.PetAbility(id)
  return info and type(info.petLevel) == "number" and info.petLevel or nil
end

-- Has the hunter already bought this pet ability from the pet trainer (or learned it by taming)?
-- true or nil. Source: what Mentor saw at the pet trainer (learned, or as a met prerequisite of a
-- higher rank). If the pet already knows it, it is certainly bought.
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

-- Overall state for the tasks (see Tasks.Status)
-- Items (key items of a guide) ---------------------------------------------------

-- Does the character carry the item in the bags or wear it? true/false, nil without an answer from the game.
function Game.HasItem(id)
  if type(id) ~= "number" or not (C_Item and C_Item.GetItemCount) then return nil end
  local n = Try(C_Item.GetItemCount, id)
  if type(n) ~= "number" then return nil end
  if n > 0 then return true end
  if C_Item.IsEquippedItem and Try(C_Item.IsEquippedItem, id) then return true end
  return false
end

-- Does the item exist in the game? true/false, nil without an answer.
function Game.ItemExists(id)
  if not (C_Item and C_Item.DoesItemExistByID) then return nil end
  local ok, v = pcall(C_Item.DoesItemExistByID, id)
  if not ok then return nil end
  return v and true or false
end

-- Name in the client language (nil until the game has loaded the item; it is requested then).
-- Each item is requested once, so an item the client cannot load does not cause a request on every redraw.
local itemRequested = {}
function Game.ItemName(id)
  if not (C_Item and C_Item.GetItemNameByID) then return nil end
  local name = Try(C_Item.GetItemNameByID, id)
  if not name and C_Item.RequestLoadItemDataByID and id and not itemRequested[id] then
    itemRequested[id] = true
    Try(C_Item.RequestLoadItemDataByID, id)
  end
  return name
end

function Game.ItemIcon(id)
  return C_Item and C_Item.GetItemIconByID and Try(C_Item.GetItemIconByID, id) or nil
end

-- Where the player has an item: "equipped", "bags", "bank" (needs the bank seen once this session), false,
-- or nil without an answer. For the gear list of the playstyle tab: worn beats carried beats stored.
function Game.ItemOwned(id)
  if type(id) ~= "number" or not (C_Item and C_Item.GetItemCount) then return nil end
  if C_Item.IsEquippedItem and Try(C_Item.IsEquippedItem, id) then return "equipped" end
  local bags = Try(C_Item.GetItemCount, id)
  if type(bags) ~= "number" then return nil end
  if bags > 0 then return "bags" end
  local all = Try(C_Item.GetItemCount, id, true)
  if type(all) == "number" and all > bags then return "bank" end
  return false
end

-- Item link for chat and the dressing room (nil until the game has loaded the item).
function Game.ItemLink(id)
  if not (C_Item and C_Item.GetItemInfo) then return nil end
  local _, link = Try(C_Item.GetItemInfo, id)
  return link
end

-- Item level of an item (C_Item.GetDetailedItemLevelInfo, documented for Forever); nil until the game knows it.
function Game.ItemLevel(id)
  if not (C_Item and C_Item.GetDetailedItemLevelInfo) or type(id) ~= "number" then return nil end
  local lvl = Try(C_Item.GetDetailedItemLevelInfo, id)
  return type(lvl) == "number" and lvl > 0 and lvl or nil
end

-- Item ID in an inventory slot of the character (1 head ... 18 ranged), nil if empty.
function Game.EquippedItem(slot)
  local id = GetInventoryItemID and Try(GetInventoryItemID, "player", slot)
  if type(id) ~= "number" or (issecretvalue and issecretvalue(id)) then return nil end
  return id
end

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
    hasItem = Game.HasItem,
  }
end
