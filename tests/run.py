#!/usr/bin/env python3
"""Prüft Mentor Forever außerhalb des Spiels mit Lua 5.1 (lupa).

Aufruf:  python3 tests/run.py
Voraussetzung: pip install lupa
Lädt die Lua-Dateien wie das Spiel (mit Addon-Name und Namensraum) und prüft Datenformat,
JSON-Leser, Import-Prüfung, Jäger-Modul und Aufgaben-Logik. Spielfunktionen werden nachgebildet.
"""
import os
import pathlib
import re
import sys

from lupa.lua51 import LuaRuntime

ROOT = pathlib.Path(__file__).resolve().parent.parent
ADDON = ROOT / "addon" / "MentorForever"
FAILS = []
COUNT = 0


def check(cond, msg):
    global COUNT
    COUNT += 1
    if not cond:
        FAILS.append(msg)
        print("  FEHLER:", msg)


def new_runtime():
    lua = LuaRuntime(unpack_returned_tuples=True)
    # Kleine Nachbildung der Spielumgebung
    lua.execute(r"""
      GetLocale = function() return MOCK_LOCALE or "deDE" end
      DEFAULT_CHAT_FRAME = { AddMessage = function(self, m) MOCK_CHAT = (MOCK_CHAT or "") .. m .. "\n" end }
      unpack = unpack or table.unpack
      wipe = function(t) for k in pairs(t) do t[k] = nil end return t end
      strtrim = function(s) return (s:gsub("^%s+", ""):gsub("%s+$", "")) end
      MOCK_NS = {}
    """)
    return lua


def load(lua, path, addon="MentorForever", ns_name="MOCK_NS"):
    code = pathlib.Path(path).read_text(encoding="utf-8")
    chunk = lua.eval("function(code, name) return loadstring(code, name) end")(code, "@" + str(path.relative_to(ROOT)))
    if chunk is None:
        lua_err = lua.eval("function(code, name) local f, e = loadstring(code, name) return e end")(code, str(path))
        raise SystemExit("Syntaxfehler: %s" % lua_err)
    chunk(addon, lua.globals()[ns_name])


def core(lua):
    for f in ["Core/Init.lua", "Core/Util.lua", "Core/Json.lua", "Core/Format.lua"]:
        load(lua, ADDON / f)
    for f in ["Core/LocaleDefaults.lua", "Core/Guides.lua", "Core/Tasks.lua", "Core/Prompt.lua"]:
        if (ADDON / f).exists():
            load(lua, ADDON / f)


def test_json(lua):
    print("JSON-Leser")
    dec = lua.eval("function(s) local v, a, b, c = MOCK_NS.Json.Decode(s) return v, a, b, c end")
    v, lines, _, _ = dec('{"a": [1, 2.5, -3e2], "b": "x\\u00e4\\n", "c": true, "d": null}')
    check(v is not None, "einfaches JSON liest sich")
    check(v["a"][3] == -300 and v["b"] == "xä\n" and v["c"] is True and v["d"] is None, "Werte stimmen")
    for bad, code in [('{"a": 1,}', "key"), ('{"a" 1}', "colon"), ('[1 2]', "comma"), ('{"a": "x\ny"}', "newline"),
                      ('{"a": 1} x', "trailing"), ('{"a": 1, "a": 2}', "duplicate"), ("", "eof"),
                      ("[" * 40 + "]" * 40, "depth"), ('{"a": undefined}', "value")]:
        v, code_got, line, _ = dec(bad)
        check(v is None and code_got == code, "Fehler %r erwartet für %r, bekam %r" % (code, bad[:20], code_got))
    v, code_got, line, _ = dec('{\n"a": 1,\n"b": tru\n}')
    check(v is None and line == 3, "Fehlerzeile 3 erwartet, bekam %r" % line)
    enc = lua.eval("function(t) return MOCK_NS.Json.Encode(t) end")
    t = lua.eval('{ b = 1, a = { "x", "y\\n" }, c = { d = false } }')
    check(enc(t) == '{"a":["x","y\\n"],"b":1,"c":{"d":false}}', "JSON-Schreiber sortiert und maskiert")
    rt = lua.eval('function(t) local s = MOCK_NS.Json.Encode(t, "  ") local v = MOCK_NS.Json.Decode(s) return MOCK_NS.Json.Encode(v) == MOCK_NS.Json.Encode(t) end')
    check(rt(t), "Schreiben und Lesen ergibt dasselbe")


MINIMAL = r'''Hier ist dein Guide:
```
!MENTOR1!
{
  "format": "mentor-guide", "version": 1, "id": "test-guide", "class": "HUNTER",
  "title": { "de": "Test", "en": "Test" },
  "talents": [ { "key": "a", "tree": 1, "row": 1, "col": 2, "max": 2, "name": { "en": "Deadly Aspects" } } ],
  "talentOrder": [ "a", "a" ],
  "trainer": [ { "level": 4, "items": [ { "do": "learn", "spells": [13163] }, { "do": "info", "note": { "de": "Quest" } } ] } ],
  "macros": [ { "key": "M1", "level": 1, "name": { "de": "Schuss" }, "body": "#showtooltip\n/cast !{spell:75}" } ],
  "tips": [ { "level": 5, "text": { "de": "Tipp" } } ]
}
```'''


def test_format(lua):
    print("Import-Prüfung")
    parse = lua.eval("function(s) local g, r = MOCK_NS.Format.Parse(s) return g, r end")
    errs = lua.eval("function(r) local out = {} for _, e in ipairs(r.errors) do out[#out+1] = e.code .. '@' .. tostring(e.line) .. ':' .. table.concat((function() local a = {} for i, x in ipairs(e.args) do a[i] = tostring(x) end return a end)(), ',') end return table.concat(out, ' | ') end")
    warns = lua.eval("function(r) local out = {} for _, e in ipairs(r.warnings) do out[#out+1] = e.code end return table.concat(out, ' ') end")
    g, r = parse(MINIMAL)
    check(g is not None, "Minimal-Guide mit Codezaun und Vortext wird angenommen: " + errs(r))

    def bad(old, new, code):
        text = MINIMAL.replace(old, new)
        check(text != MINIMAL, "Ersetzung greift: %s" % old)
        g, r = parse(text)
        e = errs(r)
        check(g is None and code in e, "Fehler %s erwartet, bekam: %s" % (code, e))
        return e

    bad('"class": "HUNTER"', '"class": "JAEGER"', "class@")
    bad('"talentOrder": [ "a", "a" ]', '"talentOrder": [ "a", "a", "a" ]', "overMax@")
    bad('"talentOrder": [ "a", "a" ]', '"talentOrder": [ "a", "b" ]', "unknownTalent@")
    bad('"spells": [13163]', '"spells": []', "needsSpells@")
    bad('{spell:75}', '{zauber:75}', "token@")
    bad('"do": "learn"', '"do": "lernen"', "do@")
    bad('"title": { "de": "Test", "en": "Test" }', '"title": "Test"', "textNotObject@")
    bad('"row": 1', '"row": 12', "range@")
    e = bad('"version": 1', '"version": 2', "version@")
    check("version@4" in e, "Zeile der Kopfzeile wird mitgezählt (Zeile 4 erwartet): " + e)
    g, r = parse(MINIMAL.replace("!MENTOR1!", "MENTOR"))
    check(g is None and "header" in errs(r), "fehlende Kopfzeile wird erkannt")
    g, r = parse(MINIMAL.replace('"tips"', '"extra": 1, "tips"'))
    check(g is not None and "unknownField" in warns(r), "unbekanntes Feld ist nur ein Hinweis")
    g, r = parse(MINIMAL.replace('"tips": [', '"tips": [ { "level": 2, "races": ["TROLL"], "text": { "de": "Nur Trolle" } },'))
    check(g is not None and not warns(r), "Tipp mit Volk wird angenommen: " + errs(r) + warns(r))
    g, r = parse(MINIMAL.replace('"tips": [', '"tips": [ { "level": 2, "races": ["ELF"], "text": { "de": "?" } },'))
    check(g is not None and "race" in warns(r).split(), "unbekanntes Volk ist ein Hinweis: " + warns(r))
    g, r = parse(MINIMAL.replace('"tips": [', '"tips": [ { "level": 2, "races": "TROLL", "text": { "de": "?" } },'))
    check(g is None and "type@" in errs(r), "Volk muss eine Liste sein")
    g, r = parse(MINIMAL.replace('"max": 2', '"max": 2, "spell": 19552'))
    check(g is not None and not warns(r), "Talent mit spell wird angenommen: " + errs(r) + warns(r))
    bad('"max": 2', '"max": 2, "spell": "x"', "spellId@")
    pa = '"petAbilities": [ { "level": 10, "items": [ { "do": "learn", "spells": [2649] } ] } ], "tips"'
    g, r = parse(MINIMAL.replace('"tips"', pa))
    check(g is not None and not warns(r), "Begleiter-Fähigkeiten werden angenommen: " + errs(r) + warns(r))
    g, r = parse(MINIMAL.replace('"tips"', pa.replace('"tips"', '').rstrip(', ') + ', "petAbilities_x": 1, "tips"').replace('"level": 10', '"level": 10, "x": 1'))
    check(g is not None and "unknownField" in warns(r), "unbekanntes Feld in petAbilities ist ein Hinweis")
    dup = '"petAbilities": [ { "level": 10, "items": [ { "do": "learn", "spells": [2649] } ] }, { "level": 10, "items": [ { "do": "optional", "spells": [17253] } ] } ], "tips"'
    g, r = parse(MINIMAL.replace('"tips"', dup))
    check(g is None and "duplicateLevel@" in errs(r), "doppelte Stufe in petAbilities: " + errs(r))
    g, r = parse(MINIMAL.replace('"tips"', pa.replace('"spells": [2649]', '"spells": []')))
    check(g is None and "needsSpells@" in errs(r), "Begleiter-Eintrag ohne Zauber: " + errs(r))
    view = lua.eval("""function()
      local G = MOCK_NS.Guides
      local g = { id = "v", class = "HUNTER",
        trainer = { { level = 2, items = { { ["do"] = "learn", spells = { 1 } }, { ["do"] = "info", races = { "ORC" }, note = { de = "x" } } } },
                    { level = 4, items = { { ["do"] = "info", races = { "ORC" }, note = { de = "y" } } } } },
        petAbilities = { { level = 10, items = { { ["do"] = "learn", spells = { 2649 } }, { ["do"] = "optional", races = { "ORC" }, spells = { 17253 } } } } },
        macros = { { key = "A", races = { "TROLL" } }, { key = "B" } }, tips = {}, notes = { { races = { "TROLL", "ORC" } } } }
      local t, o = G.ForRace(g, "TROLL"), G.ForRace(g, "ORC")
      return #t.trainer, #t.trainer[1].items, #t.macros, #t.notes, #o.trainer, #o.macros, #g.macros, G.ForRace(g, nil) == g, t.source == g,
        #t.petAbilities[1].items, #o.petAbilities[1].items
    end""")
    r = view()
    check(tuple(r) == (1, 1, 2, 1, 2, 1, 2, True, True, 1, 2), "Sicht je Volk filtert Lehrer, Begleiter, Makros und Notizen: %s" % (tuple(r),))


