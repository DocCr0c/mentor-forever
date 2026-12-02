#!/usr/bin/env python3
"""Prüft den Lehrer-Ratgeber (addon/MentorForever/UI/TrainerAdvisor.lua) außerhalb des Spiels.

Aufruf:  python3 tests/test_trainer.py   (läuft auch in python3 tests/run.py mit)
Lädt das ganze Addon mit der Nachbildung aus tests/wow_mock.lua, baut ein Lehrerfenster wie
Blizzards Blizzard_TrainerUI (Forever-Zweig, Mainline-Familie) nach und prüft Einstufung,
Markierung, Tooltip, Zusammenfassung und „Empfohlenes erlernen“ mit dem Jäger-Guide.
"""
import pathlib
import sys

from lupa.lua51 import LuaRuntime

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import run  # noqa: E402

ROOT, ADDON, check = run.ROOT, run.ADDON, run.check

# Nachbildung des Lehrerfensters. Zauber-IDs aus dem Jäger-Guide (Stand 0.1.0):
# 14281 Stufe 12 learn, 13165 Stufe 10 learn, 20736 Stufe 12 skip, 19883 Stufe 10 optional,
# 75 Stufe 1 learn, 13795 Stufe 16 learn, 2974 Stufe 12 learn (nur über den Namen zu finden).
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

-- Blizzards Fenster (vereinfacht): Zeilen mit icon, ID und Initialisierung wie ClassTrainerFrame_InitServiceButton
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
ClassTrainerFrame.ScrollBox = { ForEachFrame = function(self, f) for _, b in ipairs(ClassTrainerFrame.rows) do f(b) end end }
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
    files = [l.strip().replace("\\", "/") for l in toc.splitlines() if l.strip() and not l.startswith("#")]
    for f in files:
        p = ADDON / f
        if p.exists() and p.suffix != ".xml":  # XML-Vorlagen kann die Nachbildung nicht laden
            err = loader(p.read_text(encoding="utf-8"), f, "MentorForever", ns)
            check(err is None, "Laden %s: %s" % (f, err))
    hunter = (ROOT / "addon" / "MentorForever_Hunter" / "Guide.lua").read_text(encoding="utf-8")
    data_dir = ROOT / "addon" / "MentorForever_Data"

    def load_module(name):
        # Datenmodul (Begleiterstufen u. a.) wie im Spiel laden, sonst das Jäger-Modul.
        if name == "MentorForever_Data":
            toc = (data_dir / "MentorForever_Data.toc").read_text(encoding="utf-8")
            for f in [l.strip() for l in toc.splitlines() if l.strip() and not l.startswith("#")]:
                loader((data_dir / f).read_text(encoding="utf-8"), f, name, lua.eval("{}"))
            return True
        return loader(hunter, "Guide.lua", name, lua.eval("{}")) or True
    lua.globals().MOCK.loadModule = load_module
    return lua


