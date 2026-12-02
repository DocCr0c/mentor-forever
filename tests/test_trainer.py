#!/usr/bin/env python3
"""Checks the trainer advisor (addon/MentorForever/UI/TrainerAdvisor.lua) outside the game.

Usage:  python3 tests/test_trainer.py   (also runs as part of python3 tests/run.py)
Loads the whole addon with the mock from tests/wow_mock.lua, rebuilds a trainer window like
Blizzard's Blizzard_TrainerUI (Forever branch, Mainline family) and checks classification,
marking, tooltip, summary and "learn recommended" with the hunter guide.
"""
import pathlib
import sys

from lupa.lua51 import LuaRuntime

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import run  # noqa: E402

ROOT, ADDON, check = run.ROOT, run.ADDON, run.check

# Mock of the trainer window. Spell IDs from the hunter guide (as of 0.1.0):
# 14281 level 12 learn, 13165 level 10 learn, 20736 level 12 skip, 19883 level 10 optional,
# 75 level 1 learn, 13795 level 16 learn, 2974 level 12 learn (only found by its name).
TRAINER_MOCK = r"""
Enum = Enum or {}
Enum.TrainerType = { General = 0, TalentsObsolete = 1, Tradeskills = 2, Pet = 3 }
Enum.TooltipDataType = { Item = 0, Spell = 1 }
MOCK.trainerType = 0
MOCK.money = 250
MOCK.points = { 10, 4 }
MOCK.bought = {}
MOCK.services = {
  { id = 14281, type = "available", cost = 100 },
  { id = 13165, type = "available", cost = 100 },
  { id = 20736, type = "available", cost = 100 },
  { id = 19883, type = "available", cost = 100 },
  { id = 75, type = "used", cost = 0 },
  { id = 13795, type = "unavailable", cost = 100 },
  { id = 99999, type = "available", cost = 100 },
  { id = 2974, type = "available", cost = 100, noTooltipID = true },
}
C_Trainer = { GetTrainerType = function() return MOCK.trainerType end }
C_PetInfo = { GetPetTrainingPoints = function() return MOCK.points[1], MOCK.points[2] end }
function GetNumTrainerServices() return #MOCK.services end
function GetTrainerServiceInfo(i)
  local s = MOCK.services[i]
  if not s then return nil end
  return "Zauber" .. s.id, s.type, 1000 + s.id, 1, "Rang 1", ""
end
function GetTrainerServiceNumAbilityReq(i) local s = MOCK.services[i]; return s and s.req and #s.req or 0 end
function GetTrainerServiceAbilityReq(i, r) local q = MOCK.services[i].req[r]; return q[1], q[2] end
function GetTrainerServiceCost(i) local s = MOCK.services[i]; return s and s.cost or 0, false end
function BuyTrainerService(i) table.insert(MOCK.bought, i) end
function GetMoney() return MOCK.money end
C_CurrencyInfo = { GetCoinTextureString = function(m) return m .. "c" end }
function IsTradeskillTrainer() return MOCK.trainerType == 2 end
C_TooltipInfo = { GetTrainerService = function(i)
  local s = MOCK.services[i]
  if not s or s.noTooltipID then return { type = 1, lines = {} } end
  return { type = 1, id = s.id, lines = {} }
end }

-- Blizzard's window (simplified): rows with icon, ID and initialisation like ClassTrainerFrame_InitServiceButton
ClassTrainerFrame = CreateFrame("Frame", "ClassTrainerFrame")
ClassTrainerFrame.TrainButton = CreateFrame("Button")
ClassTrainerFrame.rows = {}
for i = 1, #MOCK.services do
  local b = CreateFrame("Button")
  b.icon = b:CreateTexture()
  b.icon:SetSize(36, 36)
  b._id = 0
  b.GetID = function(self) return self._id end
  b.SetID = function(self, id) self._id = id end
  ClassTrainerFrame.rows[i] = b
end
ClassTrainerFrame.ScrollBox = { ForEachFrame = function(self, f)
  for _, b in ipairs(ClassTrainerFrame.rows) do f(b) end
end }
ClassTrainerStatusBar = CreateFrame("StatusBar"); ClassTrainerStatusBar:Hide()
function ClassTrainerFrame_InitServiceButton(button, elementData) button:SetID(elementData.skillIndex) end
function ClassTrainerFrame_Update()
  for i, b in ipairs(ClassTrainerFrame.rows) do ClassTrainerFrame_InitServiceButton(b, { skillIndex = i }) end
end
MOCK.tooltip = {}
GameTooltip.SetTrainerService = function(self, i) MOCK.tooltip = {} end
GameTooltip.AddLine = function(self, t) table.insert(MOCK.tooltip, t) end
GameTooltip.AddDoubleLine = function(self, a, b) table.insert(MOCK.tooltip, a .. "=" .. b) end
GameTooltip.SetText = function(self, t) MOCK.tooltip = { t } end
GameTooltip.IsOwned = function() return false end
"""