def test_hunter(lua):
    print("Jäger-Modul")
    hunter = ROOT / "addon" / "MentorForever_Hunter" / "Guide.lua"
    if not hunter.exists():
        check(False, "Jäger-Modul fehlt")
        return
    lua.execute("MentorForever = MOCK_NS")
    load(lua, hunter, addon="MentorForever_Hunter", ns_name="MOCK_NS")
    count = lua.eval("function() return MOCK_NS.Guides and #MOCK_NS.Guides.builtin or 0 end")()
    check(count == 1, "Jäger-Guide hat sich angemeldet")
    rep = lua.eval("function() local g = MOCK_NS.Guides.builtin[1] local r = MOCK_NS.Format.Validate(g) local out = {} for _, e in ipairs(r.errors) do out[#out+1] = e.code .. ':' .. table.concat((function() local a = {} for i, x in ipairs(e.args) do a[i] = tostring(x) end return a end)(), ',') end return #r.errors, table.concat(out, ' | '), #r.warnings end")
    n, text, nw = rep()
    check(n == 0, "Jäger-Guide besteht die Prüfung: " + text)
    check(nw == 0, "Jäger-Guide ohne Hinweise (%d)" % nw)
    rt = lua.eval("function() local g = MOCK_NS.Guides.builtin[1] local s = MOCK_NS.Format.Export(g) local g2, r = MOCK_NS.Format.Parse(s) return g2 ~= nil and MOCK_NS.Json.Encode(g2) == MOCK_NS.Json.Encode(g), #s end")
    ok, size = rt()
    check(ok, "Jäger-Guide übersteht Export und erneuten Import")
    print("  Import-Text des Jäger-Guides: %d Zeichen" % size)


TALENT_CSV = ROOT / "tests" / "data" / "talents-hunter-forever-1.60.1.csv"


def talent_rows():
    rows = []
    for line in TALENT_CSV.read_text(encoding="utf-8").splitlines()[1:]:
        node, tree, spell, rank, mx, x, y, name = line.split(";")
        rows.append(dict(node=int(node), tree=int(tree), spell=int(spell), max=int(mx), x=int(x), y=int(y), name=name))
    return rows