def test_logic(lua):
    print("Lehrer-Ratgeber: Einstufung")
    classify = lua.eval("""function(what, level, serviceType, due)
      return NS.TrainerAdvisor.Classify({ item = { ["do"] = what }, level = level }, serviceType, due)
    end""")
    cases = [
        ("learn", 12, "available", 12, "learn"),
        ("learn", 10, "available", 12, "catchup"),
        ("learn", 14, "available", 12, "learn"),   # Guide-Stufe höher, Lehrer bietet es trotzdem an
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
        check(got == want, "Classify(%s, %d, %s, %d) = %r, erwartet %r" % (what, level, st, due, got, want))
    check(lua.eval("NS.TrainerAdvisor.Classify(nil, 'available', 12)") is None, "Ohne Guide-Eintrag keine Markierung")

    due = lua.eval("""function(level)
      local idx = NS.TrainerAdvisor.BuildIndex({ trainer = { { level = 4, items = {} }, { level = 10, items = {} }, { level = 12, items = {} } } })
      return NS.TrainerAdvisor.DueLevel(idx, level)
    end""")
    check(due(3) is None and due(4) == 4 and due(11) == 10 and due(13) == 12, "Fällige Lehrer-Stufe stimmt")

    pick = lua.eval("""function(budget)
      local s = { { index = 1, status = "learn", level = 12, cost = 100 }, { index = 2, status = "catchup", level = 10, cost = 100 },
                  { index = 3, status = "skip", level = 12, cost = 1 }, { index = 4, status = "optional", level = 10, cost = 1 },
                  { index = 5, status = "learn", level = 12, cost = 50 } }
      local picked, missing, spent = NS.TrainerAdvisor.PickPurchases(s, budget)
      local ids = {}
      for _, p in ipairs(picked) do ids[#ids + 1] = p.index end
      return table.concat(ids, ","), missing, spent
    end""")
    ids, missing, spent = pick(1000)
    check(ids == "2,1,5" and missing == 0 and spent == 250, "Kaufliste ohne Optionales/Überspringen, älteste zuerst: %s" % ids)
    ids, missing, spent = pick(160)
    check(ids == "2,5" and missing == 90 and spent == 150, "Bei knappem Geld: kaufen, was reicht, Rest als Fehlbetrag (%s, %r)" % (ids, missing))


def test_window(lua):
    print("Lehrer-Ratgeber: Lehrerfenster")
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
      step("Start", function() MOCK.fire("ADDON_LOADED", "MentorForever"); MOCK.fire("PLAYER_LOGIN"); MOCK.runTimers() end)
      step("Guide aktiv", function() assert(NS.activeGuide and NS.activeGuide.id == "hunter-bm-doccr0c") end)
      step("Lehrer öffnen", function()
        MOCK.fire("ADDON_LOADED", "Blizzard_TrainerUI")
        MOCK.fire("TRAINER_SHOW"); MOCK.runTimers()
        ClassTrainerFrame_Update()
      end)
      step("Rahmen je Zeile", function()
        -- Gesperrte Zeile (Stufe 16) zeigt, was der Guide später will, abgeschwächt, mit Stufe im Status-Wort.
        local want = "empfohlen nachholen ueberspringen optional gelernt empfohlen - empfohlen"
        assert(marks() == want, "Rahmen: " .. marks())
        local m6 = NS.TrainerAdvisor.Mark(ClassTrainerFrame.rows[6])
        assert(m6:GetAlpha() < 1, "gesperrte Zeile nicht abgeschwächt")
        -- Status-Wort nicht mehr als Text in der Zeile (lag über „Benötigt: …“), sondern im Tooltip;
        -- in der Zeile ein kleines Statussymbol an der Ecke des Zaubersymbols.
        local label = NS.TrainerAdvisor.StatusWord(NS.TrainerAdvisor.Service(6))
        assert(label:find("Stufe 16", 1, true), "Status-Wort der gesperrten Zeile: " .. tostring(label))
        local l3 = NS.TrainerAdvisor.StatusWord(NS.TrainerAdvisor.Service(3))
        assert(l3:find("Überspringen", 1, true) and not l3:find("Stufe", 1, true), "Status-Wort Überspringen: " .. tostring(l3))
        local b1 = NS.TrainerAdvisor.Badge(ClassTrainerFrame.rows[1])
        assert(b1:IsShown() and tostring(b1._texture):find("status-lernen", 1, true), "Statussymbol fehlt: " .. tostring(b1._texture))
        local b3 = NS.TrainerAdvisor.Badge(ClassTrainerFrame.rows[3])
        assert(b3:IsShown() and tostring(b3._texture):find("status-ueberspringen", 1, true), "Statussymbol Überspringen")
      end)
      step("Rahmen doppelt so groß wie das Symbol", function()
        local m = NS.TrainerAdvisor.Mark(ClassTrainerFrame.rows[1])
        assert(m:GetWidth() == 72, "Größe " .. tostring(m:GetWidth()))
      end)
      step("Tooltip", function()
        GameTooltip:SetTrainerService(2)
        local text = table.concat(MOCK.tooltip, "\n")
        assert(text:find("Nachholen", 1, true), "Status fehlt: " .. text)
        assert(text:find("Stufe 10", 1, true), "Guide-Stufe fehlt: " .. text)
        GameTooltip:SetTrainerService(3)
        text = table.concat(MOCK.tooltip, "\n")
        assert(text:find("lässt das aus", 1, true) and not text:find("Stufe 12", 1, true), "Überspringen ohne widersprüchliche Stufe: " .. text)
        assert(text:find("Gruppen", 1, true), "Begründung aus dem Guide fehlt: " .. text)
        GameTooltip:SetTrainerService(7)
        assert(#MOCK.tooltip == 0, "Zeile ohne Guide-Eintrag bekommt keinen Tooltip-Zusatz")
      end)
      step("Tooltip mit Hinweis aus dem Guide", function()
        MOCK.services[1].id = 1515
        GameTooltip:SetTrainerService(1)
        MOCK.services[1].id = 14281
        local text = table.concat(MOCK.tooltip, "\n")
        assert(text:find("Begleiter-Quest", 1, true), "Hinweis fehlt: " .. text)
      end)
      step("Zusammenfassung", function()
        local c = {}
        for _, s in ipairs(NS.TrainerAdvisor.Services()) do if s.serviceType == "available" then c[s.status] = (c[s.status] or 0) + 1 end end
        assert(c.learn == 2 and c.catchup == 1 and c.skip == 1 and c.optional == 1, "Zählung falsch")
      end)
      step("Empfohlenes erlernen", function()
        MOCK.printed = {}
        NS.TrainerAdvisor.LearnRecommended()
        -- 250 Kupfer: erst Nachholen (Stufe 10), dann Stufe 12; der dritte Eintrag reicht nicht mehr. Von hinten gekauft.
        assert(table.concat(MOCK.bought, ",") == "2,1", "Gekauft: " .. table.concat(MOCK.bought, ","))
        local chat = table.concat(MOCK.printed, "\n")
        assert(chat:find("Zauber13165", 1, true) and chat:find("Zauber14281", 1, true), "Meldung: " .. chat)
        assert(not chat:find("Zauber2974", 1, true), "Zu teures sollte fehlen: " .. chat)
        assert(chat:find("50c", 1, true), "Fehlbetrag fehlt: " .. chat)
      end)
      step("Tierlehrer: Begleiter-Fähigkeiten aus petAbilities", function()
        -- Jäger 13, Begleiter 12. Große Ausdauer 2 (Stufe 12, learn), Große Ausdauer 1 (10, learn → nachholen),
        -- Arkanwiderstand 1 (20, optional, noch gesperrt), Knurren 1 (10, erlernt), ein Klassenzauber (sagt nichts).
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
        assert(m == "empfohlen nachholen optional gelernt - - - -", "Rahmen beim Tierlehrer: " .. m)
        assert(NS.Game.PetAbilityKnown(2649) == true, "Erlerntes beim Tierlehrer gemerkt")
        assert(NS.Game.PetAbilityKnown(4188) == nil, "Nicht Erlerntes bleibt ohne Auskunft")
        -- 6 freie Punkte: erst Nachholen (5), Rang 2 (10) reicht nicht mehr, es fehlen 9.
        NS.TrainerAdvisor.LearnRecommended()
        assert(table.concat(MOCK.bought, ",") == "2", "Gekauft: " .. table.concat(MOCK.bought, ","))
        local chat = table.concat(MOCK.printed, "\n")
        assert(chat:find("Ausbildungspunkte", 1, true) and chat:find("9", 1, true), "Meldung: " .. chat)
        MOCK.services, MOCK.trainerType, MOCK.petLevel = classServices, 0, nil
        MOCK.bought, MOCK.printed = {}, {}
      end)
      step("Tierausbilder-NPC in Forever: Geld, Begleiter-Fähigkeiten, Voraussetzungen", function()
        -- Silvaria (Darnassus): normaler Lehrer (Typ 0), Kosten in Geld. Rang 1 ist ausgeblendet (schon gekauft),
        -- Rang 2 nennt ihn als erfüllte Voraussetzung. Natürliche Rüstung 3 nennt Rang 2 als nicht erfüllt.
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
        assert(m == "empfohlen empfohlen empfohlen - - - - -", "Rahmen beim Tierausbilder: " .. m)
        local svc = NS.TrainerAdvisor.Service(2)
        assert(svc and svc.pet and svc.shop, "Begleiter-Fähigkeit beim Tierausbilder nicht erkannt")
        assert(NS.Game.PetAbilityBought(4187) == true and NS.Game.PetAbilityBought(24545) == true, "erfüllte Voraussetzung nicht als gekauft gemerkt")
        assert(NS.Game.PetAbilityBought(24549) == nil, "nicht erfüllte Voraussetzung als gekauft gemerkt")
        NS.TrainerAdvisor.LearnRecommended()
        assert(table.concat(MOCK.bought, ",") == "2", "Gekauft: " .. table.concat(MOCK.bought, ","))
        local chat = table.concat(MOCK.printed, "\n")
        assert(not chat:find("Ausbildungspunkte", 1, true), "Tierausbilder rechnet mit Ausbildungspunkten: " .. chat)
        MOCK.services, MOCK.trainerType, MOCK.level, MOCK.money = classServices, 0, 13, 250
        MOCK.bought, MOCK.printed = {}, {}
      end)
      step("Tierausbilder: Begleiter zu jung", function()
        -- Spieltest 2026-12-02: Jäger 12, Tier 11. Große Ausdauer 2 braucht Begleiterstufe 12: gesperrt, nicht gekauft.
        local classServices = MOCK.services
        MOCK.services = { { id = 4188, type = "available", cost = 120 } }
        MOCK.trainerType, MOCK.level, MOCK.money, MOCK.petLevel = 0, 12, 1000, 11
        MOCK.bought, MOCK.printed = {}, {}
        ClassTrainerFrame_Update()
        local svc = NS.TrainerAdvisor.Service(1)
        local ok, err = pcall(function()
          assert(svc and svc.status == "locked" and svc.petNeed == 12 and svc.petHave == 11, "nicht gesperrt: " .. tostring(svc and svc.status))
          assert(NS.TrainerAdvisor.TooltipLine(svc) == NS.L.PET_WAIT_LEVEL:format(12, 11), "Tooltip: " .. tostring(NS.TrainerAdvisor.TooltipLine(svc)))
          NS.TrainerAdvisor.LearnRecommended()
          assert(#MOCK.bought == 0, "trotz zu jungem Tier gekauft")
          MOCK.petLevel = 12
          assert(NS.TrainerAdvisor.Service(1).status == "learn", "mit Tierstufe 12 nicht zum Lernen")
        end)
        MOCK.services, MOCK.trainerType, MOCK.level, MOCK.money, MOCK.petLevel = classServices, 0, 13, 250, nil
        MOCK.bought, MOCK.printed = {}, {}
        assert(ok, err)
      end)
      step("Berufslehrer bleibt unberührt", function()
        MOCK.trainerType = 2
        ClassTrainerFrame_Update()
        local m = marks()
        MOCK.trainerType = 0
        assert(m == "- - - - - - - -", "Rahmen beim Berufslehrer: " .. m)
      end)
      step("Im Kampf nichts", function()
        MOCK.combat = true
        ClassTrainerFrame_Update()
        local m = marks()
        MOCK.combat = false
        assert(m == "- - - - - - - -", "Rahmen im Kampf: " .. m)
      end)
      step("Ausgeschaltet", function()
        MentorForeverDB.trainerAdvisor = false
        NS.TrainerAdvisor.Refresh()
        local m = marks()
        MentorForeverDB.trainerAdvisor = nil
        NS.TrainerAdvisor.Refresh()
        assert(m == "- - - - - - - -", "Rahmen trotz Ausschalten: " .. m)
        assert(marks():find("empfohlen", 1, true), "Nach Einschalten wieder markiert")
      end)
      step("Einstellungen", function() NS.Settings.Open(); NS.Settings.Refresh() end)
      return table.concat(errors, "\n")
    end""")
    errs = steps()
    check(errs == "", "Lehrerfenster ohne Fehler:\n" + errs)


def main_part(check_fn=None):
    """Aus tests/run.py mit dessen check aufgerufen, damit die Prüfungen dort mitgezählt werden."""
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
        print("%d von %d Prüfungen fehlgeschlagen." % (len(run.FAILS), run.COUNT))
        sys.exit(1)
    print("Alle %d Prüfungen bestanden." % run.COUNT)