def load_addon():
    lua = LuaRuntime(unpack_returned_tuples=True)
    lua.execute((ROOT / "tests" / "wow_mock.lua").read_text(encoding="utf-8"))
    lua.execute(TRAINER_MOCK)
    lua.execute("NS = {}")
    loader = lua.eval("""function(code, name, addon, ns)
      local f, e = loadstring(code, name)
      if not f then return e end
      local ok, err = pcall(f, addon, ns)
      if not ok then return tostring(err) end
      return nil
    end""")
    ns = lua.globals().NS
    toc = (ADDON / "MentorForever.toc").read_text(encoding="utf-8")
    files = [line.strip().replace("\\", "/") for line in toc.splitlines() if line.strip() and not line.startswith("#")]
    for f in files:
        p = ADDON / f
        if p.exists() and p.suffix != ".xml":  # the mock cannot load XML templates
            err = loader(p.read_text(encoding="utf-8"), f, "MentorForever", ns)
            check(err is None, "Loading %s: %s" % (f, err))
    hunter = (ROOT / "addon" / "MentorForever_Hunter" / "Guide.lua").read_text(encoding="utf-8")
    data_dir = ROOT / "addon" / "MentorForever_Data"

    def load_module(name):
        # Load the data module (pet levels etc.) as in the game, otherwise the hunter module.
        if name == "MentorForever_Data":
            toc = (data_dir / "MentorForever_Data.toc").read_text(encoding="utf-8")
            for f in [line.strip() for line in toc.splitlines() if line.strip() and not line.startswith("#")]:
                loader((data_dir / f).read_text(encoding="utf-8"), f, name, lua.eval("{}"))
            return True
        return loader(hunter, "Guide.lua", name, lua.eval("{}")) or True
    lua.globals().MOCK.loadModule = load_module
    return lua


def test_logic(lua):
    print("Trainer advisor: classification")
    classify = lua.eval("""function(what, level, serviceType, due)
      return NS.TrainerAdvisor.Classify({ item = { ["do"] = what }, level = level }, serviceType, due)
    end""")
    cases = [
        ("learn", 12, "available", 12, "learn"),
        ("learn", 10, "available", 12, "catchup"),
        ("learn", 14, "available", 12, "learn"),   # guide level higher, the trainer offers it anyway
        ("learn", 16, "unavailable", 12, "locked"),
        ("learn", 1, "used", 12, "learned"),
        ("optional", 10, "available", 12, "optional"),
        ("optional", 20, "unavailable", 12, "locked"),
        ("skip", 12, "available", 12, "skip"),
        ("skip", 20, "unavailable", 12, "skip"),
        ("skip", 12, "used", 12, "learned"),
        ("info", 10, "available", 12, None),
    ]
    for what, level, st, due, want in cases:
        got = classify(what, level, st, due)
        check(got == want, "Classify(%s, %d, %s, %d) = %r, expected %r" % (what, level, st, due, got, want))
    check(lua.eval("NS.TrainerAdvisor.Classify(nil, 'available', 12)") is None, "no mark without a guide entry")

    due = lua.eval("""function(level)
      local idx = NS.TrainerAdvisor.BuildIndex({ trainer = { { level = 4, items = {} }, { level = 10, items = {} },
                                                             { level = 12, items = {} } } })
      return NS.TrainerAdvisor.DueLevel(idx, level)
    end""")
    check(due(3) is None and due(4) == 4 and due(11) == 10 and due(13) == 12, "due trainer level is right")

    pick = lua.eval("""function(budget)
      local s = { { index = 1, status = "learn", level = 12, cost = 100 },
                  { index = 2, status = "catchup", level = 10, cost = 100 },
                  { index = 3, status = "skip", level = 12, cost = 1 },
                  { index = 4, status = "optional", level = 10, cost = 1 },
                  { index = 5, status = "learn", level = 12, cost = 50 } }
      local picked, missing, spent = NS.TrainerAdvisor.PickPurchases(s, budget)
      local ids = {}
      for _, p in ipairs(picked) do ids[#ids + 1] = p.index end
      return table.concat(ids, ","), missing, spent
    end""")
    ids, missing, spent = pick(1000)
    check(ids == "2,1,5" and missing == 0 and spent == 250,
          "purchase list without optional/skip, oldest first: %s" % ids)
    ids, missing, spent = pick(160)
    check(ids == "2,5" and missing == 90 and spent == 150,
          "short of money: buy what is affordable, the rest as shortfall (%s, %r)" % (ids, missing))