def test_talent_positions(lua):
    """Jäger-Guide gegen den Talentbaum aus dem Spiel (/mentor talente aus dem Spieltest, Forever 1.60.1, 2026-12-01):
    Zauber-ID, Maximalrang, Baum, Reihe und Spalte jedes Guide-Talents stimmen mit dem Knoten überein."""
    print("Talente gegen den Baum aus dem Spiel")
    rows = [r for r in talent_rows() if r["x"] < 20000 and r["y"] < 20000]
    by_spell = {r["spell"]: r for r in rows}
    talents = lua.eval("""function()
      local out = {}
      for _, t in ipairs(MOCK_NS.Guides.builtin[1].talents) do
        out[#out+1] = table.concat({ t.key, t.spell or 0, t.max, t.tree, t.row, t.col }, ';')
      end
      return table.concat(out, '|')
    end""")()
    bases = {1: 1020, 2: 5020, 3: 9080}
    for item in talents.split("|"):
        key, spell, mx, tree, row, col = item.split(";")
        r = by_spell.get(int(spell))
        if not r:
            check(False, "Talent %s: Zauber %s nicht im Baum aus dem Spiel" % (key, spell))
            continue
        want = (int(mx), int(tree), int(row), int(col))
        # Bäume liegen nebeneinander (linke Spalte bei x = 1020, 5020, 9080), Raster 600, erste Reihe y = 2130
        t = max(n for n, b in bases.items() if r["x"] >= b)
        got = (r["max"], t, (r["y"] - 2130) // 600 + 1, (r["x"] - bases[t]) // 600 + 1)
        check(want == got, "Talent %s (%s): Guide %s, Spiel %s" % (key, r["name"], want, got))


def test_tasks(lua):
    print("Aufgaben je Stufe")
    if not (ADDON / "Core" / "Tasks.lua").exists():
        check(False, "Tasks.lua fehlt")
        return
    f = lua.eval("""function(level)
      local g = MOCK_NS.Guides.builtin[1]
      local known = { [75] = true, [2973] = true, [13163] = true }
      local state = { level = level, spellKnown = function(id) return known[id] or false end,
        talentRank = function(t) if t.key == 'da' then return 2 end return 0 end,
        macroExists = function(name) return false end }
      local tasks = MOCK_NS.Tasks.Build(g)
      local open = MOCK_NS.Tasks.Open(g, tasks, state)
      local out = {}
      for _, t in ipairs(open) do out[#out+1] = t.key end
      return #tasks, table.concat(out, ' ')
    end""")
    n, open12 = f(12)
    check(n > 60, "Aufgaben werden gebaut (%d)" % n)
    check("p:10" not in open12.split() and "p:11" not in open12.split(), "Talentpunkte mit Rang 2 gelten als erledigt: " + open12)
    check("p:12" in open12.split(), "Punkt auf Stufe 12 ist offen")
    check("t:4" in open12.split(), "Schlangenbiss fehlt noch, Stufe 4 offen")
    check("t:1" not in open12.split(), "Stufe 1 ist erledigt (Zauber bekannt)")
    check(not any(k.startswith("t:") and int(k[2:]) > 12 for k in open12.split() if k[2:].isdigit()), "nichts über Stufe 12")
    check("a:10" in open12.split(), "Begleiter-Fähigkeiten auf Stufe 10 sind eine Aufgabe")
    pet = lua.eval("""function()
      local g = MOCK_NS.Guides.builtin[1]
      local tasks = MOCK_NS.Tasks.Build(g)
      local t10
      for _, t in ipairs(tasks) do if t.key == 'a:10' then t10 = t end end
      local known = {}
      local state = { level = 12, spellKnown = function() return false end, petKnown = function(id) return known[id] end }
      local s1 = MOCK_NS.Tasks.Status(t10, state)
      for _, it in ipairs(t10.items) do for _, id in ipairs(it.spells) do known[id] = true end end
      local s2 = MOCK_NS.Tasks.Status(t10, state)
      local bought = {}
      local state2 = { level = 12, spellKnown = function() return false end, petKnown = function() return nil end,
        petBought = function(id) return bought[id] end }
      for _, it in ipairs(t10.items) do for _, id in ipairs(it.spells) do bought[id] = true end end
      local s3 = MOCK_NS.Tasks.Status(t10, state2)
      local lv = MOCK_NS.Tasks.Level(g, 10)
      return t10.kind, #t10.items, s1, s2, #lv.pet, s3
    end""")
    kind, items, s1, s2, book, s3 = pet()
    check(s3 == "teach", "Begleiter-Aufgabe: gekauft, aber nicht beigebracht ist Schritt 2 (%s)" % s3)
    check(kind == "pet" and items == 4, "Stufe 10: 4 Begleiter-Fähigkeiten zum Erlernen (%s, %s)" % (kind, items))
    check(s1 == "unknown" and s2 == "done", "Begleiter-Aufgabe: ohne Auskunft offen, gemerkt erledigt (%s, %s)" % (s1, s2))
    check(book == 8, "Stufenbuch zeigt alle 8 Begleiter-Einträge auf Stufe 10 (%s)" % book)
    mac = lua.eval("""function()
      local g = MOCK_NS.Guides.builtin[1]
      local t = { kind = 'macro', macro = g.macros[1] }
      local function st(exists, bar) return MOCK_NS.Tasks.Status(t, { macroExists = function() return exists end, macroOnBar = function() return bar end }) end
      return st(false, false), st(true, false), st(true, true), st(true, nil)
    end""")
    r = mac()
    check(tuple(r) == ("open", "open", "done", "done"), "Makro erst erledigt, wenn es auf der Leiste liegt: %s" % (tuple(r),))
    n, open30 = f(30)
    check("m:M06" not in open30.split() and "m:M08" in open30.split(), "M06 entfällt, sobald M08 fällig ist")
    # 1.0.1: „Jetzt“ zeigt nur, was zur eigenen Stufe passt, auch unter Stufe 10 (vorher alles bis 9).
    n, open4 = f(4)
    keys4 = open4.split()
    check(not any(k[:2] in ("t:", "a:", "p:") and k[2:].isdigit() and int(k[2:]) > 4 for k in keys4),
          "unter Stufe 10 nichts über der eigenen Stufe: " + open4)
    due = lua.eval("function(a, b) return MOCK_NS.Tasks.IsDue(a, b) end")
    check(due(4, 4) and due(2, 4) and not due(6, 4) and not due(9, 8), "Tasks.IsDue nur bis zur eigenen Stufe")
    # 1.0.1: Begleiter-Fähigkeiten erst fällig, wenn auch die Begleiterstufe reicht (Spieltest: Jäger 12, Tier 11).
    petlv = lua.eval("""function()
      local t = { kind = 'pet', level = 12, items = { { ['do'] = 'learn', spells = { 4188 } } } }
      local need = { [4188] = 12, [4187] = 1 }
      local bought = {}
      local function state(petLevel)
        return { level = 12, petLevel = petLevel, petNeed = function(id) return need[id] end,
          spellKnown = function() return false end, petKnown = function() return nil end,
          petBought = function(id) return bought[id] end }
      end
      local r = {}
      r[1] = MOCK_NS.Tasks.Status(t, state(11))
      local w, n = MOCK_NS.Tasks.PetWaiting(t, state(11))
      r[2] = #w .. ':' .. tostring(n) .. ':' .. #MOCK_NS.Tasks.MissingSpells(t, state(11))
      r[3] = MOCK_NS.Tasks.Status(t, state(12))
      r[4] = MOCK_NS.Tasks.Status(t, state(nil))
      bought[4188] = true
      r[5] = MOCK_NS.Tasks.Status(t, state(11))
      r[6] = MOCK_NS.Tasks.Status(t, state(12))
      -- Gemischt: Rang 1 geht schon, Rang 2 wartet
      local t2 = { kind = 'pet', level = 12, items = { { ['do'] = 'learn', spells = { 4187, 4188 } } } }
      bought = {}
      r[7] = MOCK_NS.Tasks.Status(t2, state(11)) .. ':' .. table.concat(MOCK_NS.Tasks.MissingSpells(t2, state(11)), ',')
      -- Ohne petNeed (ältere Aufrufer) wie bisher
      r[8] = MOCK_NS.Tasks.Status(t, { level = 12, spellKnown = function() return false end, petKnown = function() return nil end })
      return r
    end""")
    r = list(petlv().values())
    check(r[0] == "petlevel", "Tier 11, Rang braucht 12: wartet (%s)" % r[0])
    check(r[1] == "1:12:0", "PetWaiting nennt Rang und Stufe 12, nichts zu kaufen (%s)" % r[1])
    check(r[2] == "unknown", "Tier 12: kaufen ist dran (%s)" % r[2])
    check(r[3] == "nopet", "ohne Begleiter: Hinweis zum Rufen (%s)" % r[3])
    check(r[4] == "petlevel" and r[5] == "teach", "gekauft: beibringen erst ab Tierstufe 12 (%s, %s)" % (r[4], r[5]))
    check(r[6] == "unknown:4187", "gemischt: nur Rang 1 zum Kaufen (%s)" % r[6])
    check(r[7] == "unknown", "ohne Stufenangabe unverändert (%s)" % r[7])


def test_prompt(lua):
    print("KI-Prompt")
    if not (ADDON / "Core" / "Prompt.lua").exists():
        check(False, "Prompt.lua fehlt")
        return
    f = lua.eval("""function(code)
      local text = MOCK_NS.Prompt.Text(code)
      local s, pos = nil, 1
      while true do local i = text:find('!MENTOR1!', pos, true); if not i then break end; s = i; pos = i + 1 end
      local g, r = MOCK_NS.Format.Parse(text:sub(s))
      local errs = {}
      for _, e in ipairs(r.errors) do errs[#errs+1] = e.code end
      return g ~= nil, table.concat(errs, ' '), text
    end""")
    codes = list(lua.eval("function() return MOCK_NS.Prompt.Codes() end")().values())
    check(sorted(codes) == ["de", "en", "es", "fr", "pt", "ru"], "eigener Prompt je Sprache: %s" % codes)
    # Jeder Prompt muss dieselben Feldnamen, Werte und Grenzen nennen wie der englische (sonst fehlt nach einer
    # Formatänderung eine Sprache).
    en_text = f("en")[2]
    must = sorted(set(re.findall(r'"[A-Za-z]+":', en_text)) | set(re.findall(r'\b[A-Z]{4,}\b', en_text.split("EXAMPLE")[0])) - {"STEPS", "IMPORT", "TEXT", "FIELDS", "SPELL", "ONLY", "YYYY"} | {"16", "18", "51", "255", "1-60", "SKYBORNE", "!MENTOR1!"})
    for code in codes:
        ok, errs, text = f(code)
        check(ok, "Beispiel im Prompt (%s) ist ein gültiger Import-Text: %s" % (code, errs))
        missing = [w for w in must if w not in text]
        check(not missing, "Prompt %s nennt nicht: %s" % (code, " ".join(missing)))
    check(f("it")[2] == en_text, "unbekannte Sprache bekommt den englischen Prompt")
    print("  Prompt: %d Zeichen (de)" % len(f("de")[2]))


def smoke():
    """Lädt das ganze Addon wie im Spiel (mit Nachbildung) und klickt sich durch."""
    print("Rauchtest im nachgebildeten Spiel")
    lua = LuaRuntime(unpack_returned_tuples=True)
    lua.execute((ROOT / "tests" / "wow_mock.lua").read_text(encoding="utf-8"))
    lua.execute("NS = {}")
    # Ab hier merkt sich der Test jeden neuen globalen Namen, den das Addon anlegt (siehe check_globals).
    lua.execute("""GLOBAL_WRITES = {}
      setmetatable(_G, { __newindex = function(t, k, v) rawset(GLOBAL_WRITES, k, true); rawset(t, k, v) end })""")
    toc = (ADDON / "MentorForever.toc").read_text(encoding="utf-8")
    files = [l.strip().replace("\\", "/") for l in toc.splitlines() if l.strip() and not l.startswith("#")]
    loader = lua.eval("""function(code, name, addon, ns)
      local f, e = loadstring(code, name)
      if not f then return e end
      local ok, err = pcall(f, addon, ns)
      if not ok then return tostring(err) end
      return nil
    end""")
    ns = lua.globals().NS
    loaded = 0
    for f in files:
        p = ADDON / f
        if not p.exists() or p.suffix == ".xml":  # XML-Vorlagen kann die Nachbildung nicht laden
            continue
        err = loader(p.read_text(encoding="utf-8"), f, "MentorForever", ns)
        check(err is None, "Laden %s: %s" % (f, err))
        loaded += 1
    hunter = (ROOT / "addon" / "MentorForever_Hunter" / "Guide.lua").read_text(encoding="utf-8")
    data_dir = ROOT / "addon" / "MentorForever_Data"

    def load_module(name):
        if name == "MentorForever_Data":
            toc = (data_dir / "MentorForever_Data.toc").read_text(encoding="utf-8")
            for f in [l.strip() for l in toc.splitlines() if l.strip() and not l.startswith("#")]:
                loader((data_dir / f).read_text(encoding="utf-8"), f, name, lua.eval("{}"))
        else:
            loader(hunter, "Guide.lua", name, lua.eval("{}"))
        return True
    lua.globals().MOCK.loadModule = load_module
    lua.globals().MOCK.talentCsv = TALENT_CSV.read_text(encoding="utf-8")
    steps = lua.eval(r"""function(importText)
      local errors = {}
      local function step(name, f)
        local ok, e = pcall(f)
        if not ok then errors[#errors+1] = name .. ': ' .. tostring(e) end
      end
      step('ADDON_LOADED', function() MOCK.fire('ADDON_LOADED', 'MentorForever') end)
      step('PLAYER_LOGIN', function() MOCK.fire('PLAYER_LOGIN'); MOCK.runTimers() end)
      step('Guide aktiv', function() assert(NS.activeGuide and NS.activeGuide.id == 'hunter-bm-doccr0c', 'kein Jäger-Guide aktiv') end)
      step('Makro-Symbole', function()
        for _, m in ipairs(NS.activeGuide.macros) do
          assert(type(NS.Game.MacroIcon(m)) == 'number', 'Makro ' .. m.key .. ': Symbol ist keine Datei-ID')
        end
        assert(type(NS.Game.MacroIcon({ icon = 'Ability_Hunter_BeastCall' })) == 'number', 'Symbolname ergibt keinen Pfad')
      end)
      step('Makro auf der Leiste', function()
        local m = NS.activeGuide.macros[1]
        NS.Game.InvalidateActionBars()
        assert(NS.Game.MacroOnBar(m) == false, 'nicht angelegtes Makro gilt nicht als platziert')
        local idx = NS.Game.EnsureMacro(m, NS.activeGuide)
        NS.Game.InvalidateActionBars()
        assert(idx and NS.Game.MacroOnBar(m) == false, 'angelegt, aber nicht auf der Leiste')
        MOCK.actions[61] = idx
        NS.Game.InvalidateActionBars()
        assert(NS.Game.MacroOnBar(m) == true, 'auf der Leiste nicht erkannt')
        MOCK.actions[61] = nil
        table.remove(MOCK.macros, idx)
        NS.Game.InvalidateActionBars()
      end)
      step('Talentbaum aus dem Spiel mit verwaisten Knoten', function()
        -- Echte Daten (tests/data): 104982 und 110859 haben dieselbe Zauber-ID 19168, 104982 mit posX 102800.
        -- Reihenfolge umgedreht, damit der verwaiste Knoten zuletzt kommt.
        local rows = {}
        for line in (MOCK.talentCsv):gmatch("[^\n]+") do
          local node, tree, spell, rank, mx, x, y, name = line:match("^(%d+);(%d+);(%d+);(%d+);(%d+);(%d+);(%d+);(.+)$")
          if node then table.insert(rows, 1, { ID = tonumber(node), spell = tonumber(spell), rank = tonumber(rank), max = tonumber(mx), x = tonumber(x), y = tonumber(y), name = name }) end
        end
        local byID = {}
        for _, r in ipairs(rows) do byID[r.ID] = r end
        local saved = C_Traits
        C_Traits = {
          GetConfigInfo = function() return { treeIDs = { 1091 } } end,
          GetTreeNodes = function() local ids = {} for _, r in ipairs(rows) do ids[#ids + 1] = r.ID end return ids end,
          GetNodeInfo = function(_, id) local r = byID[id] return { ID = id, entryIDs = { id }, activeRank = r.rank, maxRanks = r.max, posX = r.x, posY = r.y } end,
          GetEntryInfo = function(_, e) return { definitionID = e } end,
          GetDefinitionInfo = function(d) return { spellID = byID[d].spell, overrideName = byID[d].name } end,
        }
        NS.Game.InvalidateTalents()
        local ok, err = pcall(function()
          local n = NS.Game.TalentNode({ key = 'lr', tree = 3, row = 6, col = 3, spell = 19168 })
          assert(n and n.nodeID == 110859, 'falscher Knoten für 19168: ' .. tostring(n and n.nodeID))
          local n2 = NS.Game.TalentNode({ key = 'lr2', tree = 3, row = 6, col = 3, name = { de = 'Blitzartige Reflexe' } })
          assert(n2 and n2.nodeID == 110859, 'falscher Knoten über den Namen: ' .. tostring(n2 and n2.nodeID))
          local list = NS.Game.MarkOddTalentNodes(NS.Game.ReadTalents())
          local o = {}
          for _, t in ipairs(list) do if t.odd then o[#o + 1] = t.nodeID end end
          table.sort(o)
          assert(table.concat(o, ',') == '104982,105003', 'verwaiste Knoten: ' .. table.concat(o, ','))
          for _, t in ipairs(NS.activeGuide.talents) do
            local hit = NS.Game.TalentNode(t)
            assert(hit and not hit.odd, 'Guide-Talent ohne gültigen Knoten: ' .. t.key)
          end
        end)
        C_Traits = saved
        if MentorForeverDB then MentorForeverDB.talentMap = {} end
        NS.Game.InvalidateTalents()
        assert(ok, err)
      end)
      step('Talentfenster nach dem Guide', function()
        -- Spieltest-Wunsch 2026-12-01: im Talentfenster sehen, was laut Guide als Nächstes dran ist.
        -- Baum aus tests/data (Forever 1.60.1), Tödliche Aspekte (19552) auf Rang 2, Stufe 12: Rang 3 ist fällig.
        local rows, byID, bySpell, rank = {}, {}, {}, {}
        for line in (MOCK.talentCsv):gmatch("[^\n]+") do
          local node, tree, spell, _, mx, x, y, name = line:match("^(%d+);(%d+);(%d+);(%d+);(%d+);(%d+);(%d+);(.+)$")
          if node then
            local r = { ID = tonumber(node), spell = tonumber(spell), max = tonumber(mx), x = tonumber(x), y = tonumber(y), name = name }
            rows[#rows + 1] = r; byID[r.ID] = r; bySpell[r.spell] = bySpell[r.spell] or r; rank[r.ID] = 0
          end
        end
        local da = bySpell[19552].ID
        rank[da] = 2
        local saved = C_Traits
        C_Traits = {
          GetConfigInfo = function() return { treeIDs = { 1091 } } end,
          GetTreeNodes = function() local ids = {} for _, r in ipairs(rows) do ids[#ids + 1] = r.ID end return ids end,
          GetNodeInfo = function(_, id) local r = byID[id] return { ID = id, entryIDs = { id }, activeRank = rank[id], currentRank = rank[id], maxRanks = r.max, posX = r.x, posY = r.y } end,
          GetEntryInfo = function(_, e) return { definitionID = e } end,
          GetDefinitionInfo = function(d) return { spellID = byID[d].spell, overrideName = byID[d].name } end,
        }
        -- Nachbau von PlayerSpellsFrame.TalentsFrame mit einem Knopf je Knoten
        local frame = CreateFrame('Frame')
        local buttons = {}
        for _, r in ipairs(rows) do
          local b = CreateFrame('Button')
          b.Icon = b:CreateTexture()
          b.GetNodeID = function() return r.ID end
          b.GetNodeInfo = function() return C_Traits.GetNodeInfo(1, r.ID) end
          b.UpdateVisualState = function() end
          buttons[#buttons + 1] = b
        end
        frame.EnumerateAllTalentButtons = function() local i = 0 return function() i = i + 1 return buttons[i] end end
        frame.GetTalentButtonByNodeID = function(_, id) for _, b in ipairs(buttons) do if b.GetNodeID() == id then return b end end end
        local callbacks = {}
        rawset(_G, 'EventRegistry', { RegisterCallback = function(_, ev, fn, owner) callbacks[ev] = function(...) fn(owner, ...) end end })
        rawset(_G, 'PlayerSpellsFrame', { TalentsFrame = frame })
        local level = MOCK.level
        MOCK.level = 12
        local TA = NS.TalentAdvisor
        local ok, err = pcall(function()
          TA.Hook()
          frame:Hide(); frame:Show(); MOCK.runTimers()
          local daButton = frame:GetTalentButtonByNodeID(da)
          local e = TA.ForNode(da)
          assert(e and e.status == 'learn' and e.rank == 2 and e.final == 5, 'Tödliche Aspekte nicht als nächster Punkt: ' .. tostring(e and e.status))
          local mark = TA.Mark(daButton)
          assert(mark and mark.frame:IsShown() and mark.label:IsShown() and mark.label:GetText():find(NS.L.TALENT_WORD_NEXT, 1, true), 'keine Markierung am nächsten Talent')
          -- Ein Talent ohne Rolle im Guide bleibt unmarkiert
          local other = frame:GetTalentButtonByNodeID(bySpell[19168].ID)
          assert(not (TA.Mark(other) and TA.Mark(other).frame:IsShown()), 'Talent außerhalb des Guides markiert')
          -- Tooltip über Blizzards Ereignis
          local tip = { lines = {}, AddLine = function(self, t) table.insert(self.lines, t) end, Show = function() end }
          callbacks['TalentDisplay.TooltipCreated'](daButton, tip)
          local text = table.concat(tip.lines, '\n')
          assert(text:find(NS.L.TALENT_TIP_NEXT:format(3, 5), 1, true), 'Tooltip ohne Satz zum nächsten Punkt: ' .. text)
          -- Punkt gesetzt (noch nicht übernommen): nächster Rang erst auf Stufe 13, nur noch das Stufen-Wort
          rank[da] = 3
          daButton:UpdateVisualState(); MOCK.runTimers()
          e = TA.ForNode(da)
          assert(e.status == 'locked' and e.level == 13, 'nach dem Punkt nicht auf Stufe 13: ' .. tostring(e.status))
          assert(not mark.frame:IsShown() and mark.label:GetText():find('13', 1, true), 'Stufen-Wort fehlt')
          -- Ausgeschaltet: keine Markierungen
          MentorForeverDB.talentAdvisor = false; TA.Refresh()
          assert(not mark.label:IsShown(), 'Markierung trotz Ausschalten')
          MentorForeverDB.talentAdvisor = nil
          -- Plan ohne Fenster: fertige und spätere Talente
          local g = { talents = { { key = 'a' }, { key = 'b' } }, talentOrder = { 'a', 'a', 'b' } }
          local plan = TA.Plan(g, 11, function(t) return t.key == 'a' and 2 or 0 end)
          assert(plan.a.status == 'learned' and plan.b.status == 'locked' and plan.b.level == 12, 'Plan falsch')
          plan = TA.Plan(g, 12, function(t) return 0 end)
          assert(plan.a.status == 'learn' and plan.b.status == 'catchup', 'Nachholen falsch')
        end)
        C_Traits = saved
        MOCK.level = level
        rawset(_G, 'PlayerSpellsFrame', nil); rawset(_G, 'EventRegistry', nil)
        if MentorForeverDB then MentorForeverDB.talentMap = {}; MentorForeverDB.talentAdvisor = nil end
        NS.Game.InvalidateTalents()
        assert(ok, err)
      end)
      step('Volk', function() assert(NS.Game.Race() == 'DWARF', 'Volk nicht erkannt'); MOCK.race = 'Scourge'; local r = NS.Game.Race(); MOCK.race = nil; assert(r == 'UNDEAD', 'Untote nicht als UNDEAD'); MOCK.race = 'Skyborne'; r = NS.Game.Race(); MOCK.race = nil; assert(r == 'SKYBORNE' and NS.Format.RACES[r], 'Skyborne nicht erkannt') end)
      step('Fenster', function() SlashCmdList.MENTORFOREVER(''); MOCK.runTimers(); assert(NS.Window.IsShown(), 'Fenster nicht offen') end)
      for _, tab in ipairs({ 'now', 'levels', 'macros', 'tips', 'tame', 'now' }) do
        step('Reiter ' .. tab, function() MentorForeverFrame.tabs[tab]:Click(); MOCK.runTimers() end)
      end
      step('Knopfbreite', function()
        local W = NS.Widgets
        local b = W.Button(UIParent, 'Kurz', 96, 170)
        assert(b:GetWidth() == 96, 'Mindestbreite: ' .. b:GetWidth())
        b:SetText(string.rep('x', 25))
        assert(b:GetWidth() == 170 and b._font == GameFontNormal, 'nicht verbreitert: ' .. b:GetWidth())
        b:SetText(string.rep('x', 40))
        assert(b:GetWidth() == 170 and b._font == GameFontNormalSmall and b:GetFontString()._w == 150, 'nicht verkleinert und gekürzt')
        b:SetText('Kurz')
        assert(b:GetWidth() == 96 and b._font == GameFontNormal and b:GetFontString()._w == 0, 'nicht zurückgesetzt')
        local fixed = W.Button(UIParent, string.rep('x', 30), 92)
        assert(fixed:GetWidth() == 92, 'feste Breite verändert')
      end)
      step('Rahmenwahl', function()
        local F = NS.Window.LevelFrame
        -- Seit 1.0.1 auch unter Stufe 10 nur bis zur eigenen Stufe; Früheres ist nachzuholen.
        assert(F(5, 8, false, 'learn') == 'nachholen' and F(8, 8, false, 'learn') == 'empfohlen' and F(9, 8, false, 'learn') == 'gesperrt')
        assert(F(11, 12, false, 'learn') == 'nachholen' and F(12, 12, false, 'learn') == 'empfohlen' and F(13, 12, false, 'learn') == 'gesperrt')
        assert(F(5, 20, true, 'learn') == 'gelernt' and F(30, 20, true, 'optional') == 'gelernt' and F(30, 20, false, 'optional') == 'optional')
        assert(F(5, 20, true, 'skip') == 'ueberspringen' and F(5, 20, false, 'info') == nil)
      end)
      step('Rahmen Jetzt', function()
        local sec, first, seen = nil, true, {}
        for _, x in ipairs(NS.Window.Entries('now')) do
          if x.header then sec = x.header
          elseif x.frame then
            if sec == NS.L.WINDOW_NEXT then
              local want = first and 'naechster-schritt' or 'empfohlen'
              first = false
              assert(x.frame == want, 'Als Nächstes: ' .. tostring(x.frame) .. ' statt ' .. want)
            elseif sec == NS.L.WINDOW_CATCHUP then
              assert(x.frame == 'nachholen', 'Nachholen: ' .. tostring(x.frame))
            end
            seen[sec] = (seen[sec] or 0) + 1
          end
        end
        assert((seen[NS.L.WINDOW_NEXT] or 0) >= 2 and (seen[NS.L.WINDOW_CATCHUP] or 0) >= 1, 'zu wenige Einträge für den Test')
      end)
      step('Rahmen Stufen', function()
        local lv, n = 0, {}
        for _, x in ipairs(NS.Window.Entries('levels')) do
          if x.header then lv = x.level
          elseif x.frame and x.frame ~= 'gelernt' and x.frame ~= 'optional' and x.frame ~= 'ueberspringen' then
            local want = lv > MOCK.level and 'gesperrt' or (lv < MOCK.level and 'nachholen' or 'empfohlen')
            assert(x.frame == want, 'Stufe ' .. lv .. ': ' .. x.frame .. ' statt ' .. want)
            n[want] = true
          end
        end
        assert(n.gesperrt and n.nachholen and n.empfohlen, 'nicht alle Rahmenarten geprüft')
      end)
      step('Bewegte Rahmen', function()
        MentorForeverFrame.tabs.now:Click(); MOCK.runTimers()
        local found
        for _, t in ipairs(MOCK.textures) do
          if type(t._texture) == 'string' and t._texture:find('Flipbooks\\naechster-schritt', 1, true) then found = true end
        end
        assert(found, 'kein bewegter Rahmen für den nächsten Schritt')
      end)
      step('Makro anlegen', function()
        local g = NS.activeGuide
        local idx, why = NS.Game.EnsureMacro(g.macros[1], g)
        assert(idx, 'Makro nicht angelegt: ' .. tostring(why))
        assert(MOCK.macros[1].body:find('Zauber75', 1, true), 'Zaubername nicht eingesetzt: ' .. MOCK.macros[1].body)
      end)
      step('M08 ersetzt M06', function()
        local g = NS.activeGuide
        local m6, m8
        for _, m in ipairs(g.macros) do if m.key == 'M06' then m6 = m elseif m.key == 'M08' then m8 = m end end
        local i6 = NS.Game.EnsureMacro(m6, g)
        local n = #MOCK.macros
        local i8 = NS.Game.EnsureMacro(m8, g)
        assert(i6 == i8 and #MOCK.macros == n, 'M08 hat kein M06 ersetzt')
      end)
      step('Eigenes Makro gleichen Namens bleibt', function()
        -- 1.0.1: Guide-Makros überschrieben gleichnamige eigene Makros; ein eigenes Makro ohne Zauber galt als erledigt.
        local g = NS.activeGuide
        local m
        for _, x in ipairs(g.macros) do
          if x ~= g.macros[1] and x.key ~= 'M06' and x.key ~= 'M08' and not x.replaces and not NS.Game.FindMacro(x) then m = x; break end
        end
        assert(m, 'kein freies Guide-Makro für den Test')
        local name = NS.Game.MacroName(m)
        table.insert(MOCK.macros, { name = name, icon = 1, body = '/petattack' })
        local own, n = #MOCK.macros, #MOCK.macros
        local idx, why = NS.Game.EnsureMacro(m, g)
        assert(not idx and why == 'taken', 'eigenes Makro nicht geschützt: ' .. tostring(why))
        assert(MOCK.macros[own].body == '/petattack' and #MOCK.macros == n, 'eigenes Makro verändert oder zweites angelegt')
        assert(NS.Game.MacroExists(m) == false and NS.Game.MacroTaken(m, g), 'eigenes Makro zählt als Guide-Makro')
        local p, whyp = NS.Game.PickupMacro(m, g)
        assert(not p and whyp == 'taken' and MOCK.macros[own].body == '/petattack', 'Klick auf die Zeile überschreibt')
        -- Makro aus 1.0.0 (von Mentor angelegt, aber nicht gemerkt): gleicher Text, wird übernommen
        MOCK.macros[own].body = NS.Game.MacroBody(m)
        MentorForeverCharDB.guideMacros = {}
        assert(NS.Game.MacroExists(m) == true and not NS.Game.MacroTaken(m, g), 'Mentor-Makro aus 1.0.0 nicht erkannt')
        assert(NS.Game.EnsureMacro(m, g) == own and #MOCK.macros == n, 'Mentor-Makro aus 1.0.0 nicht aktualisiert')
        assert(MentorForeverCharDB.guideMacros[m.key] == name, 'Makro nicht gemerkt')
        -- Selbst angelegt und später vom Spieler verändert: bleibt Mentors Makro
        MOCK.macros[own].body = MOCK.macros[own].body .. '\n/say hallo'
        assert(not NS.Game.MacroTaken(m, g), 'verändertes Mentor-Makro gilt als fremd')
        table.remove(MOCK.macros, own)
      end)
      step('Begleiter-Fähigkeiten je Tier', function()
        local savedName, savedLevel = UnitName, MOCK.petLevel
        UnitName = function(u) if u == 'pet' then return MOCK.petName end return 'Testlehrer' end
        MOCK.petFamily = 'Wolf'
        local ok, err = pcall(function()
          MentorForeverCharDB.petsLearned = nil
          MentorForeverCharDB.petLearned = { [2649] = true } -- Stand 1.0.0: je Charakter
          MOCK.petLevel, MOCK.petName = 12, 'Wolfi'
          assert(NS.Game.PetAbilityKnown(2649) == true, 'alte Liste nicht übernommen')
          assert(MentorForeverCharDB.petLearned == nil, 'alte Liste nicht entfernt')
          MOCK.petName = 'Grauer'
          assert(NS.Game.PetAbilityKnown(2649) == nil, 'neues Tier kennt Knurren des alten')
          NS.Game.RememberPetAbility(17253)
          MOCK.petName = 'Wolfi'
          assert(NS.Game.PetAbilityKnown(17253) == nil and NS.Game.PetAbilityKnown(2649) == true, 'Fähigkeiten vermischt')
          MOCK.petLevel = nil
          assert(NS.Game.PetAbilityKnown(2649) == nil, 'ohne Begleiter keine Auskunft')
        end)
        UnitName, MOCK.petLevel, MOCK.petName, MOCK.petFamily = savedName, savedLevel, nil, nil
        MentorForeverCharDB.petsLearned = nil
        assert(ok, err)
      end)
      step('Begleiter zu jung: grau im Reiter Jetzt', function()
        -- Spieltest 2026-12-02: Jäger 12, Tier 11, Mentor schickte zum Tierausbilder.
        local savedLevel, savedPet = MOCK.level, MOCK.petLevel
        MOCK.level, MOCK.petLevel = 12, 11
        local ok, err = pcall(function()
          local sec, waitSeen
          for _, x in ipairs(NS.Window.Entries('now')) do
            if x.header then sec = x.header
            elseif sec == NS.L.WINDOW_PET_WAITING then
              waitSeen = true
              assert(x.frame == 'gesperrt' and not x.action, 'wartende Begleiter-Aufgabe nicht grau oder mit Knopf')
              assert(x.detail:find('12', 1, true) and x.detail:find('11', 1, true), 'Hinweis ohne Stufen: ' .. tostring(x.detail))
            elseif sec == NS.L.WINDOW_NEXT and x.action and x.action[1] == NS.L.BTN_FIND_PET_TRAINER then
              assert(not x.detail:find('Zauber4188', 1, true), 'Großer Ausdauer Rang 2 trotz Tierstufe 11 zum Kaufen')
            end
          end
          assert(waitSeen, 'kein Abschnitt für wartende Begleiter-Fähigkeiten')
        end)
        MOCK.level, MOCK.petLevel = savedLevel, savedPet
        assert(ok, err)
      end)
      step('Importierte Kopie: neuere Fassung gewinnt', function()
        local id = NS.activeGuide.source and NS.activeGuide.source.id or NS.activeGuide.id
        local b = NS.Guides.Builtin(id)
        local copy = {}
        for k, v in pairs(b) do copy[k] = v end
        MentorForeverDB.guides[id] = copy
        copy.updated = b.updated
        assert(NS.Guides.Get(id) == b, 'gleich alte Import-Kopie verdeckt den eingebauten Guide')
        copy.updated = '2020-01-01'
        assert(NS.Guides.Get(id) == b, 'ältere Import-Kopie verdeckt den eingebauten Guide')
        copy.updated = '2099-01-01'
        assert(NS.Guides.Get(id) == copy, 'neuere Import-Kopie wird nicht verwendet')
        MentorForeverDB.guides[id] = nil
      end)
      step('Löschen erst nach Rückfrage', function()
        local g = { id = 'test-delete', class = 'HUNTER', title = { de = 'Zum Löschen' } }
        MentorForeverDB.guides[g.id] = g
        MOCK.popup = nil
        NS.Settings.ConfirmDelete(g)
        assert(MentorForeverDB.guides[g.id] == g, 'ohne Bestätigung gelöscht')
        assert(MOCK.popup and MOCK.popup.text_arg1 == 'Zum Löschen', 'keine Rückfrage gezeigt')
        local dlg = StaticPopupDialogs[MOCK.popup.which]
        assert(dlg.text:find('%s', 1, true), 'Rückfrage ohne Platz für den Titel')
        dlg.OnAccept(nil, MOCK.popup.data)
        assert(MentorForeverDB.guides[g.id] == nil, 'nach Bestätigung nicht gelöscht')
      end)
      step('Markierung verschwindet beim Ziel-Lehrer', function()
        local savedTom = MentorForeverDB.useTomTom
        MentorForeverDB.useTomTom = false
        NS.Travel.Start(nil, 1429, 0.5, 0.4, 'Testlehrer', { npc = 3352, kind = 'class' })
        assert(MOCK.waypoint and NS.Travel.active, 'Markierung nicht gesetzt')
        MOCK.fire('TRAINER_SHOW')
        assert(MOCK.waypoint == nil and NS.Travel.active == nil, 'Markierung bleibt nach dem Ansprechen stehen')
        -- Eigene Markierung des Spielers bleibt
        NS.Travel.Start(nil, 1429, 0.5, 0.4, 'Testlehrer', { npc = 1, kind = 'pet' })
        C_Map.SetUserWaypoint(UiMapPoint.CreateFromCoordinates(1429, 0.2, 0.2))
        NS.Waypoint.Clear()
        assert(MOCK.waypoint and MOCK.waypoint.position.x == 0.2, 'Markierung des Spielers entfernt')
        MOCK.waypoint = nil; NS.Travel.Stop()
        MentorForeverDB.useTomTom = savedTom
      end)
      step('Werkzeug-Makros', function()
        local TM = NS.ToolMacros
        assert(#TM.Available('HUNTER') == 4 and #TM.Available('WARRIOR') == 2, 'Tierausbilder- und Zähm-Makro nur für Jäger')
        local t = TM.LIST[2]
        local n = #MOCK.macros
        local idx, why, m = TM.Ensure(t)
        assert(idx and MOCK.macros[idx].body == '/mentor trainer' and MOCK.macros[idx].icon == 132212, 'Lehrer-Makro nicht angelegt: ' .. tostring(why))
        assert(MOCK.macros[idx].name == 'Lehrer' and MentorForeverCharDB.toolMacros.trainer == 'Lehrer', 'Name nicht gemerkt')
        assert(TM.Ensure(t) == idx and #MOCK.macros == n + 1, 'Zweites Anlegen darf kein neues Makro machen')
        assert(TM.Exists(t), 'Makro nicht gefunden')
        local p = TM.Pickup(TM.LIST[1])
        assert(p and MOCK.picked == p and MOCK.macros[p].body == '/mentor', 'Fenster-Makro nicht am Mauszeiger')
        table.insert(MOCK.macros, { name = 'Tierausbilder', icon = 1, body = '/say eigenes Makro' })
        local own = #MOCK.macros
        local i3, why3 = TM.Ensure(TM.LIST[3])
        assert(not i3 and why3 == 'taken' and MOCK.macros[own].body == '/say eigenes Makro', 'Eigenes Makro überschrieben')
        assert(not TM.Exists(TM.LIST[3]), 'Fremdes Makro zählt nicht als Werkzeug')
        table.remove(MOCK.macros, own)
        MOCK.combat = true; local ic, whyc = TM.Ensure(TM.LIST[3]); MOCK.combat = false
        assert(not ic and whyc == 'combat', 'Im Kampf kein Makro')
      end)
      step('Werkzeuge im Makros-Reiter', function() MentorForeverFrame.tabs.macros:Click(); MOCK.runTimers() end)
      step('Makro im Kampf', function() MOCK.combat = true; local idx, why = NS.Game.EnsureMacro(NS.activeGuide.macros[2], NS.activeGuide); MOCK.combat = false; assert(not idx and why == 'combat') end)
      step('Talent per Zauber-ID', function() local n = NS.Game.TalentNode({ key = 'x1', tree = 2, row = 1, col = 1, spell = 1020, name = { es = 'Nombre de México' } }, 'HUNTER'); assert(n and n.nodeID == 102, 'Talent nicht über spell gefunden') end)
      step('Talentrang', function() local t = NS.activeGuide.talents[1]; assert(NS.Game.TalentRank(t) == 2, 'Tödliche Aspekte nicht zugeordnet') end)
      step('Import', function()
        NS.Import.Open(importText)
        MentorForeverImportFrame.check:Click()
        MentorForeverImportFrame.apply:Click()
        assert(MentorForeverDB.guides['hunter-beispiel'], 'Import nicht gespeichert: ' .. tostring(MentorForeverImportFrame.result:GetText()))
        assert(NS.activeGuide.id == 'hunter-beispiel', 'Import nicht aktiv')
      end)
      step('Einstellungen', function() NS.Settings.Open(); NS.Settings.Refresh() end)
      step('Feedback', function()
        local F, FF = NS.Feedback, nil
        local info = F.Info()
        for _, want in ipairs({ 'Mentor Forever ' .. NS.VERSION, 'Game: 1.60.1 (71139), Interface 16001', 'Language: client deDE',
          'Character: HUNTER, level ', 'DWARF, Alliance', 'Guide: ' .. NS.activeGuide.id .. ', 2026-12-01, imported' }) do
          assert(info:find(want, 1, true), 'Infoblock ohne ' .. want .. ':\n' .. info)
        end
        assert(F.Encode('a b\n&=?ä~') == 'a%20b%0A%26%3D%3F%C3%A4~', 'Kodierung: ' .. F.Encode('a b\n&=?ä~'))
        local keepU, keepE = F.FORM_URL, F.FORM_INFO_ENTRY
        assert(F.HasForm() and F.Prefilled() and F.FormLink('x'):find('/viewform?usp=pp_url&entry.', 1, true), 'Formular-Adresse oder Feldkennung fehlt')
        F.FORM_URL, F.FORM_INFO_ENTRY = '', ''
        assert(F.FormLink() == nil and not F.Prefilled(), 'ohne Formular kein Link')
        NS.FeedbackUI.Open()
        FF = MentorForeverFeedbackFrame
        assert(FF.formMissing:IsShown() and not FF.formBox:IsShown() and not FF.formSelect:IsShown(), 'Hinweis ohne Formular fehlt')
        assert(FF.ghBox:GetText() == F.ISSUES_URL and FF.info:GetText() == info, 'GitHub-Link oder Infoblock fehlt')
        assert(FF.infoNote:GetText() == NS.L.FEEDBACK_INFO_PASTE, 'Hinweis zum Einfügen fehlt')
        F.FORM_URL, F.FORM_INFO_ENTRY = 'https://docs.google.com/forms/d/e/X/viewform', 'entry.42'
        NS.FeedbackUI.Refresh()
        local link = FF.formBox:GetText()
        assert(FF.formBox:IsShown() and not FF.formMissing:IsShown(), 'Formular-Link nicht sichtbar')
        assert(link:find('viewform?usp=pp_url&entry.42=Mentor%20Forever%20', 1, true) and link:find('%0AGuide%3A%20' .. NS.activeGuide.id, 1, true), 'Link: ' .. link)
        assert(FF.infoNote:GetText() == NS.L.FEEDBACK_INFO_IN_LINK, 'Hinweis „steckt im Link“ fehlt')
        F.FORM_URL = 'https://example.test/viewform?hl=de'
        assert(F.FormLink('x') == 'https://example.test/viewform?hl=de&usp=pp_url&entry.42=x', 'zweiter Parameter: ' .. F.FormLink('x'))
        F.FORM_INFO_ENTRY = ''
        assert(F.FormLink() == F.FORM_URL, 'ohne Feldkennung nur die Adresse')
        FF.formBox:SetText('kaputt'); FF.formBox:GetScript('OnTextChanged')(FF.formBox, true)
        assert(FF.formBox:GetText() == link, 'Link-Feld ließ sich ändern')
        FF.formSelect:Click()
        assert(FF.copyHint:GetText() == NS.L.SETTINGS_PROMPT_COPY_HINT, 'Kopierhinweis fehlt')
        MOCK.combat = true; NS.FeedbackUI.Toggle(); NS.FeedbackUI.Toggle(); MOCK.combat = false
        assert(NS.FeedbackUI.IsShown(), 'im Kampf nicht zu öffnen')
        MentorForeverFrame.feedback:Click()
        assert(not NS.FeedbackUI.IsShown(), 'Knopf im Fenster schließt nicht')
        MentorForeverFrame.feedback:Click()
        assert(NS.FeedbackUI.IsShown(), 'Knopf im Fenster öffnet nicht')
        F.FORM_URL, F.FORM_INFO_ENTRY = keepU, keepE
      end)
      step('Guide wieder wechseln', function() NS.Guides.SetActive('hunter-bm-doccr0c'); NS.SelectGuide(); assert(NS.activeGuide.id == 'hunter-bm-doccr0c') end)
      step('Befehle', function() for _, c in ipairs({ 'debug', 'talente', 'reset', 'hilfe', 'stufen', 'makros', 'import', 'optionen', 'feedback' }) do SlashCmdList.MENTORFOREVER(c) end MOCK.runTimers() end)
      step('Stufenaufstieg', function()
        MentorForeverFrame:Hide()
        MOCK.level = 13; MOCK.fire('PLAYER_LEVEL_UP', 13); MOCK.runTimers()
        assert(not NS.Window.IsShown(), 'Fenster öffnet beim Stufenaufstieg, obwohl das standardmäßig aus ist')
        MentorForeverDB.openOnLevelUp = true
        MOCK.combat = true; MOCK.fire('PLAYER_LEVEL_UP', 13); MOCK.runTimers(); MOCK.combat = false
        assert(not NS.Window.IsShown(), 'Fenster öffnet im Kampf')
        MOCK.fire('PLAYER_LEVEL_UP', 13); MOCK.runTimers()
        assert(NS.Window.IsShown(), 'eingeschaltet öffnet das Fenster nicht')
        MentorForeverDB.openOnLevelUp = false
      end)
      step('Lehrer merken', function() MOCK.fire('TRAINER_SHOW'); assert(MentorForeverDB.trainersSeen[3352], 'Lehrer nicht gemerkt') end)
      step('Ereignisse', function() for _, e in ipairs({ 'SPELLS_CHANGED', 'UPDATE_MACROS', 'TRAIT_CONFIG_UPDATED', 'PLAYER_REGEN_ENABLED' }) do MOCK.fire(e) end MOCK.runTimers() end)
      step('Daten laden', function() local d = NS.Data.Load(); assert(d and #d.Trainers > 200 and #d.Taming > 50, 'Datenmodul nicht geladen') end)
      step('Begleiter-Daten', function()
        local D = NS.Data
        local bite3, growl = D.PetAbility(17256), D.PetAbility(2649)
        assert(bite3 and bite3.name == 'Bite' and bite3.rank == 3 and bite3.source == 'tame' and bite3.notFamilies, 'Biss 3 fehlt oder falsch')
        assert(growl and growl.source == 'trainer' and growl.rank == 1, 'Knurren 1 nicht beim Tierlehrer')
        assert(D.PetAbility(24507).check, 'Abweichung Schattenwiderstand 4 nicht markiert')
        local t = D.PetAbilityTamers(17256)
        assert(#t >= 1 and t[1].minLevel <= t[#t].minLevel, 'Kein Tier für Biss 3')
        local src = NS.Window.PetSource(17256)
        assert(src:find('Durch Zähmen', 1, true) and src:find('Begleiter ab Stufe 16', 1, true), 'Herkunft Biss 3: ' .. src)
        assert(NS.Window.PetSource(4188):find('Beim Tierausbilder', 1, true), 'Herkunft Große Ausdauer 2')
        assert(NS.Window.PetSource(3009):find('Nur:', 1, true), 'Familien fehlen bei Klaue 8')
        assert(NS.Window.PetSource(24507):find('zu prüfen', 1, true), 'Prüfhinweis fehlt')
        assert(NS.Window.PetSource(75) == '', 'Kein Begleiter-Zauber, keine Herkunft')
      end)
      step('Stufenbuch mit Begleiter-Fähigkeiten', function() MentorForeverFrame.tabs.levels:Click(); MOCK.runTimers(); MentorForeverFrame.tabs.now:Click() end)
      step('Daten im Kampf', function() local keep = MentorForever_Data; MentorForever_Data = nil; MOCK.combat = true; local d, why = NS.Data.Load(); MOCK.combat = false; MentorForever_Data = keep; assert(not d and why == 'combat') end)
      local LINK = 'Mein Build: https://talentsforever.com/hunter/25/53200005-1--A2CBAHQ-12?b=70755&d=261201 viel Spaß'
      step('Talent-Link lesen', function()
        local base = NS.Guides.Active('HUNTER')
        local g, info = NS.TalentLink.Import(LINK, base)
        assert(g, 'Link nicht gelesen: ' .. tostring(info))
        local o = table.concat(g.talentOrder, ' ')
        assert(o == 't1_1 t1_1 t1_3 t1_3 t1_2 t1_2 t1_2 t1_1 t1_1 t1_1 t1_8 t1_8 t1_8 t1_8 t1_8 t2_1', 'Reihenfolge: ' .. o)
        assert(not info.guessed and not info.partial and info.points[1] == 15 and info.points[2] == 1 and info.points[3] == 0, 'Punkte je Baum')
        assert(g.talents[1].name.de == 'Tödliche Aspekte' and g.talents[1].note, 'Name und Hinweis aus dem Grund-Guide fehlen')
        assert(g.talents[#g.talents].name.en == 'Hawk Eye', 'Name aus den Talentdaten fehlt')
        assert(g.id == 'hunter-bm-doccr0c-link' and g.title.de:find('talentsforever'), 'id/Titel: ' .. g.id)
        assert(#g.trainer == #base.trainer and #g.macros == #base.macros, 'Lehrer/Makros nicht übernommen')
        local r = NS.Format.Validate(g)
        assert(#r.errors == 0 and #r.warnings == 0, 'Guide aus Link ungültig: ' .. (r.errors[1] and r.errors[1].code or '') .. (r.warnings[1] and r.warnings[1].code or ''))
        local again = NS.TalentLink.Import(LINK, g)
        assert(again.id == 'hunter-bm-doccr0c-link', 'Link auf Link-Guide: ' .. again.id)
      end)
      step('Talent-Link ohne Reihenfolge', function()
        local g, info = NS.TalentLink.Import('https://talentsforever.com/de/hunter/60/53200005-1--12', nil)
        assert(g and info.guessed, 'keine geschätzte Reihenfolge')
        assert(table.concat(g.talentOrder, ' ') == 't1_1 t1_1 t1_1 t1_1 t1_1 t1_2 t1_2 t1_2 t1_3 t1_3 t1_8 t1_8 t1_8 t1_8 t1_8 t2_1', table.concat(g.talentOrder, ' '))
        assert(g.id == 'hunter-link' and #NS.Format.Validate(g).errors == 0, 'Guide ohne Grund-Guide ungültig')
      end)
      step('Talent-Link mit Legacy', function()
        local g, info = NS.TalentLink.Import('https://talentsforever.com/hunter/25/53200005-1--1-0-2-A2CBAHQ-12', nil)
        assert(g and not info.guessed and #g.talentOrder == 16, 'Legacy-Teil stört')
        local g2, info2 = NS.TalentLink.Import('https://talentsforever.com/hunter/25/53200005-1--A2-12', nil)
        assert(g2 and info2.partial and #g2.talentOrder == 16 and g2.talentOrder[5] == 't1_1' and g2.talentOrder[6] == 't1_2', 'Teil-Reihenfolge')
      end)
      step('Talent-Link Fehler', function()
        local function why(t) local g, w = NS.TalentLink.Import(t, nil); assert(not g, 'angenommen: ' .. t); return w end
        assert(why('https://talentsforever.com/hunter/60/53200005-1-') == 'oldVersion', 'ohne Version')
        assert(why('https://talentsforever.com/hunter/60/53200005-1--A-11') == 'oldVersion', 'Version 11')
        assert(why('https://talentsforever.com/hunter/builds') == 'bad', 'keine Talentseite')
        assert(why('https://talentsforever.com/monk/60/5-5-5-12') == 'class', 'Klasse')
        assert(why('https://talentsforever.com/hunter/60/5555555555555555-5555555555555555-555555555555555555-12') == 'tooMany', 'zu viele Punkte')
        assert(why('https://talentsforever.com/hunter/60/0-0-0-12') == 'empty', 'leer')
        local keep = MentorForever_Data.Talents.MAGE; MentorForever_Data.Talents.MAGE = nil
        local w = why('https://talentsforever.com/mage/60/5-5-5-12'); MentorForever_Data.Talents.MAGE = keep
        assert(w == 'noTalents', 'Klasse ohne Talentdaten')
      end)
      step('Talent-Link im Fenster', function()
        NS.Import.Open(LINK)
        MentorForeverImportFrame.check:Click()
        MentorForeverImportFrame.apply:Click()
        assert(NS.activeGuide.id == 'hunter-bm-doccr0c-link', 'Link-Guide nicht aktiv: ' .. tostring(MentorForeverImportFrame.result:GetText()))
        assert(NS.activeGuide.trainer and #NS.activeGuide.trainer > 20, 'Lehrer fehlen im Link-Guide')
        NS.Import.Open('https://talentsforever.com/hunter/60/53200005-1-')
        MentorForeverImportFrame.check:Click()
        assert(MentorForeverImportFrame.result:GetText():find('talentsforever'), 'Fehlermeldung zum alten Link fehlt')
        MentorForeverImportFrame:Hide()
        NS.Guides.SetActive('hunter-bm-doccr0c'); NS.SelectGuide()
      end)
      step('Spielerort', function() local m, x, y = NS.Data.PlayerPlace(); assert(m == 1429 and x == 0.5 and y == 0.4) end)
      step('Ziel auf Karte', function() assert(NS.Waypoint.Set(1429, 0.5, 0.4, 'Test') == 'map' and MOCK.waypoint and MOCK.superTrack) end)
      step('Ziel ungültig', function() local r, why = NS.Waypoint.Set(1429, 1.5, 0.4, 'Test'); assert(not r and why == 'place'); r, why = NS.Waypoint.Set(9999, 0.5, 0.5, 'Test'); assert(not r and why == 'map') end)
      step('Ziel mit TomTom', function()
        rawset(_G, 'TomTom', { AddWaypoint = function(self, m, x, y, o) MOCK.tomtom = { m, x, y, o.title }; return 'uid' end, RemoveWaypoint = function() end })
        local r = NS.Waypoint.Set(1429, 0.3, 0.2, 'Lehrer'); TomTom = nil
        assert(r == 'tomtom' and MOCK.tomtom[1] == 1429 and MOCK.tomtom[4] == 'Lehrer')
      end)
      step('Lehrer finden', function()
        MOCK.waypoint = nil; MOCK.level = 13
        local e, how = NS.Trainers.FindAndMark('class')
        assert(e and how == 'map' and MOCK.waypoint, 'kein Lehrer markiert')
        assert(not e.starter, 'Startgebiet-Lehrer trotz Stufe 13')
        local d = MentorForever_Data
        local t; for _, x in ipairs(d.Trainers) do if x.npc == e.npc then t = x end end
        assert(t.class == 'HUNTER' and t.kind == 'class' and t.faction ~= 'Horde', 'falscher Lehrer')
      end)
      step('Lehrer Stufe 3', function() MOCK.level = 3; local e = NS.Trainers.Nearest('class'); MOCK.level = 13; assert(e, 'kein Lehrer für Stufe 3') end)
      step('Tierausbilder', function() local e, how = NS.Trainers.FindAndMark('pet'); assert(e and how, 'kein Tierausbilder') end)
      step('Anderer Kontinent', function()
        MOCK.playerMap = 1438
        local e, dist, note = NS.Trainers.Nearest('class', { faction = 'Alliance', level = 20 })
        MOCK.playerMap = 1429
        assert(e and (dist or note == 'continent' or note == 'route'), 'Kontinent-Suche kaputt')
      end)
      step('Lehrer mit Wegbeschreibung', function()
        -- Spieltest 2026-12-01: Nachtelf Stufe 11 in Auberdine bekam Kaerbrus im Teufelswald (Stufe 48+).
        -- Jetzt: Lehrer in Darnassus mit Schiff nach Rut'theran und Portal, die Markierung rückt nach jeder Fahrt weiter.
        -- Kalimdor grob nachgebaut (Yards): Dunkelküste, Teldrassil, Darnassus, Teufelswald, Eschental.
        local saved = {}
        for _, m in ipairs({ 1439, 1440, 1448 }) do saved[m] = MOCK.continent[m]; MOCK.continent[m] = 2 end
        MOCK.worldOffset = { [1439] = { 0, 0, 6000 }, [1438] = { -3000, -2000, 5000 }, [1457] = { -2600, -600, 1500 },
          [1448] = { 3000, 1500, 5000 }, [1440] = { 0, 5500, 6000 } }
        NS.Travel.Reset()
        MOCK.playerMap, MOCK.playerX, MOCK.playerY, MOCK.level = 1439, 0.37, 0.441, 11
        local ok, err = pcall(function()
          local e, dist, note, steps = NS.Trainers.Nearest('class', { faction = 'Alliance' })
          assert(e and e.npc ~= 5501, 'Kaerbrus im Teufelswald statt Darnassus')
          assert(e.map == 1457 and note == 'route' and #steps == 2, 'kein Weg nach Darnassus: ' .. tostring(e and e.map) .. ' ' .. tostring(note))
          assert(steps[1].kind == 'boat' and steps[1].map == 1439 and steps[1].to == 1438, 'erster Schritt nicht das Schiff nach Rut\'theran')
          assert(steps[2].kind == 'portal' and steps[2].map == 1438 and steps[2].to == 1457, 'zweiter Schritt nicht das Portal')
          assert(NS.Travel.LevelPenalty(1448, 11) > 0 and NS.Travel.LevelPenalty(1457, 11) == 0, 'Stufenaufschlag falsch')
          MOCK.printed = {}; MOCK.waypoint = nil
          local e2, how = NS.Trainers.FindAndMark('class')
          assert(e2 and how == 'map' and MOCK.waypoint.uiMapID == 1439, 'Markierung nicht am Anleger')
          local text = table.concat(MOCK.printed, '\n')
          assert(text:find('Karte1438', 1, true) and text:find('Portal', 1, true), 'Wegbeschreibung fehlt im Chat: ' .. text)
          -- Ankunft in Rut'theran: Markierung springt zum Portal
          MOCK.playerMap, MOCK.playerX, MOCK.playerY = 1438, 0.55, 0.95
          MOCK.fire('ZONE_CHANGED_NEW_AREA')
          assert(MOCK.waypoint.uiMapID == 1438 and NS.Travel.active.i == 2, 'Schritt 2 nicht erreicht')
          -- Durch das Portal: Markierung auf dem Lehrer
          MOCK.playerMap, MOCK.playerX, MOCK.playerY = 1457, 0.5, 0.5
          MOCK.fire('ZONE_CHANGED')
          assert(MOCK.waypoint.uiMapID == 1457 and math.abs(MOCK.waypoint.position.x - e2.x) < 1e-6, 'Markierung nicht beim Lehrer')
          -- Ohne Wasser dazwischen bleibt es beim Fußweg
          MOCK.playerMap, MOCK.playerX, MOCK.playerY = 1457, 0.5, 0.2
          local e3, d3, n3, s3 = NS.Trainers.Nearest('class', { faction = 'Alliance' })
          assert(e3 and e3.map == 1457 and d3 and not n3 and #s3 == 0, 'Fußweg in Darnassus falsch')
        end)
        for m, v in pairs(saved) do MOCK.continent[m] = v end
        MOCK.worldOffset = nil; NS.Travel.Reset(); NS.Travel.Stop()
        MOCK.playerMap, MOCK.playerX, MOCK.playerY, MOCK.level = 1429, 0.5, 0.4, 13
        assert(ok, err)
      end)
      step('Nicht gelernter Zauber heißt nein, nicht „keine Auskunft“', function()
        -- Spieltest 2026-12-01: Lehrer-Aufgabe zeigte „Das Spiel gibt dazu keine Auskunft“, weil SpellKnown nil statt false gab.
        local saved = MOCK.known[136]
        MOCK.known[136] = nil
        assert(NS.Game.SpellKnown(136) == false, 'nicht gelernter Zauber ergibt ' .. tostring(NS.Game.SpellKnown(136)))
        MOCK.known[136] = true
        assert(NS.Game.SpellKnown(136) == true, 'gelernter Zauber nicht erkannt')
        MOCK.known[136] = nil
        local t = { kind = 'trainer', level = 12, items = { { ['do'] = 'learn', spells = { 136 } } } }
        local st = NS.Tasks.Status(t, NS.Game.State())
        MOCK.known[136] = saved
        assert(st == 'open', 'Lehrer-Aufgabe ist ' .. tostring(st) .. ' statt open')
      end)
      step('Ohne Ort', function() MOCK.playerMap = nil; local e, dist, note = NS.Trainers.Nearest('class'); MOCK.playerMap = 1429; assert(e and not dist and note == 'position') end)
      step('Lehrer selbst gelernt', function()
        MentorForeverDB.trainersSeen[999001] = { name = 'Neuer Lehrer', map = 1429, x = 0.5, y = 0.4, class = 'HUNTER', faction = 'Alliance' }
        MentorForeverDB.trainersSeen[999002] = { name = 'Berufslehrer', map = 1429, x = 0.5, y = 0.4, class = 'HUNTER', trade = true }
        local e, dist = NS.Trainers.Nearest('class')
        MentorForeverDB.trainersSeen[999001] = nil; MentorForeverDB.trainersSeen[999002] = nil
        assert(e and e.npc == 999001 and dist == 0 and NS.Trainers.Name(e) == 'Neuer Lehrer', 'gemerkter Lehrer nicht genutzt')
      end)
      step('Lehrer Befehle', function() SlashCmdList.MENTORFOREVER('lehrer'); SlashCmdList.MENTORFOREVER('tierlehrer') end)
      step('Lehrer-Knopf', function() MentorForeverFrame.trainer:Click('LeftButton'); MentorForeverFrame.trainer:Click('RightButton') end)
      step('Zähm-Orte auf der Karte', function()
        local T = 'MentorForeverTamingPinTemplate'
        assert(#WorldMapFrame.dataProviders == 1, 'Datenanbieter nicht an der Weltkarte')
        MOCK.level, MOCK.mapID = 8, 1438
        WorldMapFrame:Show(); WorldMapFrame:RefreshAll()
        local pins = MOCK.pins[T] or {}
        assert(#pins >= 5, 'zu wenige Pfoten auf Teldrassil: ' .. #pins)
        local high, low
        for _, p in ipairs(pins) do
          if p.spot.entry.npc == 276101 then high = p elseif p.spot.entry.npc == 2042 then low = p end
        end
        assert(high and low, 'Nightscreech oder Nightsaber fehlt')
        assert(high.frameLevelType and high.normalizedX == high.spot.x, 'Pin nicht platziert')
        high:OnMouseEnter()
        local tip = table.concat(MOCK.tooltip, '\n')
        assert(tip:find('Nightscreech', 1, true) and tip:find('Raubvogel', 1, true) and tip:find('Stufe 10', 1, true), 'Tooltip unvollständig: ' .. tip)
        assert(tip:find('Zauber1265054 (Rang 1)', 1, true), 'Fähigkeit mit Rang fehlt: ' .. tip)
        assert(tip:find('ab Stufe 10', 1, true), 'Hinweis „zu hoch“ fehlt: ' .. tip)
        -- Name in Spielsprache: erst unbekannt (englischer Ersatz), kurz darauf vom Client geliefert
        MOCK.npcNames[276101] = 'Nachtkreischer'
        MOCK.runTimers()
        tip = table.concat(MOCK.tooltip, '\n')
        assert(tip:find('Nachtkreischer', 1, true), 'Tooltip nicht mit Namen in Spielsprache neu aufgebaut: ' .. tip)
        MOCK.npcNames[276101] = nil
        low:OnMouseEnter()
        tip = table.concat(MOCK.tooltip, '\n')
        assert(tip:find('Stufe 5–6', 1, true) and not tip:find('ab Stufe', 1, true), 'Tooltip Nightsaber: ' .. tip)
        MOCK.waypoint = nil
        low:OnClick('LeftButton')
        assert(MOCK.waypoint and MOCK.waypoint.uiMapID == 1438 and MOCK.waypoint.position.x == low.spot.x, 'Ziel nicht gesetzt')
        assert(MOCK.printed[#MOCK.printed]:find('Nightsaber', 1, true), 'keine Bestätigung im Chat')
        -- Schalter im Filtermenü der Weltkarte
        local menu = MOCK.menus and MOCK.menus.MENU_WORLD_MAP_TRACKING
        assert(menu, 'kein Eintrag im Filtermenü der Weltkarte')
        local root = { items = {} }
        function root:CreateDivider() end
        function root:CreateTitle(t) self.title = t end
        function root:CreateCheckbox(text, isChecked, toggle) self.items[#self.items + 1] = { text = text, isChecked = isChecked, toggle = toggle } end
        menu(nil, root)
        local cb = root.items[1]
        assert(cb and cb.text == 'Zähm-Orte' and cb.isChecked() == true, 'Schalter im Filtermenü fehlt')
        cb.toggle()
        assert(#MOCK.pins[T] == 0 and cb.isChecked() == false, 'Schalter im Filtermenü blendet nicht aus')
        cb.toggle()
        assert(#MOCK.pins[T] == #pins, 'Schalter im Filtermenü blendet nicht ein')
        NS.MapPins.SetEnabled(false)
        assert(#MOCK.pins[T] == 0 and MentorForeverDB.mapTaming == false, 'Abschalten wirkt nicht')
        NS.Settings.Refresh()
        NS.MapPins.SetEnabled(true)
        assert(#MOCK.pins[T] == #pins, 'Einschalten wirkt nicht')
        MOCK.mapID = 1429
        WorldMapFrame:RefreshAll()
        MOCK.level = 13
        WorldMapFrame:Hide()
      end)
      step('Reiter Zähmen: Fähigkeiten lernen', function()
        MOCK.level = 40
        MentorForeverDB.tameView = nil
        MentorForeverFrame.tabs.tame:Click(); MOCK.runTimers()
        assert(NS.Window.tab == 'tame' and NS.Window.TameView() == 'learn', 'Reiter Zähmen nicht in der Ansicht Fähigkeiten')
        local rows = {}
        for _, f in ipairs(MOCK.frames) do if rawget(f, 'spell') and f._shown then rows[#rows + 1] = f end end
        assert(#rows >= 15, 'zu wenige Ränge im Fenster: ' .. #rows)
        local bite4, withTamer
        for _, f in ipairs(rows) do
          if f.spell == 17257 then bite4 = f end
          if rawget(f, 'preview') and not withTamer then withTamer = f end
          local p = NS.Data.PetAbility(f.spell)
          assert(p and p.source == 'tame', 'Rang ohne Zähmen im Fenster: ' .. f.spell)
        end
        assert(not bite4 or bite4.detail:GetText():find('Ab Stufe 24', 1, true), 'Biss 4 ohne Stufe')
        assert(withTamer, 'kein Rang mit Tier')
        assert(withTamer.detail:GetText():find('Empfohlenes Tier', 1, true), 'Tier fehlt im Text: ' .. withTamer.detail:GetText())
        local best = NS.MapPins.BestTamer(withTamer.spell)
        assert(best and best.npc == withTamer.preview.npc, 'Vorschau zeigt nicht das empfohlene Tier')
        MOCK.creature = nil
        withTamer._scripts.OnEnter(withTamer); MOCK.runTimers()
        assert(NS.ModelPreview.IsShown() and MOCK.creature == best.npc, 'keine Vorschau des Tiers')
        withTamer._scripts.OnLeave(withTamer)
        MOCK.waypoint = nil
        withTamer.action:Click()
        assert(MOCK.waypoint, 'Ziel für Tier nicht gesetzt')
        -- Bester Tamer: zähmbar vor zu hoch
        MOCK.level = 10
        local t = NS.MapPins.BestTamer(17255) -- Biss 2
        assert(t and t.minLevel <= 10, 'BestTamer wählt ein zu hohes Tier')
        MOCK.level = 40
      end)
      step('Reiter Zähmen: Besondere Tiere', function()
        NS.Window.SetTameView('special'); MOCK.runTimers()
        assert(MentorForeverDB.tameView == 'special', 'Ansicht nicht gespeichert')
        local rows = {}
        for _, f in ipairs(MOCK.frames) do
          if rawget(f, 'preview') and not rawget(f, 'spell') and f._shown then rows[#rows + 1] = f end
        end
        assert(#rows >= 10, 'zu wenige besondere Tiere im Fenster: ' .. #rows)
        local seen = {}
        for _, f in ipairs(rows) do
          assert(not seen[f.preview.npc], 'Tier doppelt im Fenster: ' .. f.preview.npc); seen[f.preview.npc] = true
          assert(f.preview.faction ~= 'Horde', 'Horde-Tier für Allianz gezeigt')
          assert(f.preview.special, 'kein besonderes Tier: ' .. f.preview.npc)
        end
        local zaricotl
        for _, f in ipairs(rows) do if f.preview.npc == 2931 then zaricotl = f end end
        assert(zaricotl, 'Zaricotl fehlt')
        local text = zaricotl.detail:GetText()
        assert(text:find('Zauber24579 (Rang 1)', 1, true) and not text:find('{spell:', 1, true), 'Platzhalter nicht ersetzt: ' .. text)
        assert(text:find('Selten', 1, true), 'Marke fehlt: ' .. text)
        -- Dasselbe Tier auf der Karte: Tooltip mit Besonderheit, kein doppelter Pin
        WorldMapFrame:Show(); MOCK.mapID = 1418; WorldMapFrame:RefreshAll()
        local n = 0
        for _, pin in ipairs(MOCK.pins['MentorForeverTamingPinTemplate'] or {}) do
          if pin.spot.entry.npc == 2931 then n = n + 1; pin:OnMouseEnter() end
        end
        assert(n == 1, 'Zaricotl nicht genau einmal auf der Karte: ' .. n)
        local tip = table.concat(MOCK.tooltip, '\n')
        assert(tip:find('Selten', 1, true) and tip:find('Zauber24579', 1, true), 'Karten-Tooltip ohne Besonderheit: ' .. tip)
        WorldMapFrame:Hide(); MOCK.mapID = 1429
        local r = rows[1]
        assert(r.preview.minLevel <= 40, 'erste Zeile nicht jetzt zähmbar')
        assert(r.title:GetText() ~= '' and r.detail:GetText():find('Stufe', 1, true), 'Zeile unvollständig: ' .. tostring(r.detail:GetText()))
        MOCK.creature, MOCK.modelLoaded = nil, false
        r._scripts.OnEnter(r); MOCK.runTimers()
        assert(NS.ModelPreview.IsShown() and MOCK.creature == r.preview.npc, 'Vorschau ohne Modell')
        assert(MentorForeverModelPreview.icon._shown, 'Ersatzsymbol fehlt, solange kein Modell da ist')
        MOCK.modelLoaded = true
        r._scripts.OnLeave(r); r._scripts.OnEnter(r)
        assert(not MentorForeverModelPreview.icon._shown, 'Ersatzsymbol trotz geladenem Modell')
        r._scripts.OnLeave(r)
        assert(not NS.ModelPreview.IsShown(), 'Vorschau bleibt offen')
        MOCK.waypoint = nil
        r.action:Click()
        assert(MOCK.waypoint and MOCK.waypoint.uiMapID, 'Ziel nicht gesetzt')
        NS.Window.SetTameView('learn')
      end)
      step('Reiter Zähmen: Schalter und Befehle', function()
        NS.Window.SetTamingEnabled(false)
        assert(NS.Window.tab == 'now' and not MentorForeverFrame.tabs.tame:IsShown() and MentorForeverDB.tamingTab == false, 'Abschalten wirkt nicht')
        SlashCmdList.MENTORFOREVER('zaehmen')
        assert(NS.Window.tab == 'now', 'Befehl öffnet abgeschalteten Reiter')
        NS.Settings.Refresh()
        NS.Window.SetTamingEnabled(true)
        SlashCmdList.MENTORFOREVER('tame'); MOCK.runTimers()
        assert(NS.Window.tab == 'tame', 'Befehl öffnet den Reiter nicht')
        MOCK.class = 'WARRIOR'; NS.Window.Refresh(true); MOCK.class = 'HUNTER'
        assert(NS.Window.tab == 'now' and not MentorForeverFrame.tabs.tame:IsShown(), 'Reiter Zähmen für Krieger sichtbar')
        MOCK.level = 13
      end)
      step('Minikarte', function() MentorForeverMinimapButton:Click('LeftButton'); MentorForeverMinimapButton:Click('RightButton') end)
      return table.concat(errors, '\n'), #MOCK.printed
    end""")
    example = lua.eval("function() local t = NS.Prompt.Text('de') return t:sub((t:find('!MENTOR1!', t:find('BEISPIEL'), true))) end")()
    errs, printed = steps(example)
    check(errs == "", "Rauchtest ohne Fehler:\n" + errs)
    check_globals([str(k) for k in lua.globals().GLOBAL_WRITES.keys()])
    print("  %d Dateien geladen, %d Chatmeldungen" % (loaded, printed))
    if os.environ.get("MENTOR_CHAT"):
        for m in lua.globals().MOCK.printed.values():
            print("    | " + str(m))


# Globale Namen, die das Spiel verlangt: gespeicherte Variablen (TOC), Slash-Befehle, die Tabelle für die
# Klassenmodule, das Daten-Modul, das Mixin der Kartenpins (XML) und benannte Fenster. Alle mit Präfix.
GLOBALS_ALLOWED = {"MentorForever", "MentorForeverDB", "MentorForeverCharDB", "MentorForever_Data",
                   "SLASH_MENTORFOREVER1", "SLASH_MENTORFOREVER2", "MentorForeverTamingPinMixin"}


def check_globals(written):
    """Keine unnötigen globalen Variablen: alles, was das Addon im Rauchtest global anlegt, steht in
    GLOBALS_ALLOWED oder ist ein benanntes Fenster mit Präfix MentorForever."""
    print("Globale Namen")
    extra = sorted(n for n in written if n not in GLOBALS_ALLOWED and not re.match(r"^MentorForever[A-Z]\w*$", n))
    check(not extra, "unnötige globale Variablen: " + ", ".join(extra))
    print("  %d globale Namen angelegt, alle erlaubt" % len(written) if not extra else "")


# Veraltete oder entfernte Spielfunktionen. Quelle: Kethos WoW-API-Erweiterung (Annotationen, Blizzard_Deprecated)
# und die Spieldokumentation des Forever-Clients (Blizzard_APIDocumentationGenerated, Zweig „forever“).
# Ersatz: C_SpellBook.IsSpellKnown / IsSpellInSpellBook, C_Spell.*, C_AddOns.*, Settings.*,
# C_CurrencyInfo.GetCoinTextureString, Frame:SetResizeBounds.
DEPRECATED = ["IsSpellKnown", "IsPlayerSpell", "IsSpellKnownOrOverridesKnown", "GetSpellInfo", "GetSpellTexture",
              "GetSpellSubtext", "GetSpellCooldown", "GetSpellCharges", "GetSpellLink", "IsAddOnLoaded", "LoadAddOn",
              "GetAddOnMetadata", "GetAddOnInfo", "GetNumAddOns", "EnableAddOn", "DisableAddOn",
              "InterfaceOptions_AddCategory", "InterfaceOptionsFrame_OpenToCategory", "GetCoinTextureString",
              "GetCoinText", "GetItemInfo", "GetItemIcon", "GetItemCount", "UnitAura", "UnitBuff", "UnitDebuff",
              "SetMinResize", "SetMaxResize", "SendChatMessage", "message", "getn", "foreach", "foreachi"]


def strip_lua(code):
    """Entfernt Kommentare und Zeichenketten grob, damit nur Code geprüft wird."""
    code = re.sub(r"--\[(=*)\[.*?\]\1\]", " ", code, flags=re.S)
    code = re.sub(r"\[(=*)\[.*?\]\1\]", '""', code, flags=re.S)
    code = re.sub(r'"(?:\\.|[^"\\\n])*"', '""', code)
    code = re.sub(r"'(?:\\.|[^'\\\n])*'", "''", code)
    return re.sub(r"--[^\n]*", " ", code)


def test_deprecated():
    """Kein veralteter Code: keine der Funktionen aus DEPRECATED, weder global noch als Methode (a:SetMinResize).
    Erlaubt ist der Ersatz in einer C_-Tabelle (C_AddOns.LoadAddOn)."""
    print("Veraltete Spielfunktionen")
    pat = re.compile(r"(?<![\w.])(?:(:)\s*)?\b(" + "|".join(DEPRECATED) + r")\b")
    hits = []
    for p in sorted((ROOT / "addon").rglob("*.lua")):
        code = strip_lua(p.read_text(encoding="utf-8"))
        for m in pat.finditer(code):
            before = code[max(0, m.start() - 1):m.start()]
            if before == "." and not m.group(1):
                continue
            line = code.count("\n", 0, m.start()) + 1
            hits.append("%s:%d %s" % (p.relative_to(ROOT), line, m.group(2)))
    check(not hits, "veraltete Spielfunktionen: " + "; ".join(hits))


def test_pkgmeta():
    """Jeder Modulordner unter addon/ muss in .pkgmeta unter move-folders stehen, sonst liefert der
    BigWigs-Packager ihn nicht als eigenen Addon-Ordner aus."""
    text = (ROOT / ".pkgmeta").read_text(encoding="utf-8")
    block = text.split("move-folders:", 1)[1] if "move-folders:" in text else ""
    block = re.split(r"\n\S", block, maxsplit=1)[0]
    moved = dict(re.findall(r"^\s+MentorForever/addon/(\S+):\s*(\S+)\s*$", block, flags=re.M))
    folders = sorted(p.name for p in (ROOT / "addon").iterdir() if p.is_dir() and (p / (p.name + ".toc")).exists())
    check(len(folders) >= 3, ".pkgmeta: keine Modulordner unter addon/ gefunden")
    for name in folders:
        check(moved.get(name) == name, ".pkgmeta: move-folders fehlt addon/%s" % name)
    for name in moved:
        check(name in folders, ".pkgmeta: move-folders nennt addon/%s, den Ordner gibt es nicht" % name)


def test_toc_icons():
    """Jede TOC hat ein IconTexture, das auf eine vorhandene Datei zeigt, sonst zeigt die AddOn-Liste ein Fragezeichen."""
    for toc in sorted((ROOT / "addon").glob("*/*.toc")):
        m = re.search(r"^## IconTexture:\s*(\S+)\s*$", toc.read_text(encoding="utf-8"), flags=re.M)
        check(m is not None, "%s: ## IconTexture fehlt" % toc.name)
        if m:
            rel = m.group(1).replace("\\", "/")
            path = ROOT / "addon" / rel.split("Interface/AddOns/", 1)[-1]
            check(rel.startswith("Interface/AddOns/") and path.exists(), "%s: Symboldatei fehlt (%s)" % (toc.name, rel))


def test_hunter_languages():
    """Jeder Text im Jäger-Guide steht in allen sechs Sprachen (Spieltest: englischer Client zeigte deutsche Notizen)."""
    lua = LuaRuntime(unpack_returned_tuples=True)
    lua.execute("MentorForever = { RegisterGuide = function(g) GUIDE = g end }")
    lua.execute((ROOT / "addon" / "MentorForever_Hunter" / "Guide.lua").read_text(encoding="utf-8"))
    missing = []

    def walk(t, path):
        keys = list(t.keys())
        if "de" in keys and all(isinstance(k, str) and len(k) == 2 for k in keys):
            gaps = [c for c in ("de", "en", "fr", "es", "pt", "ru") if not t[c]]
            if gaps:
                missing.append("%s (%s)" % (path, ", ".join(gaps)))
            return
        for k in keys:
            if hasattr(t[k], "keys"):
                walk(t[k], path + "/" + str(k))
    walk(lua.globals().GUIDE, "")
    check(not missing, "Jäger-Guide: Texte ohne alle Sprachen: %s" % "; ".join(missing[:5]))


def main():
    lua = new_runtime()
    core(lua)
    test_json(lua)
    test_format(lua)
    test_hunter(lua)
    test_talent_positions(lua)
    test_tasks(lua)
    test_prompt(lua)
    test_pkgmeta()
    test_toc_icons()
    test_hunter_languages()
    test_deprecated()
    smoke()
    import test_trainer  # Lehrer-Ratgeber (UI/TrainerAdvisor.lua)
    test_trainer.main_part(check)
    import test_guides  # Klassen-Guides und Talents.lua (tools/guides)
    test_guides.main_part(check)
    import test_public  # keine internen Unterlagen im öffentlichen Repo
    test_public.main_part(check)
    print()
    if FAILS:
        print("%d von %d Prüfungen fehlgeschlagen." % (len(FAILS), COUNT))
        sys.exit(1)
    print("Alle %d Prüfungen bestanden." % COUNT)


if __name__ == "__main__":
    main()