def test_window(lua):
    print("Trainer advisor: trainer window")
    steps = lua.eval(r"""function()
      local errors = {}
      local function step(name, f)
        local ok, e = pcall(f)
        if not ok then errors[#errors + 1] = name .. ": " .. tostring(e) end
      end
      local function marks()
        local out = {}
        for i, b in ipairs(ClassTrainerFrame.rows) do
          local m = NS.TrainerAdvisor.Mark(b)
          local t = m and m:IsShown() and m:GetTexture() or "-"
          out[i] = (t:match("Frames\\([%w%-]+)%.tga$")) or t
        end
        return table.concat(out, " ")
      end
      MOCK.level = 13
      step("Start", function()
        MOCK.fire("ADDON_LOADED", "MentorForever"); MOCK.fire("PLAYER_LOGIN"); MOCK.runTimers()
      end)
      step("Guide active", function() assert(NS.activeGuide and NS.activeGuide.id == "hunter-bm-standard") end)
      step("Open trainer", function()
        MOCK.fire("ADDON_LOADED", "Blizzard_TrainerUI")
        MOCK.fire("TRAINER_SHOW"); MOCK.runTimers()
        ClassTrainerFrame_Update()
      end)
      step("Frame per row", function()
        -- A locked row (level 16) shows what the guide wants later, dimmed, with the level in the status word.
        local want = "empfohlen nachholen ueberspringen optional gelernt empfohlen - empfohlen"
        assert(marks() == want, "frames: " .. marks())
        local m6 = NS.TrainerAdvisor.Mark(ClassTrainerFrame.rows[6])
        assert(m6:GetAlpha() < 1, "locked row not dimmed")
        -- The status word is no longer text in the row (it covered "Benötigt: …") but in the tooltip;
        -- the row gets a small status badge at the corner of the spell icon.
        local label = NS.TrainerAdvisor.StatusWord(NS.TrainerAdvisor.Service(6))
        assert(label:find("Stufe 16", 1, true), "status word of the locked row: " .. tostring(label))
        local l3 = NS.TrainerAdvisor.StatusWord(NS.TrainerAdvisor.Service(3))
        assert(l3:find("Überspringen", 1, true) and not l3:find("Stufe", 1, true),
          "status word for skip: " .. tostring(l3))
        local b1 = NS.TrainerAdvisor.Badge(ClassTrainerFrame.rows[1])
        assert(b1:IsShown() and tostring(b1._texture):find("status-lernen", 1, true),
          "status badge missing: " .. tostring(b1._texture))
        local b3 = NS.TrainerAdvisor.Badge(ClassTrainerFrame.rows[3])
        assert(b3:IsShown() and tostring(b3._texture):find("status-ueberspringen", 1, true), "status badge for skip")
      end)
      step("Frame twice the size of the icon", function()
        local m = NS.TrainerAdvisor.Mark(ClassTrainerFrame.rows[1])
        assert(m:GetWidth() == 72, "size " .. tostring(m:GetWidth()))
      end)
      step("Tooltip", function()
        GameTooltip:SetTrainerService(2)
        local text = table.concat(MOCK.tooltip, "\n")
        assert(text:find("Nachholen", 1, true), "status missing: " .. text)
        assert(text:find("Stufe 10", 1, true), "guide level missing: " .. text)
        GameTooltip:SetTrainerService(3)
        text = table.concat(MOCK.tooltip, "\n")
        assert(text:find("lässt das aus", 1, true) and not text:find("Stufe 12", 1, true),
          "skip without a contradicting level: " .. text)
        assert(text:find("Gruppen", 1, true), "reason from the guide missing: " .. text)
        GameTooltip:SetTrainerService(7)
        assert(#MOCK.tooltip == 0, "row without a guide entry gets no tooltip addition")
      end)
      step("Tooltip with a note from the guide", function()
        MOCK.services[1].id = 1515
        GameTooltip:SetTrainerService(1)
        MOCK.services[1].id = 14281
        local text = table.concat(MOCK.tooltip, "\n")
        assert(text:find("Begleiter-Quest", 1, true), "note missing: " .. text)
      end)
      step("Summary", function()
        local c = {}
        for _, s in ipairs(NS.TrainerAdvisor.Services()) do
          if s.serviceType == "available" then c[s.status] = (c[s.status] or 0) + 1 end
        end
        assert(c.learn == 2 and c.catchup == 1 and c.skip == 1 and c.optional == 1, "wrong count")
      end)
      step("Learn recommended", function()
        MOCK.printed = {}
        NS.TrainerAdvisor.LearnRecommended()
        -- 250 copper: catch-up (level 10) first, then level 12; not enough left for the third. Bought from the back.
        assert(table.concat(MOCK.bought, ",") == "2,1", "bought: " .. table.concat(MOCK.bought, ","))
        local chat = table.concat(MOCK.printed, "\n")
        assert(chat:find("Zauber13165", 1, true) and chat:find("Zauber14281", 1, true), "message: " .. chat)
        assert(not chat:find("Zauber2974", 1, true), "too expensive one should be missing: " .. chat)
        assert(chat:find("50c", 1, true), "shortfall missing: " .. chat)
      end)
      step("Pet trainer: pet abilities from petAbilities", function()
        -- Hunter 13, pet 12. Great Stamina 2 (level 12, learn), Great Stamina 1 (10, learn -> catch up),
        -- Arcane Resistance 1 (20, optional, still locked), Growl 1 (10, learned), a class spell (no advice).
        local classServices = MOCK.services
        MOCK.services = {
          { id = 4188, type = "available", cost = 10 },
          { id = 4187, type = "available", cost = 5 },
          { id = 24493, type = "unavailable", cost = 5 },
          { id = 2649, type = "used", cost = 0 },
          { id = 14281, type = "available", cost = 100 },
        }
        MOCK.trainerType, MOCK.petLevel = 3, 12
        MOCK.bought, MOCK.printed = {}, {}
        ClassTrainerFrame_Update()
        local m = marks()
        assert(m == "empfohlen nachholen optional gelernt - - - -", "frames at the pet trainer: " .. m)
        assert(NS.Game.PetAbilityKnown(2649) == true, "learned ability remembered at the pet trainer")
        assert(NS.Game.PetAbilityKnown(4188) == nil, "unlearned ability stays unknown")
        -- 6 free points: catch-up (5) first, not enough left for rank 2 (10), 9 short.
        NS.TrainerAdvisor.LearnRecommended()
        assert(table.concat(MOCK.bought, ",") == "2", "bought: " .. table.concat(MOCK.bought, ","))
        local chat = table.concat(MOCK.printed, "\n")
        assert(chat:find("Ausbildungspunkte", 1, true) and chat:find("9", 1, true), "message: " .. chat)
        MOCK.services, MOCK.trainerType, MOCK.petLevel = classServices, 0, nil
        MOCK.bought, MOCK.printed = {}, {}
      end)
      step("Pet trainer NPC in Forever: money, pet abilities, requirements", function()
        -- Silvaria (Darnassus): normal trainer (type 0), costs in money. Rank 1 is hidden (already bought),
        -- rank 2 lists it as a met requirement. Natural Armor 3 lists rank 2 as not met.
        local classServices = MOCK.services
        MOCK.services = {
          { id = 4188, type = "unavailable", cost = 120, req = { { "Zauber4187 (Rang 1)", true } } },
          { id = 24549, type = "available", cost = 120, req = { { "Zauber24545 (Rang 1)", true } } },
          { id = 24550, type = "unavailable", cost = 400, req = { { "Zauber24549 (Rang 1)", false } } },
        }
        MOCK.trainerType, MOCK.level, MOCK.money = 0, 12, 1000
        MentorForeverCharDB.petBought = nil
        MOCK.bought, MOCK.printed = {}, {}
        ClassTrainerFrame_Update()
        local m = marks()
        assert(m == "empfohlen empfohlen empfohlen - - - - -", "frames at the pet trainer NPC: " .. m)
        local svc = NS.TrainerAdvisor.Service(2)
        assert(svc and svc.pet and svc.shop, "pet ability at the pet trainer NPC not recognised")
        assert(NS.Game.PetAbilityBought(4187) == true and NS.Game.PetAbilityBought(24545) == true,
          "met requirement not remembered as bought")
        assert(NS.Game.PetAbilityBought(24549) == nil, "unmet requirement remembered as bought")
        NS.TrainerAdvisor.LearnRecommended()
        assert(table.concat(MOCK.bought, ",") == "2", "bought: " .. table.concat(MOCK.bought, ","))
        local chat = table.concat(MOCK.printed, "\n")
        assert(not chat:find("Ausbildungspunkte", 1, true), "pet trainer NPC counts training points: " .. chat)
        MOCK.services, MOCK.trainerType, MOCK.level, MOCK.money = classServices, 0, 13, 250
        MOCK.bought, MOCK.printed = {}, {}
      end)
      step("Pet trainer NPC: pet too young", function()
        -- Playtest 2026-12-02: hunter 12, pet 11. Great Stamina 2 needs pet level 12: locked, not bought.
        local classServices = MOCK.services
        MOCK.services = { { id = 4188, type = "available", cost = 120 } }
        MOCK.trainerType, MOCK.level, MOCK.money, MOCK.petLevel = 0, 12, 1000, 11
        MOCK.bought, MOCK.printed = {}, {}
        ClassTrainerFrame_Update()
        local svc = NS.TrainerAdvisor.Service(1)
        local ok, err = pcall(function()
          assert(svc and svc.status == "locked" and svc.petNeed == 12 and svc.petHave == 11,
            "not locked: " .. tostring(svc and svc.status))
          assert(NS.TrainerAdvisor.TooltipLine(svc) == NS.L.PET_WAIT_LEVEL:format(12, 11),
            "tooltip: " .. tostring(NS.TrainerAdvisor.TooltipLine(svc)))
          NS.TrainerAdvisor.LearnRecommended()
          assert(#MOCK.bought == 0, "bought although the pet is too young")
          MOCK.petLevel = 12
          assert(NS.TrainerAdvisor.Service(1).status == "learn", "not set to learn at pet level 12")
        end)
        MOCK.services, MOCK.trainerType, MOCK.level, MOCK.money, MOCK.petLevel = classServices, 0, 13, 250, nil
        MOCK.bought, MOCK.printed = {}, {}
        assert(ok, err)
      end)
      step("Profession trainer stays untouched", function()
        MOCK.trainerType = 2
        ClassTrainerFrame_Update()
        local m = marks()
        MOCK.trainerType = 0
        assert(m == "- - - - - - - -", "frames at the profession trainer: " .. m)
      end)
      step("Nothing in combat", function()
        MOCK.combat = true
        ClassTrainerFrame_Update()
        local m = marks()
        MOCK.combat = false
        assert(m == "- - - - - - - -", "frames in combat: " .. m)
      end)
      step("Switched off", function()
        MentorForeverDB.trainerAdvisor = false
        NS.TrainerAdvisor.Refresh()
        local m = marks()
        MentorForeverDB.trainerAdvisor = nil
        NS.TrainerAdvisor.Refresh()
        assert(m == "- - - - - - - -", "frames despite switching off: " .. m)
        assert(marks():find("empfohlen", 1, true), "marked again after switching on")
      end)
      step("Settings", function() NS.Settings.Open(); NS.Settings.Refresh() end)
      return table.concat(errors, "\n")
    end""")
    errs = steps()
    check(errs == "", "trainer window without errors:\n" + errs)


def main_part(check_fn=None):
    """Called from tests/run.py with its check, so the checks are counted there."""
    global check
    if check_fn:
        check = check_fn
    lua = load_addon()
    test_logic(lua)
    test_window(lua)


if __name__ == "__main__":
    main_part()
    print()
    if run.FAILS:
        print("%d of %d checks failed." % (len(run.FAILS), run.COUNT))
        sys.exit(1)
    print("All %d checks passed." % run.COUNT)
