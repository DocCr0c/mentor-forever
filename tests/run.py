#!/usr/bin/env python3
"""Checks Mentor Forever outside the game with Lua 5.1 (lupa).

Usage:  python3 tests/run.py
Requires: pip install lupa
Loads the Lua files like the game does (with addon name and namespace) and checks the data format,
JSON reader, import check, hunter module and task logic. Game functions are mocked.
"""
import json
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
        print("  ERROR:", msg)


def new_runtime():
    lua = LuaRuntime(unpack_returned_tuples=True)
    # Small mock of the game environment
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
    chunk = lua.eval("function(code, name) return loadstring(code, name) end")(
        code, "@" + str(path.relative_to(ROOT)))
    if chunk is None:
        lua_err = lua.eval("function(code, name) local f, e = loadstring(code, name) return e end")(code, str(path))
        raise SystemExit("Syntax error: %s" % lua_err)
    chunk(addon, lua.globals()[ns_name])


def core(lua):
    for f in ["Core/Init.lua", "Core/Util.lua", "Core/Json.lua", "Core/Format.lua"]:
        load(lua, ADDON / f)
    for f in ["Core/Migrate.lua", "Core/LocaleDefaults.lua", "Core/Guides.lua", "Core/Tasks.lua",
              "Core/Switch.lua", "Core/Prompt.lua", "Core/Playstyle.lua"]:
        if (ADDON / f).exists():
            load(lua, ADDON / f)


def test_json(lua):
    print("JSON reader")
    dec = lua.eval("function(s) local v, a, b, c = MOCK_NS.Json.Decode(s) return v, a, b, c end")
    v, lines, _, _ = dec('{"a": [1, 2.5, -3e2], "b": "x\\u00e4\\n", "c": true, "d": null}')
    check(v is not None, "simple JSON is read")
    check(v["a"][3] == -300 and v["b"] == "xä\n" and v["c"] is True and v["d"] is None, "values are right")
    for bad, code in [('{"a": 1,}', "key"), ('{"a" 1}', "colon"), ('[1 2]', "comma"), ('{"a": "x\ny"}', "newline"),
                      ('{"a": 1} x', "trailing"), ('{"a": 1, "a": 2}', "duplicate"), ("", "eof"),
                      ("[" * 40 + "]" * 40, "depth"), ('{"a": undefined}', "value")]:
        v, code_got, line, _ = dec(bad)
        check(v is None and code_got == code, "error %r expected for %r, got %r" % (code, bad[:20], code_got))
    v, code_got, line, _ = dec('{\n"a": 1,\n"b": tru\n}')
    check(v is None and line == 3, "error line 3 expected, got %r" % line)
    enc = lua.eval("function(t) return MOCK_NS.Json.Encode(t) end")
    t = lua.eval('{ b = 1, a = { "x", "y\\n" }, c = { d = false } }')
    check(enc(t) == '{"a":["x","y\\n"],"b":1,"c":{"d":false}}', "JSON writer sorts and escapes")
    rt = lua.eval('function(t) local s = MOCK_NS.Json.Encode(t, "  ") local v = MOCK_NS.Json.Decode(s) '
                  'return MOCK_NS.Json.Encode(v) == MOCK_NS.Json.Encode(t) end')
    check(rt(t), "writing and reading gives the same")


MINIMAL = r'''Hier ist dein Guide:
```
!MENTOR1!
{
  "format": "mentor-guide", "version": 1, "id": "test-guide", "class": "HUNTER",
  "title": { "de": "Test", "en": "Test" },
  "talents": [ { "key": "a", "tree": 1, "row": 1, "col": 2, "max": 2, "name": { "en": "Deadly Aspects" } } ],
  "talentOrder": [ "a", "a" ],
  "trainer": [ { "level": 4, "items": [ { "do": "learn", "spells": [13163] },
                                       { "do": "info", "note": { "de": "Quest" } } ] } ],
  "macros": [ { "key": "M1", "level": 1, "name": { "de": "Schuss" }, "body": "#showtooltip\n/cast !{spell:75}" } ],
  "tips": [ { "level": 5, "text": { "de": "Tipp" } } ]
}
```'''


def test_format(lua):
    print("Import check")
    parse = lua.eval("function(s) local g, r = MOCK_NS.Format.Parse(s) return g, r end")
    errs = lua.eval("function(r) local out = {} for _, e in ipairs(r.errors) do "
                    "out[#out+1] = e.code .. '@' .. tostring(e.line) .. ':' .. table.concat((function() "
                    "local a = {} for i, x in ipairs(e.args) do a[i] = tostring(x) end return a end)(), ',') end "
                    "return table.concat(out, ' | ') end")
    warns = lua.eval("function(r) local out = {} for _, e in ipairs(r.warnings) do out[#out+1] = e.code end "
                     "return table.concat(out, ' ') end")
    g, r = parse(MINIMAL)
    check(g is not None, "minimal guide with code fence and leading text is accepted: " + errs(r))

    def bad(old, new, code):
        text = MINIMAL.replace(old, new)
        check(text != MINIMAL, "replacement applies: %s" % old)
        g, r = parse(text)
        e = errs(r)
        check(g is None and code in e, "error %s expected, got: %s" % (code, e))
        return e

    bad('"class": "HUNTER"', '"class": "JAEGER"', "class@")
    # 1.3.0: game version and edition
    bad('"class": "HUNTER"', '"class": "HUNTER", "edition": 0', "range@")
    g, r = parse(MINIMAL.replace('"class": "HUNTER"', '"class": "HUNTER", "game": "1.60"'))
    check(g is not None and "game" in warns(r), "an unreadable game version is only a warning: " + warns(r))
    g, r = parse(MINIMAL.replace('"class": "HUNTER"', '"class": "HUNTER", "game": "1.60.1.71139", "edition": 2'))
    check(g is not None and "unknownField" not in warns(r) and g["edition"] == 2, "game and edition are accepted")
    # 1.4.0: key items
    ki = '"class": "HUNTER", "keyItems": [ { "item": 2512, "level": 10, "why": { "de": "Pfeile" } } ]'
    g, r = parse(MINIMAL.replace('"class": "HUNTER"', ki))
    check(g is not None and "unknownField" not in warns(r) and g["keyItems"][1]["item"] == 2512,
          "key items are accepted: " + errs(r) + warns(r))
    bad('"class": "HUNTER"', ki.replace('"item": 2512', '"item": 0'), "range@")
    bad('"class": "HUNTER"', ki.replace('"level": 10', '"level": 61'), "range@")
    bad('"class": "HUNTER"', ki.replace(', "why": { "de": "Pfeile" }', ''), "missing@")
    cg = lua.eval("function(g, ex) local r = MOCK_NS.Format.CheckGame(g, { ItemExists = function(id) return ex end }) "
                  "return #r.errors, r.errors[1] and r.errors[1].code end")
    g, r = parse(MINIMAL.replace('"class": "HUNTER"', ki))
    n, code = cg(g, False)
    check(n == 1 and code == "noSuchItem", "a key item that does not exist in the game is an error")
    check(cg(g, True)[0] == 0, "an existing key item passes the game check")
    bad('"talentOrder": [ "a", "a" ]', '"talentOrder": [ "a", "a", "a" ]', "overMax@")
    bad('"talentOrder": [ "a", "a" ]', '"talentOrder": [ "a", "b" ]', "unknownTalent@")
    bad('"spells": [13163]', '"spells": []', "needsSpells@")
    bad('{spell:75}', '{zauber:75}', "token@")
    bad('"do": "learn"', '"do": "lernen"', "do@")
    bad('"title": { "de": "Test", "en": "Test" }', '"title": "Test"', "textNotObject@")
    bad('"row": 1', '"row": 12', "range@")
    e = bad('"version": 1', '"version": 2', "version@")
    check("version@4" in e, "the header line is counted (line 4 expected): " + e)
    g, r = parse(MINIMAL.replace("!MENTOR1!", "MENTOR"))
    check(g is None and "header" in errs(r), "missing header is detected")
    g, r = parse(MINIMAL.replace('"tips"', '"extra": 1, "tips"'))
    check(g is not None and "unknownField" in warns(r), "unknown field is only a warning")
    g, r = parse(MINIMAL.replace('"tips": [',
                                 '"tips": [ { "level": 2, "races": ["TROLL"], "text": { "de": "Nur Trolle" } },'))
    check(g is not None and not warns(r), "tip with race is accepted: " + errs(r) + warns(r))
    g, r = parse(MINIMAL.replace('"tips": [', '"tips": [ { "level": 2, "races": ["ELF"], "text": { "de": "?" } },'))
    check(g is not None and "race" in warns(r).split(), "unknown race is a warning: " + warns(r))
    g, r = parse(MINIMAL.replace('"tips": [', '"tips": [ { "level": 2, "races": "TROLL", "text": { "de": "?" } },'))
    check(g is None and "type@" in errs(r), "race must be a list")
    g, r = parse(MINIMAL.replace('"max": 2', '"max": 2, "spell": 19552'))
    check(g is not None and not warns(r), "talent with spell is accepted: " + errs(r) + warns(r))
    bad('"max": 2', '"max": 2, "spell": "x"', "spellId@")
    pa = '"petAbilities": [ { "level": 10, "items": [ { "do": "learn", "spells": [2649] } ] } ], "tips"'
    g, r = parse(MINIMAL.replace('"tips"', pa))
    check(g is not None and not warns(r), "pet abilities are accepted: " + errs(r) + warns(r))
    g, r = parse(MINIMAL.replace('"tips"', pa.replace('"tips"', '').rstrip(', ') + ', "petAbilities_x": 1, "tips"')
                 .replace('"level": 10', '"level": 10, "x": 1'))
    check(g is not None and "unknownField" in warns(r), "unknown field in petAbilities is a warning")
    dup = ('"petAbilities": [ { "level": 10, "items": [ { "do": "learn", "spells": [2649] } ] }, '
           '{ "level": 10, "items": [ { "do": "optional", "spells": [17253] } ] } ], "tips"')
    g, r = parse(MINIMAL.replace('"tips"', dup))
    check(g is None and "duplicateLevel@" in errs(r), "duplicate level in petAbilities: " + errs(r))
    g, r = parse(MINIMAL.replace('"tips"', pa.replace('"spells": [2649]', '"spells": []')))
    check(g is None and "needsSpells@" in errs(r), "pet entry without spells: " + errs(r))
    view = lua.eval("""function()
      local G = MOCK_NS.Guides
      local g = { id = "v", class = "HUNTER",
        trainer = { { level = 2, items = { { ["do"] = "learn", spells = { 1 } },
                                           { ["do"] = "info", races = { "ORC" }, note = { de = "x" } } } },
                    { level = 4, items = { { ["do"] = "info", races = { "ORC" }, note = { de = "y" } } } } },
        petAbilities = { { level = 10, items = { { ["do"] = "learn", spells = { 2649 } },
                                                 { ["do"] = "optional", races = { "ORC" }, spells = { 17253 } } } } },
        macros = { { key = "A", races = { "TROLL" } }, { key = "B" } }, tips = {},
        notes = { { races = { "TROLL", "ORC" } } } }
      local t, o = G.ForRace(g, "TROLL"), G.ForRace(g, "ORC")
      return #t.trainer, #t.trainer[1].items, #t.macros, #t.notes, #o.trainer, #o.macros, #g.macros,
        G.ForRace(g, nil) == g, t.source == g, #t.petAbilities[1].items, #o.petAbilities[1].items
    end""")
    r = view()
    check(tuple(r) == (1, 1, 2, 1, 2, 1, 2, True, True, 1, 2),
          "view per race filters trainer, pet, macros and notes: %s" % (tuple(r),))


def test_hunter(lua):
    print("Hunter module")
    hunter = ROOT / "addon" / "MentorForever_Hunter" / "Guide.lua"
    if not hunter.exists():
        check(False, "hunter module missing")
        return
    lua.execute("MentorForever = MOCK_NS")
    load(lua, hunter, addon="MentorForever_Hunter", ns_name="MOCK_NS")
    count = lua.eval("function() return MOCK_NS.Guides and #MOCK_NS.Guides.builtin or 0 end")()
    check(count == 1, "hunter guide registered")
    rep = lua.eval("function() local g = MOCK_NS.Guides.builtin[1] local r = MOCK_NS.Format.Validate(g) "
                   "local out = {} for _, e in ipairs(r.errors) do "
                   "out[#out+1] = e.code .. ':' .. table.concat((function() "
                   "local a = {} for i, x in ipairs(e.args) do a[i] = tostring(x) end return a end)(), ',') end "
                   "return #r.errors, table.concat(out, ' | '), #r.warnings end")
    n, text, nw = rep()
    check(n == 0, "hunter guide passes the check: " + text)
    check(nw == 0, "hunter guide without warnings (%d)" % nw)
    rt = lua.eval("function() local g = MOCK_NS.Guides.builtin[1] local s = MOCK_NS.Format.Export(g) "
                  "local g2, r = MOCK_NS.Format.Parse(s) "
                  "return g2 ~= nil and MOCK_NS.Json.Encode(g2) == MOCK_NS.Json.Encode(g), #s end")
    ok, size = rt()
    check(ok, "hunter guide survives export and re-import")
    print("  import text of the hunter guide: %d characters" % size)


TALENT_CSV = ROOT / "tests" / "data" / "talents-hunter-forever-1.60.1.csv"


def talent_rows():
    rows = []
    for line in TALENT_CSV.read_text(encoding="utf-8").splitlines()[1:]:
        node, tree, spell, rank, mx, x, y, name = line.split(";")
        rows.append(dict(node=int(node), tree=int(tree), spell=int(spell), max=int(mx), x=int(x), y=int(y), name=name))
    return rows


def test_talent_positions(lua):
    """Hunter guide against the talent tree from the game (/mentor talente from the playtest, Forever 1.60.1,
    2026-12-01): spell ID, max rank, tree, row and column of every guide talent match the node."""
    print("Talents against the tree from the game")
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
            check(False, "talent %s: spell %s not in the tree from the game" % (key, spell))
            continue
        want = (int(mx), int(tree), int(row), int(col))
        # Trees sit side by side (left column at x = 1020, 5020, 9080), grid 600, first row y = 2130
        t = max(n for n, b in bases.items() if r["x"] >= b)
        got = (r["max"], t, (r["y"] - 2130) // 600 + 1, (r["x"] - bases[t]) // 600 + 1)
        check(want == got, "talent %s (%s): guide %s, game %s" % (key, r["name"], want, got))


def test_tasks(lua):
    print("Tasks per level")
    if not (ADDON / "Core" / "Tasks.lua").exists():
        check(False, "Tasks.lua missing")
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
    check(n > 60, "tasks are built (%d)" % n)
    check("p:10" not in open12.split() and "p:11" not in open12.split(),
          "talent points with rank 2 count as done: " + open12)
    check("p:12" in open12.split(), "point at level 12 is open")
    check("t:4" in open12.split(), "Serpent Sting still missing, level 4 open")
    check("t:1" not in open12.split(), "level 1 is done (spell known)")
    check(not any(k.startswith("t:") and int(k[2:]) > 12 for k in open12.split() if k[2:].isdigit()),
          "nothing above level 12")
    check("a:10" in open12.split(), "pet abilities at level 10 are a task")
    pet = lua.eval("""function()
      local g = MOCK_NS.Guides.builtin[1]
      local tasks = MOCK_NS.Tasks.Build(g)
      local t10
      for _, t in ipairs(tasks) do if t.key == 'a:10' then t10 = t end end
      local known = {}
      local state = { level = 12, spellKnown = function() return false end,
                      petKnown = function(id) return known[id] end }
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
    check(s3 == "teach", "pet task: bought but not taught is step 2 (%s)" % s3)
    check(kind == "pet" and items == 4, "level 10: 4 pet abilities to learn (%s, %s)" % (kind, items))
    check(s1 == "unknown" and s2 == "done",
          "pet task: open without information, done once remembered (%s, %s)" % (s1, s2))
    check(book == 8, "level book shows all 8 pet entries at level 10 (%s)" % book)
    mac = lua.eval("""function()
      local g = MOCK_NS.Guides.builtin[1]
      local t = { kind = 'macro', macro = g.macros[1] }
      local function st(exists, bar)
        return MOCK_NS.Tasks.Status(t, { macroExists = function() return exists end,
                                         macroOnBar = function() return bar end })
      end
      return st(false, false), st(true, false), st(true, true), st(true, nil)
    end""")
    r = mac()
    check(tuple(r) == ("open", "open", "done", "done"), "macro only done once it is on the bar: %s" % (tuple(r),))
    n, open30 = f(30)
    check("m:M06" not in open30.split() and "m:M08" in open30.split(), "M06 drops out as soon as M08 is due")
    # 1.0.1: "Now" only shows what fits the own level, also below level 10 (before: everything up to 9).
    n, open4 = f(4)
    keys4 = open4.split()
    check(not any(k[:2] in ("t:", "a:", "p:") and k[2:].isdigit() and int(k[2:]) > 4 for k in keys4),
          "below level 10 nothing above the own level: " + open4)
    due = lua.eval("function(a, b) return MOCK_NS.Tasks.IsDue(a, b) end")
    check(due(4, 4) and due(2, 4) and not due(6, 4) and not due(9, 8), "Tasks.IsDue only up to the own level")
    # 1.0.1: pet abilities are only due once the pet level is high enough too (playtest: hunter 12, pet 11).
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
      -- Mixed: rank 1 is possible already, rank 2 waits
      local t2 = { kind = 'pet', level = 12, items = { { ['do'] = 'learn', spells = { 4187, 4188 } } } }
      bought = {}
      r[7] = MOCK_NS.Tasks.Status(t2, state(11)) .. ':' .. table.concat(MOCK_NS.Tasks.MissingSpells(t2, state(11)), ',')
      -- Without petNeed (older callers) as before
      r[8] = MOCK_NS.Tasks.Status(t, { level = 12, spellKnown = function() return false end,
                                       petKnown = function() return nil end })
      return r
    end""")
    r = list(petlv().values())
    check(r[0] == "petlevel", "pet 11, rank needs 12: waits (%s)" % r[0])
    check(r[1] == "1:12:0", "PetWaiting names rank and level 12, nothing to buy (%s)" % r[1])
    check(r[2] == "unknown", "pet 12: buying is next (%s)" % r[2])
    check(r[3] == "nopet", "without pet: hint to call it (%s)" % r[3])
    check(r[4] == "petlevel" and r[5] == "teach", "bought: teaching only from pet level 12 (%s, %s)" % (r[4], r[5]))
    check(r[6] == "unknown:4187", "mixed: only rank 1 to buy (%s)" % r[6])
    check(r[7] == "unknown", "without level information unchanged (%s)" % r[7])


def test_prompt(lua):
    print("AI prompt")
    if not (ADDON / "Core" / "Prompt.lua").exists():
        check(False, "Prompt.lua missing")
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
    check(sorted(codes) == ["de", "en", "es", "fr", "pt", "ru"], "own prompt per language: %s" % codes)
    # Every prompt must name the same field names, values and limits as the English one (otherwise a language
    # falls behind after a format change).
    en_text = f("en")[2]
    must = sorted(set(re.findall(r'"[A-Za-z]+":', en_text))
                  | set(re.findall(r'\b[A-Z]{4,}\b', en_text.split("EXAMPLE")[0]))
                  - {"STEPS", "IMPORT", "TEXT", "FIELDS", "SPELL", "ONLY", "YYYY"}
                  | {"16", "18", "51", "255", "1-60", "SKYBORNE", "!MENTOR1!"})
    for code in codes:
        ok, errs, text = f(code)
        check(ok, "example in the prompt (%s) is a valid import text: %s" % (code, errs))
        missing = [w for w in must if w not in text]
        check(not missing, "prompt %s does not name: %s" % (code, " ".join(missing)))
    check(f("it")[2] == en_text, "unknown language gets the English prompt")
    # Rule W2: the game version comes from the client (GetBuildInfo), never from a fixed text.
    lua.execute("GetBuildInfo = function() return '9.8.7', '12345', 'Dec 2 2026', 16001 end")
    for code in codes:
        text = f(code)[2]
        check("{GAME}" not in text and "9.8.7" in text, "prompt %s names the client version" % code)
    lua.execute("GetBuildInfo = nil")
    check("{GAME}" not in f("en")[2], "prompt without client version has no placeholder left")
    print("  prompt: %d characters (de)" % len(f("de")[2]))


def test_migrate(lua):
    print("Migrations")
    run = lua.eval("""function(db, char) MOCK_NS.Migrate.Run(db, char) return db, char end""")
    t = lua.table_from
    # Old saved data without a schema number: every step runs once.
    db, char = run(t({"openOnLevel": True}), t({"guide": "hunter-bm-doccr0c"}))
    check(db["openOnLevel"] is None, "migration removes openOnLevel")
    check(char["guide"] == "hunter-bm-standard", "migration moves the old hunter guide ID: %s" % char["guide"])
    n_acc = lua.eval("function() return #MOCK_NS.Migrate.ACCOUNT end")()
    n_char = lua.eval("function() return #MOCK_NS.Migrate.CHAR end")()
    check(db["schema"] == n_acc and char["schema"] == n_char, "schema numbers set after the migration")
    # An imported guide that really has the old ID stays selected.
    guides = t({"hunter-bm-doccr0c": t({"id": "hunter-bm-doccr0c"})})
    db, char = run(t({"guides": guides}), t({"guide": "hunter-bm-doccr0c"}))
    check(char["guide"] == "hunter-bm-doccr0c", "migration keeps an imported guide with the old ID")
    # Steps run only once: data already on the current schema stays untouched.
    db, char = run(t({"schema": n_acc, "openOnLevel": True}), t({"schema": n_char, "guide": "hunter-bm-doccr0c"}))
    check(db["openOnLevel"] is True and char["guide"] == "hunter-bm-doccr0c", "migration steps run only once")
    # 1.1.0: taming settings move into the hunter module's storage area; values already there win.
    db, _ = run(t({"schema": 1, "mapTaming": False, "tameView": "special",
                   "modules": t({"hunter": t({"tameView": "learn"})})}), t({}))
    hunter = db["modules"]["hunter"]
    check(hunter["mapTaming"] is False and hunter["tameView"] == "learn" and db["mapTaming"] is None
          and db["tameView"] is None, "migration moves the taming settings into the hunter module's area")


def test_editions(lua):
    """1.3.0: version stamp (date, game version), staleness and editions of guides (Core/Guides.lua)."""
    print("Guide stamp and editions")
    G = lua.eval("MOCK_NS.Guides")
    t = lua.table_from
    # Dates and game versions
    check(G.DaysBetween("2026-12-01", "2027-03-31") == 120, "120 days from 2026-12-01 to 2027-03-31")
    check(G.DaysBetween("2028-02-28", "2028-03-01") == 2, "leap year counted")
    check(G.DaysBetween("2026-12-01", "x") is None, "unreadable date gives nil")
    check(G.ComparePatch("1.60.2.70000", "1.60.1.71139") == 1, "newer patch wins, the build does not count")
    check(G.ComparePatch("1.60.1.79999", "1.60.1.71139") == 0, "same patch with another build counts as equal")
    check(G.ComparePatch("1.60", "1.60.1.71139") is None, "unreadable version gives nil")
    st = G.Stamp(t({"updated": "2026-12-01", "game": "1.60.1.71139", "edition": 2}))
    check(st["date"] == "2026-12-01" and st["game"] == "1.60.1" and st["build"] == 71139 and st["edition"] == 2,
          "stamp reads date, patch, build and edition")
    check(G.Stamp(t({}))["edition"] == 1, "a guide without edition is edition 1")
    # Staleness: newer client patch, age over 120 days, nothing known
    g = t({"updated": "2026-12-01", "game": "1.60.1.71139"})
    check(G.Staleness(g, "1.60.1.71200", "2027-03-31") is None, "same patch, 120 days: not stale")
    check(G.Staleness(g, "1.61.0.72000", "2026-12-02")["reason"] == "client", "newer client patch: stale")
    age = G.Staleness(g, "1.60.1.71139", "2027-04-01")
    check(age["reason"] == "age" and age["days"] == 121, "121 days old: stale by age")
    check(G.STALE_DAYS == 120, "deadline is 120 days")
    check(G.Staleness(t({}), "1.60.1.71139", "2026-12-02")["reason"] == "unknown", "no date and no game: unknown")
    # Editions of imported guides: a new edition keeps the old one, an older one goes to the archive
    run = lua.eval("""function()
      local G = MOCK_NS.Guides
      local out = {}
      MentorForeverDB = { guides = {} }
      MentorForeverCharDB = {}
      local function guide(e, date) return { id = 'x-test-me', class = 'HUNTER', title = { en = 'X' },
        edition = e, updated = date } end
      local e1, e2, e3 = guide(1, '2026-12-01'), guide(2, '2026-12-05'), guide(3, '2026-12-09')
      G.Store(e1)
      G.SetActive('x-test-me')
      out.pinned = MentorForeverCharDB.edition
      local _, replaced, archived = G.Store(e2)
      out.keep = (archived == 1 and not replaced and MentorForeverDB.guides['x-test-me'] == e2
        and MentorForeverDB.guideArchive['x-test-me'][1] == e1)
      out.stays = G.Active('HUNTER') == e1
      out.newer = G.NewerEdition(e1) == e2
      out.get = G.Get('x-test-me') == e2 and G.Get('x-test-me', 1) == e1 and G.Get('x-test-me', 9) == nil
      G.Store(e3)
      local older = guide(2, '2026-12-05')
      local _, _, arch = G.Store(older)
      out.older = arch == 2 and MentorForeverDB.guides['x-test-me'] == e3
      local eds = G.Editions('x-test-me')
      out.list = #eds == 3 and eds[1].edition == 3 and eds[1].current and eds[3].edition == 1
      G.SetActive('x-test-me', 3)
      out.switch = G.Active('HUNTER') == e3
      -- Deleting the current edition promotes the newest older one; the pin follows.
      G.Remove('x-test-me')
      out.promote = MentorForeverDB.guides['x-test-me'] == older and MentorForeverCharDB.edition == nil
      G.Remove('x-test-me', 1)
      out.removeOld = MentorForeverDB.guideArchive['x-test-me'] == nil
      -- A pinned edition that is gone: the current one is shown and the pin is reported.
      MentorForeverCharDB.edition = 7
      out.missing = G.Active('HUNTER') == older and G.pinMissing == 7
      MentorForeverDB, MentorForeverCharDB = nil, nil
      return out
    end""")
    o = run()
    check(o["pinned"] == 1, "choosing a guide pins its edition")
    check(o["keep"], "a new imported edition keeps the old one in the archive")
    check(o["stays"], "the pinned edition stays active after a new edition")
    check(o["newer"], "the newer edition is reported")
    check(o["get"], "Get with and without edition")
    check(o["older"], "an older edition imported later goes to the archive, the current one stays")
    check(o["list"], "Editions lists every edition, newest first")
    check(o["switch"], "switching to another edition")
    check(o["promote"], "deleting the current edition promotes the newest older one and unpins")
    check(o["removeOld"], "deleting an older edition")
    check(o["missing"], "a missing pinned edition falls back to the current one and is reported")


def test_archive(lua):
    """1.3.0: older editions of built-in guides stay in MentorForever_Archive (tools/guides/archive_guide.py)."""
    print("Archived guide editions")
    sys.path.insert(0, str(ROOT / "tools" / "guides"))
    import archive_guide
    folder = ROOT / "addon" / archive_guide.ARCHIVE
    files = {p.name for p in folder.glob("*.lua")} if folder.is_dir() else set()
    toc = folder / (archive_guide.ARCHIVE + ".toc")
    listed = set(re.findall(r"^(\S+\.lua)\s*$", toc.read_text(encoding="utf-8"), flags=re.M)) if toc.exists() else set()
    check(files == listed, "archive TOC lists exactly the archived files %s" % sorted(files))
    for guide in sorted((ROOT / "addon").glob("MentorForever_*/Guide.lua")):
        gid, edition = archive_guide.read_stamp(guide.read_text(encoding="utf-8"))
        gaps = ["%s-e%d.lua" % (gid, e) for e in range(1, edition) if "%s-e%d.lua" % (gid, e) not in files]
        check(not gaps, "%s edition %d: older editions archived (missing %s)" % (gid, edition, gaps))
    G = lua.eval("MOCK_NS.Guides")
    for name in sorted(files):
        gid, edition = re.match(r"(.+)-e(\d+)\.lua$", name).groups()
        lua.execute((folder / name).read_text(encoding="utf-8"))
        g = G.Get(gid, int(edition))
        check(g is not None and G.Edition(g) == int(edition), "%s registers edition %s of %s" % (name, edition, gid))
    # The tool turns a class guide into an archive file that registers as an older edition.
    text = (ROOT / "addon" / "MentorForever_Hunter" / "Guide.lua").read_text(encoding="utf-8")
    current = archive_guide.read_stamp(text)[1]
    test_ed = current + 5
    text = re.sub(r"^  edition = \d+,\n", "", text, flags=re.M)
    text = re.sub(r'^(  id = "[^"]+",\n)', r"\g<1>  edition = %d,\n" % test_ed, text, count=1, flags=re.M)
    gid, edition, content = archive_guide.archive_text(text, "Hunter")
    check(gid == "hunter-bm-standard" and edition == test_ed, "archive tool reads id and edition")
    check("RegisterArchivedGuide(" in content and "MentorForever.RegisterGuide(" not in content,
          "archive file registers as archived, not as current guide")
    lua.execute(content)
    g = G.Get(gid, test_ed)
    check(g is not None and G.Edition(g) == test_ed, "archived edition is found by Guides.Get(id, edition)")
    check(G.Edition(G.Get(gid)) == current, "the current edition stays the current guide")
    lua.execute("MOCK_NS.Guides.archived['hunter-bm-standard'][%d] = nil" % test_ed)


def test_switch(lua):
    """1.4.0: switch preview, trainer gold, talent difference, key items (Core/Switch.lua, Core/Tasks.lua)."""
    print("Switch preview and key items")
    S = lua.eval("MOCK_NS.Switch")
    t = lua.table_from
    lua.execute("""
      SW_G = { id = 'sw', class = 'HUNTER',
        talents = { { key = 'a', max = 5 }, { key = 'b', max = 3 }, { key = 'c', max = 1 } },
        talentOrder = { 'a', 'a', 'b', 'c' },
        trainer = {
          { level = 4, items = { { ['do'] = 'learn', spells = { 1, 2 } }, { ['do'] = 'skip', spells = { 3 } } } },
          { level = 8, items = { { ['do'] = 'learn', spells = { 4 } } } },
          { level = 14, items = { { ['do'] = 'info', note = { de = 'x' } }, { ['do'] = 'learn', spells = { 5, 6 } } } },
        },
        keyItems = { { item = 100, level = 10, why = { de = 'a' } }, { item = 200, level = 40, why = { de = 'b' },
          races = { 'TROLL' } } } }
      SW_KNOWN = { [1] = true, [2] = false, [3] = false, [4] = false, [5] = false }
      SW_PRICE = { [2] = 150, [5] = 1000 }
    """)
    known = lua.eval("function(id) return SW_KNOWN[id] end")
    price = lua.eval("function(id) return SW_PRICE[id] end")
    g = lua.eval("SW_G")
    miss = S.MissingSpells(g, 10, known)
    check(list(miss.values()) == [2, 4], "missing spells up to level 10: learn only, skip ignored")
    check(list(S.MissingSpells(g, 3, known).values()) == [], "nothing due below the first trainer level")
    total, unknown = S.Cost(miss, price)
    check(total == 150 and unknown == 1, "cost of known prices, unknown counted")
    v = S.NextVisit(g, 10, known, price)
    check(v["due"] and v["level"] == 10 and v["total"] == 150 and v["unknown"] == 1, "due visit: what is open now")
    lua.execute("SW_KNOWN[2] = true; SW_KNOWN[4] = true")
    v = S.NextVisit(g, 10, known, price)
    check(not v["due"] and v["level"] == 14 and list(v["ids"].values()) == [5, 6] and v["total"] == 1000
          and v["unknown"] == 1, "nothing open: next trainer level with its spells (6 unknown counts as missing)")
    check(S.NextVisit(g, 20, lua.eval("function() return true end"), price) is None, "no next visit")
    # Talents: level 11 = points a, a; level 13 = a, a, b, c
    tg = S.TalentTargets(g, 11)[0]
    check(tg["a"] == 2 and tg["b"] is None, "talent targets up to level 11")
    node_of = lua.eval("function(t) return ({ a = 11, b = 12 })[t.key] end")
    nodes = lua.eval("{ { nodeID = 11, name = 'A', rank = 1 }, { nodeID = 12, name = 'B', rank = 2 },"
                     " { nodeID = 99, name = 'X', rank = 1 } }")
    d = S.TalentDiff(g, 13, nodes, node_of)
    check(d["move"] == 2 and d["missing"] == 1 and d["unknown"] == 1,
          "difference: B one over, X not in the guide, A one short, C not found (got %s/%s/%s)"
          % (d["move"], d["missing"], d["unknown"]))
    check(d["off"][1]["name"] == "B" and d["off"][1]["target"] == 1 and d["off"][2]["name"] == "X",
          "off list sorted by name with the guide's target")
    check(d["want"][1]["talent"]["key"] == "a" and d["want"][1]["rank"] == 1 and d["want"][1]["target"] == 2,
          "what the guide wants, in path order")
    same = S.TalentDiff(g, 11, lua.eval("{ { nodeID = 11, name = 'A', rank = 2 } }"), node_of)
    check(same["move"] == 0 and same["missing"] == 0, "talents that match the guide")
    # Key items
    have = lua.eval("function(id) return ({ [100] = false, [200] = false })[id] end")
    check(len(S.MissingItems(g, 10, have)) == 1 and len(S.MissingItems(g, 9, have)) == 0, "key items by level")
    check(len(S.MissingItems(g, 40, lua.eval("function() return nil end"))) == 0, "no answer: nothing missing")
    p = S.Preview(g, 13, t({"nodes": nodes, "nodeOf": node_of, "known": known, "priceOf": price, "hasItem": have,
                            "respecCost": 500}))
    check(p["talents"]["move"] == 2 and len(p["spells"]) == 0 and len(p["items"]) == 1 and p["respecCost"] == 500,
          "preview combines talents, spells, items and the respec cost")
    # Prices are remembered per spell ID
    lua.execute("MentorForeverDB = MentorForeverDB or {}; MentorForeverDB.trainerPrices = nil")
    S.RememberPrice(5, 1200)
    S.RememberPrice(6, 0)
    check(S.Price(5) == 1200 and S.Price(6) is None, "price remembered, zero ignored")
    # Tasks: key items as tasks of their own
    T = lua.eval("MOCK_NS.Tasks")
    tasks = T.Build(g)
    items = [x for x in tasks.values() if x["kind"] == "item"]
    check(len(items) == 2 and items[0]["key"] == "i:100" and items[0]["level"] == 10, "key items become tasks")
    def st(v):
        return T.Status(items[0], t({"hasItem": lua.eval("function() return %s end" % v)}))
    check(st("true") == "done" and st("false") == "open" and st("nil") == "unknown", "key item status")
    check(len(T.Level(g, 40)["items"]) == 1, "the level book lists the key item")
    G = lua.eval("MOCK_NS.Guides")
    human = G.ForRace(g, "HUMAN")
    check(len(human["keyItems"]) == 1, "a key item for trolls is hidden from humans")


def test_playstyle(lua):
    """1.7.0: playstyle part of a guide (Core/Format.lua checks, Core/Playstyle.lua logic)."""
    print("Playstyle, stats and gear")
    lua.execute("""
      PS_G = { format = 'mentor-guide', version = 1, id = 'ps-test', class = 'WARRIOR', title = { de = 'T' },
        playstyle = {
          about = { de = 'So geht es' },
          phases = { { level = 1, title = { de = '1-9' }, text = { de = 'a' }, spells = { 78 } },
                     { level = 10, title = { de = '10-59' }, text = { de = 'b' } },
                     { level = 60, title = { de = 'Furor' }, text = { de = 'c' } },
                     { level = 60, title = { de = 'Schutz' }, text = { de = 'd' } } },
          stats = { { level = 1, order = { 'STR', 'STA' } },
                    { level = 60, order = { 'HIT', 'STR', 'CRIT' }, note = { de = 'Treffer bis 8 %' },
                      title = { de = 'Furor' } } },
          gear = { { level = 20, title = { de = 'Stufe 20' }, items = {
                     { slot = 'TWOHAND', item = 1001, derived = true } } },
                   { level = 60, title = { de = 'Vor dem Schlachtzug' }, items = {
                     { slot = 'HEAD', item = 2001, alt = { 2002 }, place = { de = 'Blackrocktiefen' }, how = 'drop' },
                     { slot = 'FINGER', item = 2101 }, { slot = 'FINGER', item = 2102 },
                     { slot = 'MAINHAND', item = 2201 } } } },
          sources = { 'Icy Veins', 'Warcraft Tavern' } } }
    """)
    rep = lua.eval("function(g) local r = MOCK_NS.Format.Validate(g); local e, w = {}, {} "
                   "for _, x in ipairs(r.errors) do e[#e+1] = x.code .. ':' .. tostring(x.args[1]) end "
                   "for _, x in ipairs(r.warnings) do w[#w+1] = x.code .. ':' .. tostring(x.args[1]) end "
                   "return table.concat(e, ' '), table.concat(w, ' ') end")
    g = lua.eval("PS_G")
    errs, warns = rep(g)
    check(errs == "" and warns == "", "valid playstyle: no errors (%s) or warnings (%s)" % (errs, warns))
    lua.execute("PS_G.playstyle.stats[1].order[3] = 'LUCK'; PS_G.playstyle.gear[2].items[1].slot = 'HAT'; "
                "PS_G.playstyle.sources[3] = 'https://example.com'; PS_G.playstyle.extra = 1; "
                "PS_G.playstyle.gear[2].items[2].derived = 'yes'")
    errs, warns = rep(g)
    check("badValue:playstyle.gear[2].items[1].slot" in errs and "badValue:playstyle.sources" in errs
          and "type:playstyle.gear[2].items[2].derived" in errs,
          "wrong slot, link as source and non-boolean derived are errors: %s" % errs)
    check("badValue:playstyle.stats[1].order" in warns and "unknownField:playstyle" in warns,
          "unknown stat key and field are warnings: %s" % warns)
    lua.execute("PS_G.playstyle.stats[1].order[3] = nil; PS_G.playstyle.gear[2].items[1].slot = 'HEAD'; "
                "PS_G.playstyle.sources[3] = nil; PS_G.playstyle.extra = nil; "
                "PS_G.playstyle.gear[2].items[2].derived = nil")
    lua.execute("PS_G2 = { playstyle = { about = { de = 'x' } } }")
    check(rep(lua.eval("PS_G2"))[0].count("about") == 0, "about alone is enough")
    lua.execute("PS_G3 = { format = 'mentor-guide', version = 1, id = 'x-y', class = 'WARRIOR', title = { de = 'T' }, "
                "playstyle = { phases = {} } }")
    check("missing:playstyle.about" in rep(lua.eval("PS_G3"))[0], "playstyle without about is rejected")
    # Game check: gear items must exist
    exists = lua.eval("function(g) local r = MOCK_NS.Format.CheckGame(g, { ItemExists = function(id) "
                      "return id ~= 2002 end }); local e = {} for _, x in ipairs(r.errors) do "
                      "e[#e+1] = x.code .. ':' .. tostring(x.args[2]) end return table.concat(e, ' ') end")
    check(exists(g) == "noSuchItem:2002", "an alternative that does not exist is reported: %s" % exists(g))

    pm = lua.eval("MOCK_NS.Playstyle")
    ps = lua.eval("PS_G.playstyle")
    def cur(lst, lv):
        return list(pm.Current(lst, lv).values())
    check(cur(ps.phases, 5) == [1] and cur(ps.phases, 59) == [2] and cur(ps.phases, 60) == [3, 4],
          "current rotation per level, two roles at 60")
    check(cur(ps.gear, 19) == [] and cur(ps.gear, 20) == [1] and cur(ps.gear, 60) == [2], "current gear group")
    lua.execute("PS_OWN = {}")
    owned = lua.eval("function(id) return PS_OWN[id] end")
    item = lua.eval("PS_G.playstyle.gear[2].items[1]")
    def state():
        return tuple(pm.ItemState(item, owned))
    check(state() == ("unknown", 2001), "no answer from the game: unknown")
    lua.execute("PS_OWN = { [2001] = false, [2002] = false }")
    check(state() == ("missing", 2001), "missing")
    lua.execute("PS_OWN[2002] = 'bank'")
    check(state() == ("bags", 2002), "alternative in the bank: put it on")
    lua.execute("PS_OWN[2002] = 'equipped'")
    check(state() == ("alt", 2002), "alternative worn")
    lua.execute("PS_OWN[2001] = 'equipped'")
    check(state() == ("equipped", 2001), "recommended item worn")
    lua.execute("PS_OWN = { [2001] = 'equipped', [2101] = 'equipped', [2102] = 'bags', [2201] = false }")
    have, total = pm.GroupSummary(lua.eval("PS_G.playstyle.gear[2]"), owned)
    check((have, total) == (2, 4), "group summary: 2 of 4 worn (got %s/%s)" % (have, total))
    def mark(slot, eq):
        return pm.SlotMark(ps, 60, slot, eq, owned)[0]
    check(mark(1, 2001) == "bis" and mark(1, 9999) == "missing", "head slot: recommended worn or not")
    check(mark(11, 2101) == "bis" and mark(12, 7777) == "bags", "rings: either ring counts, the other in the bags")
    check(mark(16, None) == "missing" and mark(17, None) is None, "main hand missing, off hand without advice")
    check(mark(1, 2001) and pm.SlotMark(ps, 30, 1, 2001, owned)[0] is None, "below the group's level: no mark")
    check(pm.SlotMark(ps, 30, 16, None, owned)[0] == "missing", "level 30: the two-hander of the level 20 group")
    found = pm.FindItem(ps, 2002)
    check(len(found) == 1 and found[1]["alt"] is True and found[1]["item"]["slot"] == "HEAD",
          "an item is found in the gear list as an alternative")
    check(len(pm.FindItem(ps, 5)) == 0, "items outside the list are not found")


def test_shipped():
    """Guides.SHIPPED (classes whose module comes with the download) matches the class module folders."""
    print("Shipped class modules")
    text = (ADDON / "Core" / "Guides.lua").read_text(encoding="utf-8")
    m = re.search(r"Guides\.SHIPPED = \{([^}]*)\}", text)
    shipped = set(re.findall(r"([A-Z]+) = true", m.group(1))) if m else set()
    folders = {p.name.split("_", 1)[1].upper() for p in (ROOT / "addon").glob("MentorForever_*")
               if p.name not in ("MentorForever_Data", "MentorForever_Archive") and (p / (p.name + ".toc")).exists()}
    check(shipped == folders, "Guides.SHIPPED %s matches the module folders %s" % (sorted(shipped), sorted(folders)))


def test_standalone(name, args):
    """Runs a test file that has its own entry point and reports its result as one check."""
    import subprocess
    res = subprocess.run([sys.executable, str(ROOT / "tests" / name), *args], capture_output=True, text=True)
    out = (res.stdout + res.stderr).strip().splitlines()
    check(res.returncode == 0, "%s passes%s" % (name, "" if res.returncode == 0 else ": " + " | ".join(out[-5:])))


def smoke():
    """Loads the whole addon like the game (with the mock) and clicks through it."""
    print("Smoke test in the mock game")
    lua = LuaRuntime(unpack_returned_tuples=True)
    lua.execute((ROOT / "tests" / "wow_mock.lua").read_text(encoding="utf-8"))
    lua.execute("NS = {}")
    # From here on the test records every new global name the addon creates (see check_globals).
    lua.execute("""GLOBAL_WRITES = {}
      setmetatable(_G, { __newindex = function(t, k, v) rawset(GLOBAL_WRITES, k, true); rawset(t, k, v) end })""")
    toc = (ADDON / "MentorForever.toc").read_text(encoding="utf-8")
    files = [line.strip().replace("\\", "/") for line in toc.splitlines() if line.strip() and not line.startswith("#")]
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
        if not p.exists() or p.suffix == ".xml":  # the mock cannot load XML templates
            continue
        err = loader(p.read_text(encoding="utf-8"), f, "MentorForever", ns)
        check(err is None, "Loading %s: %s" % (f, err))
        loaded += 1
    def load_module(name):
        """Loads every Lua file of a module in TOC order, with one private namespace per module, like the game."""
        folder = ROOT / "addon" / name
        if not (folder / (name + ".toc")).exists():
            return False  # like the game: the addon is not installed (LoadAddOn reports MISSING)
        toc = (folder / (name + ".toc")).read_text(encoding="utf-8")
        module_ns = lua.eval("{}")
        for f in [line.strip() for line in toc.splitlines() if line.strip() and not line.startswith("#")]:
            if f.endswith(".xml"):
                continue
            err = loader((folder / f).read_text(encoding="utf-8"), f, name, module_ns)
            check(err is None, "Loading %s/%s: %s" % (name, f, err))
        return True
    lua.globals().MOCK.loadModule = load_module
    # Module versions for C_AddOns.GetAddOnMetadata, read from the TOCs like the game does.
    meta = lua.eval("{}")
    for toc in (ROOT / "addon").glob("*/*.toc"):
        m = re.search(r"^## Version:\s*(\S+)", toc.read_text(encoding="utf-8"), flags=re.M)
        if m:
            meta[toc.stem + "|Version"] = m.group(1)
    lua.globals().MOCK.metadata = meta
    lua.globals().MOCK.talentCsv = TALENT_CSV.read_text(encoding="utf-8")
    steps = lua.eval(r"""function(importText)
      local errors = {}
      local function step(name, f)
        local ok, e = pcall(f)
        if not ok then errors[#errors+1] = name .. ': ' .. tostring(e) end
      end
      step('ADDON_LOADED', function() MOCK.fire('ADDON_LOADED', 'MentorForever') end)
      step('PLAYER_LOGIN', function() MOCK.fire('PLAYER_LOGIN'); MOCK.runTimers() end)
      step('Guide active', function()
        assert(NS.activeGuide and NS.activeGuide.id == 'hunter-bm-standard', 'no hunter guide active')
      end)
      step('Macro icons', function()
        for _, m in ipairs(NS.activeGuide.macros) do
          assert(type(NS.Game.MacroIcon(m)) == 'number', 'macro ' .. m.key .. ': icon is not a file ID')
        end
        assert(type(NS.Game.MacroIcon({ icon = 'Ability_Hunter_BeastCall' })) == 'number', 'icon name gives no path')
      end)
      step('Macro on the bar', function()
        local m = NS.activeGuide.macros[1]
        NS.Game.InvalidateActionBars()
        assert(NS.Game.MacroOnBar(m) == false, 'macro not created does not count as placed')
        local idx = NS.Game.EnsureMacro(m, NS.activeGuide)
        NS.Game.InvalidateActionBars()
        assert(idx and NS.Game.MacroOnBar(m) == false, 'created but not on the bar')
        MOCK.actions[61] = idx
        NS.Game.InvalidateActionBars()
        assert(NS.Game.MacroOnBar(m) == true, 'not detected on the bar')
        MOCK.actions[61] = nil
        table.remove(MOCK.macros, idx)
        NS.Game.InvalidateActionBars()
      end)
      step('Talent tree from the game with orphaned nodes', function()
        -- Real data (tests/data): 104982 and 110859 share spell ID 19168, 104982 with posX 102800.
        -- Order reversed so the orphaned node comes last.
        local rows = {}
        for line in (MOCK.talentCsv):gmatch("[^\n]+") do
          local node, tree, spell, rank, mx, x, y, name = line:match("^(%d+);(%d+);(%d+);(%d+);(%d+);(%d+);(%d+);(.+)$")
          if node then
            table.insert(rows, 1, { ID = tonumber(node), spell = tonumber(spell), rank = tonumber(rank),
                                    max = tonumber(mx), x = tonumber(x), y = tonumber(y), name = name })
          end
        end
        local byID = {}
        for _, r in ipairs(rows) do byID[r.ID] = r end
        local saved = C_Traits
        C_Traits = {
          GetConfigInfo = function() return { treeIDs = { 1091 } } end,
          GetTreeNodes = function() local ids = {} for _, r in ipairs(rows) do ids[#ids + 1] = r.ID end return ids end,
          GetNodeInfo = function(_, id)
            local r = byID[id]
            return { ID = id, entryIDs = { id }, activeRank = r.rank, maxRanks = r.max, posX = r.x, posY = r.y }
          end,
          GetEntryInfo = function(_, e) return { definitionID = e } end,
          GetDefinitionInfo = function(d) return { spellID = byID[d].spell, overrideName = byID[d].name } end,
        }
        NS.Game.InvalidateTalents()
        local ok, err = pcall(function()
          local n = NS.Game.TalentNode({ key = 'lr', tree = 3, row = 6, col = 3, spell = 19168 })
          assert(n and n.nodeID == 110859, 'wrong node for 19168: ' .. tostring(n and n.nodeID))
          local n2 = NS.Game.TalentNode({ key = 'lr2', tree = 3, row = 6, col = 3,
                                          name = { de = 'Blitzartige Reflexe' } })
          assert(n2 and n2.nodeID == 110859, 'wrong node by name: ' .. tostring(n2 and n2.nodeID))
          local list = NS.Game.MarkOddTalentNodes(NS.Game.ReadTalents())
          local o = {}
          for _, t in ipairs(list) do if t.odd then o[#o + 1] = t.nodeID end end
          table.sort(o)
          assert(table.concat(o, ',') == '104982,105003', 'orphaned nodes: ' .. table.concat(o, ','))
          for _, t in ipairs(NS.activeGuide.talents) do
            local hit = NS.Game.TalentNode(t)
            assert(hit and not hit.odd, 'guide talent without a valid node: ' .. t.key)
          end
        end)
        C_Traits = saved
        if MentorForeverDB then MentorForeverDB.talentMap = {} end
        NS.Game.InvalidateTalents()
        assert(ok, err)
      end)
      step('Talent window following the guide', function()
        -- Playtest request 2026-12-01: see in the talent window what the guide wants next.
        -- Tree from tests/data (Forever 1.60.1), Deadly Aspects (19552) at rank 2, level 12: rank 3 is due.
        local rows, byID, bySpell, rank = {}, {}, {}, {}
        for line in (MOCK.talentCsv):gmatch("[^\n]+") do
          local node, tree, spell, _, mx, x, y, name = line:match("^(%d+);(%d+);(%d+);(%d+);(%d+);(%d+);(%d+);(.+)$")
          if node then
            local r = { ID = tonumber(node), spell = tonumber(spell), max = tonumber(mx), x = tonumber(x),
                        y = tonumber(y), name = name }
            rows[#rows + 1] = r; byID[r.ID] = r; bySpell[r.spell] = bySpell[r.spell] or r; rank[r.ID] = 0
          end
        end
        local da = bySpell[19552].ID
        rank[da] = 2
        local saved = C_Traits
        C_Traits = {
          GetConfigInfo = function() return { treeIDs = { 1091 } } end,
          GetTreeNodes = function() local ids = {} for _, r in ipairs(rows) do ids[#ids + 1] = r.ID end return ids end,
          GetNodeInfo = function(_, id)
            local r = byID[id]
            return { ID = id, entryIDs = { id }, activeRank = rank[id], currentRank = rank[id], maxRanks = r.max,
                     posX = r.x, posY = r.y }
          end,
          GetEntryInfo = function(_, e) return { definitionID = e } end,
          GetDefinitionInfo = function(d) return { spellID = byID[d].spell, overrideName = byID[d].name } end,
        }
        -- Rebuild of PlayerSpellsFrame.TalentsFrame with one button per node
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
        frame.GetTalentButtonByNodeID = function(_, id)
          for _, b in ipairs(buttons) do if b.GetNodeID() == id then return b end end
        end
        local callbacks = {}
        rawset(_G, 'EventRegistry', { RegisterCallback = function(_, ev, fn, owner)
          callbacks[ev] = function(...) fn(owner, ...) end
        end })
        rawset(_G, 'PlayerSpellsFrame', { TalentsFrame = frame })
        local level = MOCK.level
        MOCK.level = 12
        local TA = NS.TalentAdvisor
        local ok, err = pcall(function()
          TA.Hook()
          frame:Hide(); frame:Show(); MOCK.runTimers()
          local daButton = frame:GetTalentButtonByNodeID(da)
          local e = TA.ForNode(da)
          assert(e and e.status == 'learn' and e.rank == 2 and e.final == 5,
            'Deadly Aspects not the next point: ' .. tostring(e and e.status))
          local mark = TA.Mark(daButton)
          assert(mark and mark.frame:IsShown() and mark.label:IsShown()
            and mark.label:GetText():find(NS.L.TALENT_WORD_NEXT, 1, true), 'no mark on the next talent')
          -- 1.10.2: the word sits on a frame above the button, so the tree's arrows do not run through it
          assert(mark.label._on ~= daButton and mark.label._on._parent == daButton, 'talent word not above the arrows')
          -- A talent without a role in the guide stays unmarked
          local other = frame:GetTalentButtonByNodeID(bySpell[19168].ID)
          assert(not (TA.Mark(other) and TA.Mark(other).frame:IsShown()), 'talent outside the guide marked')
          -- Tooltip via Blizzard's event
          local tip = { lines = {}, AddLine = function(self, t) table.insert(self.lines, t) end, Show = function() end }
          callbacks['TalentDisplay.TooltipCreated'](daButton, tip)
          local text = table.concat(tip.lines, '\n')
          assert(text:find(NS.L.TALENT_TIP_NEXT:format(3, 5), 1, true),
            'tooltip without the next-point sentence: ' .. text)
          -- Point spent (not applied yet): next rank only at level 13, only the level word remains
          rank[da] = 3
          daButton:UpdateVisualState(); MOCK.runTimers()
          e = TA.ForNode(da)
          assert(e.status == 'locked' and e.level == 13, 'not at level 13 after the point: ' .. tostring(e.status))
          assert(not mark.frame:IsShown() and mark.label:GetText():find('13', 1, true), 'level word missing')
          -- Switched off: no marks
          MentorForeverDB.talentAdvisor = false; TA.Refresh()
          assert(not mark.label:IsShown(), 'mark despite switching off')
          MentorForeverDB.talentAdvisor = nil
          -- Plan without a window: finished and later talents
          local g = { talents = { { key = 'a' }, { key = 'b' } }, talentOrder = { 'a', 'a', 'b' } }
          local plan = TA.Plan(g, 11, function(t) return t.key == 'a' and 2 or 0 end)
          assert(plan.a.status == 'learned' and plan.b.status == 'locked' and plan.b.level == 12, 'plan wrong')
          plan = TA.Plan(g, 12, function(t) return 0 end)
          assert(plan.a.status == 'learn' and plan.b.status == 'catchup', 'catch-up wrong')
        end)
        C_Traits = saved
        MOCK.level = level
        rawset(_G, 'PlayerSpellsFrame', nil); rawset(_G, 'EventRegistry', nil)
        if MentorForeverDB then MentorForeverDB.talentMap = {}; MentorForeverDB.talentAdvisor = nil end
        NS.Game.InvalidateTalents()
        assert(ok, err)
      end)
      step('Race', function()
        assert(NS.Game.Race() == 'DWARF', 'race not detected')
        MOCK.race = 'Scourge'; local r = NS.Game.Race(); MOCK.race = nil
        assert(r == 'UNDEAD', 'Undead not as UNDEAD')
        MOCK.race = 'Skyborne'; r = NS.Game.Race(); MOCK.race = nil
        assert(r == 'SKYBORNE' and NS.Format.RACES[r], 'Skyborne not detected')
      end)
      step('Window', function()
        SlashCmdList.MENTORFOREVER(''); MOCK.runTimers(); assert(NS.Window.IsShown(), 'window not open')
      end)
      for _, tab in ipairs({ 'now', 'levels', 'playstyle', 'macros', 'tips', 'tame', 'now' }) do
        step('Tab ' .. tab, function() MentorForeverFrame.tabs[tab]:Click(); MOCK.runTimers() end)
      end
      step('Button width', function()
        local W = NS.Widgets
        local b = W.Button(UIParent, 'Kurz', 96, 170)
        assert(b:GetWidth() == 96, 'minimum width: ' .. b:GetWidth())
        b:SetText(string.rep('x', 25))
        assert(b:GetWidth() == 170 and b._font == GameFontNormal, 'not widened: ' .. b:GetWidth())
        b:SetText(string.rep('x', 40))
        assert(b:GetWidth() == 170 and b._font == GameFontNormalSmall and b:GetFontString()._w == 150,
          'not shrunk and truncated')
        b:SetText('Kurz')
        assert(b:GetWidth() == 96 and b._font == GameFontNormal and b:GetFontString()._w == 0, 'not reset')
        local fixed = W.Button(UIParent, string.rep('x', 30), 92)
        assert(fixed:GetWidth() == 92, 'fixed width changed')
      end)
      step('Frame choice', function()
        local F = NS.Window.LevelFrame
        -- Since 1.0.1 also below level 10 only up to the own level; anything earlier is catch-up.
        assert(F(5, 8, false, 'learn') == 'nachholen' and F(8, 8, false, 'learn') == 'empfohlen'
          and F(9, 8, false, 'learn') == 'gesperrt')
        assert(F(11, 12, false, 'learn') == 'nachholen' and F(12, 12, false, 'learn') == 'empfohlen'
          and F(13, 12, false, 'learn') == 'gesperrt')
        assert(F(5, 20, true, 'learn') == 'gelernt' and F(30, 20, true, 'optional') == 'gelernt'
          and F(30, 20, false, 'optional') == 'optional')
        assert(F(5, 20, true, 'skip') == 'ueberspringen' and F(5, 20, false, 'info') == nil)
      end)
      step('Frames on Now', function()
        local sec, first, seen = nil, true, {}
        for _, x in ipairs(NS.Window.Entries('now')) do
          if x.header then sec = x.header
          elseif x.frame then
            if sec == NS.L.WINDOW_NEXT then
              local want = first and 'naechster-schritt' or 'empfohlen'
              first = false
              assert(x.frame == want, 'next: ' .. tostring(x.frame) .. ' instead of ' .. want)
            elseif sec == NS.L.WINDOW_CATCHUP then
              assert(x.frame == 'nachholen', 'catch-up: ' .. tostring(x.frame))
            end
            seen[sec] = (seen[sec] or 0) + 1
          end
        end
        assert((seen[NS.L.WINDOW_NEXT] or 0) >= 2 and (seen[NS.L.WINDOW_CATCHUP] or 0) >= 1,
          'too few entries for the test')
      end)
      step('Frames on Levels', function()
        local lv, n = 0, {}
        for _, x in ipairs(NS.Window.Entries('levels')) do
          if x.header then lv = x.level
          elseif x.frame and x.frame ~= 'gelernt' and x.frame ~= 'optional' and x.frame ~= 'ueberspringen' then
            local want = lv > MOCK.level and 'gesperrt' or (lv < MOCK.level and 'nachholen' or 'empfohlen')
            assert(x.frame == want, 'level ' .. lv .. ': ' .. x.frame .. ' instead of ' .. want)
            n[want] = true
          end
        end
        assert(n.gesperrt and n.nachholen and n.empfohlen, 'not all frame kinds checked')
      end)
      step('Animated frames', function()
        MentorForeverFrame.tabs.now:Click(); MOCK.runTimers()
        local found
        for _, t in ipairs(MOCK.textures) do
          if type(t._texture) == 'string' and t._texture:find('Flipbooks\\naechster-schritt', 1, true) then
            found = true
          end
        end
        assert(found, 'no animated frame for the next step')
      end)
      step('Create macro', function()
        local g = NS.activeGuide
        local idx, why = NS.Game.EnsureMacro(g.macros[1], g)
        assert(idx, 'macro not created: ' .. tostring(why))
        assert(MOCK.macros[1].body:find('Zauber75', 1, true), 'spell name not filled in: ' .. MOCK.macros[1].body)
      end)
      step('M08 replaces M06', function()
        local g = NS.activeGuide
        local m6, m8
        for _, m in ipairs(g.macros) do if m.key == 'M06' then m6 = m elseif m.key == 'M08' then m8 = m end end
        local i6 = NS.Game.EnsureMacro(m6, g)
        local n = #MOCK.macros
        local i8 = NS.Game.EnsureMacro(m8, g)
        assert(i6 == i8 and #MOCK.macros == n, 'M08 did not replace M06')
      end)
      step('Own macro with the same name stays', function()
        -- 1.0.1: guide macros overwrote the player's macros of the same name; an own macro without spells
        -- counted as done.
        local g = NS.activeGuide
        local m
        for _, x in ipairs(g.macros) do
          if x ~= g.macros[1] and x.key ~= 'M06' and x.key ~= 'M08' and not x.replaces and not NS.Game.FindMacro(x) then
            m = x; break
          end
        end
        assert(m, 'no free guide macro for the test')
        local name = NS.Game.MacroName(m)
        table.insert(MOCK.macros, { name = name, icon = 1, body = '/petattack' })
        local own, n = #MOCK.macros, #MOCK.macros
        local idx, why = NS.Game.EnsureMacro(m, g)
        assert(not idx and why == 'taken', 'own macro not protected: ' .. tostring(why))
        assert(MOCK.macros[own].body == '/petattack' and #MOCK.macros == n, 'own macro changed or a second one created')
        assert(NS.Game.MacroExists(m) == false and NS.Game.MacroTaken(m, g), 'own macro counts as guide macro')
        local p, whyp = NS.Game.PickupMacro(m, g)
        assert(not p and whyp == 'taken' and MOCK.macros[own].body == '/petattack', 'click on the row overwrites')
        -- Macro from 1.0.0 (created by Mentor but not remembered): same text, gets adopted
        MOCK.macros[own].body = NS.Game.MacroBody(m)
        MentorForeverCharDB.guideMacros = {}
        assert(NS.Game.MacroExists(m) == true and not NS.Game.MacroTaken(m, g), 'Mentor macro from 1.0.0 not detected')
        assert(NS.Game.EnsureMacro(m, g) == own and #MOCK.macros == n, 'Mentor macro from 1.0.0 not updated')
        assert(MentorForeverCharDB.guideMacros[m.key] == name, 'macro not remembered')
        -- The game hands the text back with its own line endings and a line break at the end (play test 1.10.0)
        MOCK.macros[own].body = NS.Game.MacroBody(m):gsub('\n', '\r\n') .. '\n'
        MentorForeverCharDB.guideMacros = {}
        assert(NS.Game.MacroExists(m) == true and not NS.Game.MacroTaken(m, g),
          'Mentor macro from 1.0.0 with other line endings not detected')
        assert(NS.Game.NormalizeMacroBody('a \r\nb\n\n') == 'a\nb', 'macro text not normalised')
        assert(NS.Game.NormalizeMacroBody('/cast A') ~= NS.Game.NormalizeMacroBody('/cast B'), 'different texts match')
        -- Created by Mentor and later changed by the player: stays Mentor's macro
        MOCK.macros[own].body = MOCK.macros[own].body .. '\n/say hallo'
        assert(not NS.Game.MacroTaken(m, g), 'changed Mentor macro counts as foreign')
        -- Mentor macro deleted, then an own macro of the same name: Mentor forgets the name on UPDATE_MACROS and
        -- leaves the new macro alone (open since 1.10.0)
        assert(MentorForeverCharDB.guideMacros[m.key] == name, 'macro not remembered before the delete')
        table.remove(MOCK.macros, own)
        NS.Game.ForgetMissingMacros()
        assert(MentorForeverCharDB.guideMacros[m.key] == nil, 'deleted Mentor macro still remembered')
        table.insert(MOCK.macros, own, { name = name, icon = 1, body = '/say mine' })
        local again, whyAgain = NS.Game.EnsureMacro(m, g)
        assert(not again and whyAgain == 'taken' and MOCK.macros[own].body == '/say mine',
          'own macro after deleting the Mentor macro overwritten: ' .. tostring(whyAgain))
        -- No macros at all (not loaded yet at login): nothing is forgotten
        local allMacros, savedOwned = MOCK.macros, MentorForeverCharDB.guideMacros
        MOCK.macros, MentorForeverCharDB.guideMacros = {}, { X = 'Gone' }
        NS.Game.ForgetMissingMacros()
        assert(MentorForeverCharDB.guideMacros.X == 'Gone', 'macros forgotten before the game loaded them')
        MOCK.macros, MentorForeverCharDB.guideMacros = allMacros, savedOwned
        table.remove(MOCK.macros, own)
      end)
      step('Pet abilities per pet', function()
        local savedName, savedLevel = UnitName, MOCK.petLevel
        UnitName = function(u) if u == 'pet' then return MOCK.petName end return 'Testlehrer' end
        MOCK.petFamily = 'Wolf'
        local ok, err = pcall(function()
          MentorForeverCharDB.petsLearned = nil
          MentorForeverCharDB.petLearned = { [2649] = true } -- as in 1.0.0: per character
          MOCK.petLevel, MOCK.petName = 12, 'Wolfi'
          assert(NS.Game.PetAbilityKnown(2649) == true, 'old list not adopted')
          assert(MentorForeverCharDB.petLearned == nil, 'old list not removed')
          MOCK.petName = 'Grauer'
          assert(NS.Game.PetAbilityKnown(2649) == nil, 'new pet knows Growl of the old one')
          NS.Game.RememberPetAbility(17253)
          MOCK.petName = 'Wolfi'
          assert(NS.Game.PetAbilityKnown(17253) == nil and NS.Game.PetAbilityKnown(2649) == true, 'abilities mixed up')
          MOCK.petLevel = nil
          assert(NS.Game.PetAbilityKnown(2649) == nil, 'no information without a pet')
        end)
        UnitName, MOCK.petLevel, MOCK.petName, MOCK.petFamily = savedName, savedLevel, nil, nil
        MentorForeverCharDB.petsLearned = nil
        assert(ok, err)
      end)
      step('Pet too young: grey on the Now tab', function()
        -- Playtest 2026-12-02: hunter 12, pet 11, Mentor sent the player to the pet trainer.
        local savedLevel, savedPet = MOCK.level, MOCK.petLevel
        MOCK.level, MOCK.petLevel = 12, 11
        local ok, err = pcall(function()
          local sec, waitSeen
          for _, x in ipairs(NS.Window.Entries('now')) do
            if x.header then sec = x.header
            elseif sec == NS.L.WINDOW_PET_WAITING then
              waitSeen = true
              assert(x.frame == 'gesperrt' and not x.action, 'waiting pet task not grey or has a button')
              assert(x.detail:find('12', 1, true) and x.detail:find('11', 1, true),
                'hint without levels: ' .. tostring(x.detail))
            elseif sec == NS.L.WINDOW_NEXT and x.action and x.action[1] == NS.L.BTN_FIND_PET_TRAINER then
              assert(not x.detail:find('Zauber4188', 1, true),
                'Great Stamina rank 2 offered to buy despite pet level 11')
            end
          end
          assert(waitSeen, 'no section for waiting pet abilities')
        end)
        MOCK.level, MOCK.petLevel = savedLevel, savedPet
        assert(ok, err)
      end)
      step('Imported copy: newer version wins', function()
        local id = NS.activeGuide.source and NS.activeGuide.source.id or NS.activeGuide.id
        local b = NS.Guides.Builtin(id)
        local copy = {}
        for k, v in pairs(b) do copy[k] = v end
        MentorForeverDB.guides[id] = copy
        copy.updated = b.updated
        assert(NS.Guides.Get(id) == b, 'import copy of the same age hides the built-in guide')
        copy.updated = '2020-01-01'
        assert(NS.Guides.Get(id) == b, 'older import copy hides the built-in guide')
        copy.updated = '2099-01-01'
        assert(NS.Guides.Get(id) == copy, 'newer import copy is not used')
        MentorForeverDB.guides[id] = nil
      end)
      step('Delete only after confirmation', function()
        local g = { id = 'test-delete', class = 'HUNTER', title = { de = 'Zum Löschen' } }
        MentorForeverDB.guides[g.id] = g
        MOCK.popup = nil
        NS.Settings.ConfirmDelete(g)
        assert(MentorForeverDB.guides[g.id] == g, 'deleted without confirmation')
        assert(MOCK.popup and MOCK.popup.text_arg1 == 'Zum Löschen', 'no confirmation shown')
        local dlg = StaticPopupDialogs[MOCK.popup.which]
        assert(dlg.text:find('%s', 1, true), 'confirmation without a slot for the title')
        dlg.OnAccept(nil, MOCK.popup.data)
        assert(MentorForeverDB.guides[g.id] == nil, 'not deleted after confirmation')
      end)
      step('Marker disappears at the target trainer', function()
        local savedTom = MentorForeverDB.useTomTom
        MentorForeverDB.useTomTom = false
        NS.Travel.Start(nil, 1429, 0.5, 0.4, 'Testlehrer', { npc = 3352, kind = 'class' })
        assert(MOCK.waypoint and NS.Travel.active, 'marker not set')
        MOCK.fire('TRAINER_SHOW')
        assert(MOCK.waypoint == nil and NS.Travel.active == nil, 'marker stays after talking to the trainer')
        -- The player's own marker stays
        NS.Travel.Start(nil, 1429, 0.5, 0.4, 'Testlehrer', { npc = 1, kind = 'pet' })
        C_Map.SetUserWaypoint(UiMapPoint.CreateFromCoordinates(1429, 0.2, 0.2))
        NS.Waypoint.Clear()
        assert(MOCK.waypoint and MOCK.waypoint.position.x == 0.2, 'player marker removed')
        MOCK.waypoint = nil; NS.Travel.Stop()
        MentorForeverDB.useTomTom = savedTom
      end)
      step('Tool macros', function()
        local TM = NS.ToolMacros
        assert(#TM.Available('HUNTER') == 5 and #TM.Available('WARRIOR') == 2,
          'pet trainer, taming and stable macros only for hunters')
        local t = TM.LIST[2]
        local n = #MOCK.macros
        local idx, why, m = TM.Ensure(t)
        assert(idx and MOCK.macros[idx].body == '/mentor trainer' and MOCK.macros[idx].icon == 132212,
          'trainer macro not created: ' .. tostring(why))
        assert(MOCK.macros[idx].name == 'Lehrer' and MentorForeverCharDB.toolMacros.trainer == 'Lehrer',
          'name not remembered')
        assert(TM.Ensure(t) == idx and #MOCK.macros == n + 1, 'creating it again must not make a new macro')
        assert(TM.Exists(t), 'macro not found')
        local p = TM.Pickup(TM.LIST[1])
        assert(p and MOCK.picked == p and MOCK.macros[p].body == '/mentor', 'window macro not on the cursor')
        table.insert(MOCK.macros, { name = 'Tierausbilder', icon = 1, body = '/say eigenes Makro' })
        local own = #MOCK.macros
        local i3, why3 = TM.Ensure(TM.LIST[3])
        assert(not i3 and why3 == 'taken' and MOCK.macros[own].body == '/say eigenes Makro', 'own macro overwritten')
        assert(not TM.Exists(TM.LIST[3]), 'foreign macro does not count as a tool')
        table.remove(MOCK.macros, own)
        MOCK.combat = true; local ic, whyc = TM.Ensure(TM.LIST[3]); MOCK.combat = false
        assert(not ic and whyc == 'combat', 'no macro in combat')
      end)
      step('Tools on the Macros tab', function() MentorForeverFrame.tabs.macros:Click(); MOCK.runTimers() end)
      step('Macro in combat', function()
        MOCK.combat = true; local idx, why = NS.Game.EnsureMacro(NS.activeGuide.macros[2], NS.activeGuide)
        MOCK.combat = false; assert(not idx and why == 'combat')
      end)
      step('Talent by spell ID', function()
        local n = NS.Game.TalentNode({ key = 'x1', tree = 2, row = 1, col = 1, spell = 1020,
                                       name = { es = 'Nombre de México' } }, 'HUNTER')
        assert(n and n.nodeID == 102, 'talent not found by spell')
      end)
      step('Talent rank', function()
        local t = NS.activeGuide.talents[1]; assert(NS.Game.TalentRank(t) == 2, 'Deadly Aspects not matched')
      end)
      step('Import', function()
        NS.Import.Open(importText)
        MentorForeverImportFrame.check:Click()
        MentorForeverImportFrame.apply:Click()
        assert(MentorForeverDB.guides['hunter-beispiel'],
          'import not saved: ' .. tostring(MentorForeverImportFrame.result:GetText()))
        assert(NS.activeGuide.id == 'hunter-beispiel', 'import not active')
      end)
      step('Settings', function() NS.Settings.Open(); NS.Settings.Refresh() end)
      step('Use asks with a preview', function()
        local char = MentorForeverCharDB
        local keepGuide, keepEdition = char.guide, char.edition
        local g = NS.Guides.Get('hunter-bm-standard')
        local text = NS.Settings.PreviewText(g)
        assert(text:find('Lehrer', 1, true), 'preview without trainer line: ' .. text)
        NS.Settings.ConfirmUse(g)
        assert(MOCK.popup and MOCK.popup.which == 'MENTORFOREVER_USE_GUIDE', 'no confirmation before use')
        assert(MOCK.popup.text_arg2 == text, 'preview not in the dialog')
        MOCK.popup.data.use()
        assert(NS.activeGuide.id == 'hunter-bm-standard', 'guide not used after confirmation')
        MOCK.popup = nil
        char.guide, char.edition = keepGuide, keepEdition; NS.SelectGuide()
      end)
      step('Key item on the Now tab', function()
        assert(NS.Game.HasItem(2512) == false and NS.Game.ItemExists(2512) == true, 'item check')
        assert(NS.Game.ItemExists(999999) == false, 'unknown item exists')
        local g = NS.activeGuide.source or NS.activeGuide
        g.keyItems = { { item = 2512, level = 1, why = { de = 'Testgrund' } } }
        NS.Window.ClearCache(); MentorForeverFrame.tabs.now:Click(); MOCK.runTimers()
        local function find(tab, text)
          for _, x in ipairs(NS.Window.Entries(tab)) do
            if (x.title or ''):find(text, 1, true) then return x end
          end
        end
        local e = find('now', 'Besorgen: Gegenstand Nr. 2512')
        assert(e and e.detail == 'Testgrund', 'key item missing on the Now tab')
        assert(find('levels', 'Besorgen: Gegenstand Nr. 2512'), 'key item missing in the level book')
        -- Gold for the trainer: in an open trainer task, or as "next trainer visit" (built-in hunter guide)
        local char = MentorForeverCharDB
        local keepGuide, keepEdition = char.guide, char.edition
        NS.Guides.SetActive('hunter-bm-standard'); NS.SelectGuide(); NS.Window.ClearCache()
        local gold
        for _, x in ipairs(NS.Window.Entries('now')) do
          local isTrainer = x.title == NS.L.TASK_TRAINER or (x.title or ''):find('Lehrerbesuch', 1, true)
          if isTrainer and (x.detail or ''):find('Preise', 1, true) then gold = true end
        end
        assert(gold, 'no gold line for the trainer')
        -- With known prices: "About ..., you have ..."
        local prices = {}
        for _, lv in ipairs(NS.activeGuide.trainer) do
          for _, it in ipairs(lv.items) do for _, id in ipairs(it.spells or {}) do prices[id] = 100 end end
        end
        MentorForeverDB.trainerPrices = prices
        local about
        for _, x in ipairs(NS.Window.Entries('now')) do
          if (x.detail or ''):find('Etwa ', 1, true) and (x.detail or ''):find('du hast', 1, true) then about = true end
        end
        assert(about, 'gold line without the estimate')
        MentorForeverDB.trainerPrices = nil
        char.guide, char.edition = keepGuide, keepEdition; NS.SelectGuide(); NS.Window.ClearCache()
        MOCK.bags[2512] = 1
        assert(NS.Game.HasItem(2512) == true, 'item in the bags not found')
        MOCK.bags[2512] = nil; MOCK.equipped[2512] = true
        assert(NS.Game.HasItem(2512) == true, 'worn item not found')
        MOCK.equipped[2512] = nil
        g.keyItems = nil; NS.Window.ClearCache()
      end)
      step('Guide stamp', function()
        local text = NS.Guides.StampText({ updated = '2026-12-01', game = '1.60.1.71139', edition = 2 })
        assert(text == 'Stand 01.12.2026 · WoW Forever 1.60.1 · Fassung 2', 'stamp text: ' .. tostring(text))
        assert(NS.Guides.StampText({}) == nil, 'stamp without date and game')
        local notes = NS.Guides.Notices({ id = 'x', updated = '2000-01-01', game = '1.60.1.71139' })
        assert(#notes == 1 and notes[1]:find('Tage alt', 1, true), 'old guide: ' .. table.concat(notes, ' | '))
      end)
      step('Feedback', function()
        local F, FF = NS.Feedback, nil
        local info = F.Info()
        for _, want in ipairs({ 'Mentor Forever ' .. NS.VERSION, 'Game: 1.60.1 (71139), Interface 16001',
          'Language: client deDE', 'Character: HUNTER, level ', 'DWARF, Alliance',
          'Guide: ' .. NS.activeGuide.id .. ', 2026-12-01, edition 1, game 1.60.1.71139, imported' }) do
          assert(info:find(want, 1, true), 'info block without ' .. want .. ':\n' .. info)
        end
        assert(F.Encode('a b\n&=?ä~') == 'a%20b%0A%26%3D%3F%C3%A4~', 'encoding: ' .. F.Encode('a b\n&=?ä~'))
        local keepU, keepE = F.FORM_URL, F.FORM_INFO_ENTRY
        assert(F.HasForm() and F.Prefilled() and F.FormLink('x'):find('/viewform?usp=pp_url&entry.', 1, true),
          'form address or field ID missing')
        F.FORM_URL, F.FORM_INFO_ENTRY = '', ''
        assert(F.FormLink() == nil and not F.Prefilled(), 'no link without a form')
        NS.FeedbackUI.Open()
        FF = MentorForeverFeedbackFrame
        assert(FF.formMissing:IsShown() and not FF.formBox:IsShown() and not FF.formSelect:IsShown(),
          'note for a missing form missing')
        assert(FF.ghBox:GetText() == F.ISSUES_URL and FF.info:GetText() == info, 'GitHub link or info block missing')
        assert(FF.infoNote:GetText() == NS.L.FEEDBACK_INFO_PASTE, 'paste note missing')
        F.FORM_URL, F.FORM_INFO_ENTRY = 'https://docs.google.com/forms/d/e/X/viewform', 'entry.42'
        NS.FeedbackUI.Refresh()
        local link = FF.formBox:GetText()
        assert(FF.formBox:IsShown() and not FF.formMissing:IsShown(), 'form link not visible')
        assert(link:find('viewform?usp=pp_url&entry.42=Mentor%20Forever%20', 1, true)
          and link:find('%0AGuide%3A%20' .. NS.activeGuide.id, 1, true), 'link: ' .. link)
        assert(FF.infoNote:GetText() == NS.L.FEEDBACK_INFO_IN_LINK, '"is in the link" note missing')
        F.FORM_URL = 'https://example.test/viewform?hl=de'
        assert(F.FormLink('x') == 'https://example.test/viewform?hl=de&usp=pp_url&entry.42=x',
          'second parameter: ' .. F.FormLink('x'))
        F.FORM_INFO_ENTRY = ''
        assert(F.FormLink() == F.FORM_URL, 'without field ID only the address')
        FF.formBox:SetText('kaputt'); FF.formBox:GetScript('OnTextChanged')(FF.formBox, true)
        assert(FF.formBox:GetText() == link, 'link field could be changed')
        FF.formSelect:Click()
        assert(FF.copyHint:GetText() == NS.L.SETTINGS_PROMPT_COPY_HINT, 'copy hint missing')
        MOCK.combat = true; NS.FeedbackUI.Toggle(); NS.FeedbackUI.Toggle(); MOCK.combat = false
        assert(NS.FeedbackUI.IsShown(), 'cannot be opened in combat')
        MentorForeverFrame.feedback:Click()
        assert(not NS.FeedbackUI.IsShown(), 'button in the window does not close')
        MentorForeverFrame.feedback:Click()
        assert(NS.FeedbackUI.IsShown(), 'button in the window does not open')
        F.FORM_URL, F.FORM_INFO_ENTRY = keepU, keepE
      end)
      step('Switch guide back', function()
        NS.Guides.SetActive('hunter-bm-standard'); NS.SelectGuide(); assert(NS.activeGuide.id == 'hunter-bm-standard')
      end)
      step('Commands', function()
        for _, c in ipairs({ 'debug', 'talente', 'reset', 'hilfe', 'stufen', 'makros', 'import', 'optionen',
                             'feedback' }) do
          SlashCmdList.MENTORFOREVER(c)
        end
        MOCK.runTimers()
      end)
      step('Level up', function()
        MentorForeverFrame:Hide()
        MOCK.level = 13; MOCK.fire('PLAYER_LEVEL_UP', 13); MOCK.runTimers()
        assert(not NS.Window.IsShown(), 'window opens on level up although that is off by default')
        MentorForeverDB.openOnLevelUp = true
        MOCK.combat = true; MOCK.fire('PLAYER_LEVEL_UP', 13); MOCK.runTimers(); MOCK.combat = false
        assert(not NS.Window.IsShown(), 'window opens in combat')
        MOCK.fire('PLAYER_LEVEL_UP', 13); MOCK.runTimers()
        assert(NS.Window.IsShown(), 'switched on, the window does not open')
        MentorForeverDB.openOnLevelUp = false
      end)
      step('Remember trainer', function()
        MOCK.fire('TRAINER_SHOW'); assert(MentorForeverDB.trainersSeen[3352], 'trainer not remembered')
        MOCK.runTimers()
        local n = NS.TrainerAdvisor.RecordPrices()
        assert(n >= 0, 'prices not read')
        MOCK.fire('CONFIRM_TALENT_WIPE', 10000)
        assert(MentorForeverDB.respecCost == 10000, 'respec cost not remembered')
        local off = NS.TalentAdvisor.Off({ talents = { { key = 'a' } }, talentOrder = { 'a' } }, 10,
          { { nodeID = 1, rank = 2 }, { nodeID = 2, rank = 1 }, { nodeID = 3, rank = 0 } },
          function(id) return id == 1 and { key = 'a' } or nil end)
        assert(off[1] and off[1].target == 1 and off[2] and not off[2].inGuide and not off[3], 'talent difference')
      end)
      step('Events', function()
        for _, e in ipairs({ 'SPELLS_CHANGED', 'UPDATE_MACROS', 'TRAIT_CONFIG_UPDATED', 'PLAYER_REGEN_ENABLED' }) do
          MOCK.fire(e)
        end
        MOCK.runTimers()
      end)
      step('Load data', function()
        local d = NS.Data.Load(); assert(d and #d.Trainers > 200 and #d.Taming > 50, 'data module not loaded')
      end)
      step('Pet data', function()
        local D = NS.Data
        local bite3, growl = D.PetAbility(17256), D.PetAbility(2649)
        assert(bite3 and bite3.name == 'Bite' and bite3.rank == 3 and bite3.source == 'tame' and bite3.notFamilies,
          'Bite 3 missing or wrong')
        assert(growl and growl.source == 'trainer' and growl.rank == 1, 'Growl 1 not at the pet trainer')
        assert(D.PetAbility(24507).check, 'deviation Shadow Resistance 4 not flagged')
        local t = D.PetAbilityTamers(17256)
        assert(#t >= 1 and t[1].minLevel <= t[#t].minLevel, 'no pet for Bite 3')
        local src = NS.Window.PetSource(17256)
        assert(src:find('Durch Zähmen', 1, true) and src:find('Begleiter ab Stufe 16', 1, true),
          'source of Bite 3: ' .. src)
        assert(NS.Window.PetSource(4188):find('Beim Tierausbilder', 1, true), 'source of Great Stamina 2')
        assert(NS.Window.PetSource(3009):find('Nur:', 1, true), 'families missing for Claw 8')
        -- Abilities the summoned pet's family cannot learn (1.10.7)
        local fam = MOCK.petFamily
        MOCK.petFamily = 'Wolf'
        assert(NS.Window.PetFamilyCannot(3009) == 'Wolf', 'wolf can learn Claw')
        MOCK.petFamily = NS.Data.FamilyName('Cat')
        assert(NS.Window.PetFamilyCannot(3009) == nil, 'cat cannot learn Claw')
        assert(NS.Window.PetFamilyCannot(4188) == nil, 'family block on an ability for all families')
        MOCK.petFamily = fam
        assert(NS.Window.PetSource(24507):find(NS.L.PET_CHECK, 1, true), 'to-check note missing')
        assert(NS.Window.PetSource(75) == '', 'no pet spell, no source')
      end)
      step('Level book with pet abilities', function()
        MentorForeverFrame.tabs.levels:Click(); MOCK.runTimers(); MentorForeverFrame.tabs.now:Click()
      end)
      step('Data in combat', function()
        local keep = MentorForever_Data; MentorForever_Data = nil; MOCK.combat = true
        local d, why = NS.Data.Load(); MOCK.combat = false; MentorForever_Data = keep
        assert(not d and why == 'combat')
      end)
      local LINK = 'Mein Build: https://talentsforever.com/hunter/25/53200005-1--A2CBAHQ-12?b=70755&d=261201 viel Spaß'
      step('Read talent link', function()
        local base = NS.Guides.Active('HUNTER')
        local g, info = NS.TalentLink.Import(LINK, base)
        assert(g, 'link not read: ' .. tostring(info))
        local o = table.concat(g.talentOrder, ' ')
        assert(o == 't1_1 t1_1 t1_3 t1_3 t1_2 t1_2 t1_2 t1_1 t1_1 t1_1 t1_8 t1_8 t1_8 t1_8 t1_8 t2_1', 'order: ' .. o)
        assert(not info.guessed and not info.partial and info.points[1] == 15 and info.points[2] == 1
          and info.points[3] == 0, 'points per tree')
        assert(g.talents[1].name.de == 'Tödliche Aspekte' and g.talents[1].note,
          'name and note from the base guide missing')
        assert(g.talents[#g.talents].name.en == 'Hawk Eye', 'name from the talent data missing')
        assert(g.id == 'hunter-bm-standard-link' and g.title.de:find('talentsforever'), 'id/title: ' .. g.id)
        assert(#g.trainer == #base.trainer and #g.macros == #base.macros, 'trainer/macros not taken over')
        local r = NS.Format.Validate(g)
        assert(#r.errors == 0 and #r.warnings == 0, 'guide from link invalid: '
          .. (r.errors[1] and r.errors[1].code or '') .. (r.warnings[1] and r.warnings[1].code or ''))
        local again = NS.TalentLink.Import(LINK, g)
        assert(again.id == 'hunter-bm-standard-link', 'link on a link guide: ' .. again.id)
      end)
      step('Talent link without order', function()
        local g, info = NS.TalentLink.Import('https://talentsforever.com/de/hunter/60/53200005-1--12', nil)
        assert(g and info.guessed, 'no guessed order')
        assert(table.concat(g.talentOrder, ' ')
          == 't1_1 t1_1 t1_1 t1_1 t1_1 t1_2 t1_2 t1_2 t1_3 t1_3 t1_8 t1_8 t1_8 t1_8 t1_8 t2_1',
          table.concat(g.talentOrder, ' '))
        assert(g.id == 'hunter-link' and #NS.Format.Validate(g).errors == 0, 'guide without base guide invalid')
      end)
      step('Talent link with legacy', function()
        local g, info = NS.TalentLink.Import('https://talentsforever.com/hunter/25/53200005-1--1-0-2-A2CBAHQ-12', nil)
        assert(g and not info.guessed and #g.talentOrder == 16, 'legacy part gets in the way')
        local g2, info2 = NS.TalentLink.Import('https://talentsforever.com/hunter/25/53200005-1--A2-12', nil)
        assert(g2 and info2.partial and #g2.talentOrder == 16 and g2.talentOrder[5] == 't1_1'
          and g2.talentOrder[6] == 't1_2', 'partial order')
      end)
      step('Talent link errors', function()
        local function why(t) local g, w = NS.TalentLink.Import(t, nil); assert(not g, 'accepted: ' .. t); return w end
        assert(why('https://talentsforever.com/hunter/60/53200005-1-') == 'oldVersion', 'without version')
        assert(why('https://talentsforever.com/hunter/60/53200005-1--A-11') == 'oldVersion', 'version 11')
        assert(why('https://talentsforever.com/hunter/builds') == 'bad', 'not a talent page')
        assert(why('https://talentsforever.com/monk/60/5-5-5-12') == 'class', 'class')
        assert(why('https://talentsforever.com/hunter/60/5555555555555555-5555555555555555-555555555555555555-12')
          == 'tooMany', 'too many points')
        assert(why('https://talentsforever.com/hunter/60/0-0-0-12') == 'empty', 'empty')
        local keep = MentorForever_Data.Talents.MAGE; MentorForever_Data.Talents.MAGE = nil
        local w = why('https://talentsforever.com/mage/60/5-5-5-12'); MentorForever_Data.Talents.MAGE = keep
        assert(w == 'noTalents', 'class without talent data')
      end)
      step('Talent link in the window', function()
        NS.Import.Open(LINK)
        MentorForeverImportFrame.check:Click()
        MentorForeverImportFrame.apply:Click()
        assert(NS.activeGuide.id == 'hunter-bm-standard-link',
          'link guide not active: ' .. tostring(MentorForeverImportFrame.result:GetText()))
        assert(NS.activeGuide.trainer and #NS.activeGuide.trainer > 20, 'trainer levels missing in the link guide')
        NS.Import.Open('https://talentsforever.com/hunter/60/53200005-1-')
        MentorForeverImportFrame.check:Click()
        assert(MentorForeverImportFrame.result:GetText():find('talentsforever'),
          'error message for the old link missing')
        MentorForeverImportFrame:Hide()
        NS.Guides.SetActive('hunter-bm-standard'); NS.SelectGuide()
      end)
      step('Player position', function()
        local m, x, y = NS.Data.PlayerPlace(); assert(m == 1429 and x == 0.5 and y == 0.4)
      end)
      step('Target on map', function()
        assert(NS.Waypoint.Set(1429, 0.5, 0.4, 'Test') == 'map' and MOCK.waypoint and MOCK.superTrack)
      end)
      step('Target invalid', function()
        local r, why = NS.Waypoint.Set(1429, 1.5, 0.4, 'Test'); assert(not r and why == 'place')
        r, why = NS.Waypoint.Set(9999, 0.5, 0.5, 'Test'); assert(not r and why == 'map')
      end)
      step('Target on the parent map when a city map forbids it', function()
        MOCK.parents, MOCK.worldOffset = { [9999] = 1429 }, { [9999] = { 200, 300, 100 } }
        local r = NS.Waypoint.Set(9999, 0.5, 0.5, 'Test')
        local p = MOCK.waypoint and MOCK.waypoint.position
        assert(r == 'map' and MOCK.waypoint.uiMapID == 1429 and math.abs(p.x - 0.25) < 1e-9
          and math.abs(p.y - 0.35) < 1e-9, 'pin not moved to the parent map')
        MOCK.parents[1429] = 9998
        MOCK.parents[9999] = nil
        local r2, why = NS.Waypoint.Set(9999, 0.5, 0.5, 'Test')
        assert(not r2 and why == 'map', 'no parent map must still fail')
        MOCK.parents, MOCK.worldOffset = nil, nil
      end)
      step('Target with TomTom', function()
        rawset(_G, 'TomTom', {
          AddWaypoint = function(self, m, x, y, o) MOCK.tomtom = { m, x, y, o.title }; return 'uid' end,
          RemoveWaypoint = function() end })
        local r = NS.Waypoint.Set(1429, 0.3, 0.2, 'Lehrer'); TomTom = nil
        assert(r == 'tomtom' and MOCK.tomtom[1] == 1429 and MOCK.tomtom[4] == 'Lehrer')
      end)
      step('Find trainer', function()
        MOCK.waypoint = nil; MOCK.level = 13
        local e, how = NS.Trainers.FindAndMark('class')
        assert(e and how == 'map' and MOCK.waypoint, 'no trainer marked')
        assert(not e.starter, 'starting-zone trainer despite level 13')
        local d = MentorForever_Data
        local t; for _, x in ipairs(d.Trainers) do if x.npc == e.npc then t = x end end
        assert(t.class == 'HUNTER' and t.kind == 'class' and t.faction ~= 'Horde', 'wrong trainer')
      end)
      step('Trainer level 3', function()
        MOCK.level = 3; local e = NS.Trainers.Nearest('class'); MOCK.level = 13; assert(e, 'no trainer for level 3')
      end)
      step('Pet trainer', function()
        local e, how = NS.Trainers.FindAndMark('pet'); assert(e and how, 'no pet trainer')
      end)
      step('Other continent', function()
        MOCK.playerMap = 1438
        local e, dist, note = NS.Trainers.Nearest('class', { faction = 'Alliance', level = 20 })
        MOCK.playerMap = 1429
        assert(e and (dist or note == 'continent' or note == 'route'), 'continent search broken')
      end)
      step('Trainer with directions', function()
        -- Playtest 2026-12-01: a level 11 night elf in Auberdine got Kaerbrus in Felwood (level 48+).
        -- Now: trainer in Darnassus via boat to Rut'theran and the portal; the marker moves on after each trip.
        -- Kalimdor roughly rebuilt (yards): Darkshore, Teldrassil, Darnassus, Felwood, Ashenvale.
        local saved = {}
        for _, m in ipairs({ 1439, 1440, 1448 }) do saved[m] = MOCK.continent[m]; MOCK.continent[m] = 2 end
        MOCK.worldOffset = { [1439] = { 0, 0, 6000 }, [1438] = { -3000, -2000, 5000 }, [1457] = { -2600, -600, 1500 },
          [1448] = { 3000, 1500, 5000 }, [1440] = { 0, 5500, 6000 } }
        NS.Travel.Reset()
        MOCK.playerMap, MOCK.playerX, MOCK.playerY, MOCK.level = 1439, 0.37, 0.441, 11
        local ok, err = pcall(function()
          local e, dist, note, steps = NS.Trainers.Nearest('class', { faction = 'Alliance' })
          assert(e and e.npc ~= 5501, 'Kaerbrus in Felwood instead of Darnassus')
          assert(e.map == 1457 and note == 'route' and #steps == 2,
            'no route to Darnassus: ' .. tostring(e and e.map) .. ' ' .. tostring(note))
          assert(steps[1].kind == 'boat' and steps[1].map == 1439 and steps[1].to == 1438,
            'first step is not the boat to Rut\'theran')
          assert(steps[2].kind == 'portal' and steps[2].map == 1438 and steps[2].to == 1457,
            'second step is not the portal')
          assert(NS.Travel.LevelPenalty(1448, 11) > 0 and NS.Travel.LevelPenalty(1457, 11) == 0, 'level penalty wrong')
          MOCK.printed = {}; MOCK.waypoint = nil
          local e2, how = NS.Trainers.FindAndMark('class')
          assert(e2 and how == 'map' and MOCK.waypoint.uiMapID == 1439, 'marker not at the dock')
          local text = table.concat(MOCK.printed, '\n')
          assert(text:find('Karte1438', 1, true) and text:find('Portal', 1, true),
            'directions missing in chat: ' .. text)
          -- Arrival in Rut'theran: the marker jumps to the portal
          MOCK.playerMap, MOCK.playerX, MOCK.playerY = 1438, 0.55, 0.95
          MOCK.fire('ZONE_CHANGED_NEW_AREA')
          assert(MOCK.waypoint.uiMapID == 1438 and NS.Travel.active.i == 2, 'step 2 not reached')
          -- Through the portal: marker on the trainer
          MOCK.playerMap, MOCK.playerX, MOCK.playerY = 1457, 0.5, 0.5
          MOCK.fire('ZONE_CHANGED')
          assert(MOCK.waypoint.uiMapID == 1457 and math.abs(MOCK.waypoint.position.x - e2.x) < 1e-6,
            'marker not at the trainer')
          -- Without water in between it stays a walk
          MOCK.playerMap, MOCK.playerX, MOCK.playerY = 1457, 0.5, 0.2
          local e3, d3, n3, s3 = NS.Trainers.Nearest('class', { faction = 'Alliance' })
          assert(e3 and e3.map == 1457 and d3 and not n3 and #s3 == 0, 'walk in Darnassus wrong')
        end)
        for m, v in pairs(saved) do MOCK.continent[m] = v end
        MOCK.worldOffset = nil; NS.Travel.Reset(); NS.Travel.Stop()
        MOCK.playerMap, MOCK.playerX, MOCK.playerY, MOCK.level = 1429, 0.5, 0.4, 13
        assert(ok, err)
      end)
      step('Unlearned spell means no, not "no information"', function()
        -- Playtest 2026-12-01: the trainer task showed "Das Spiel gibt dazu keine Auskunft" because SpellKnown
        -- returned nil instead of false.
        local saved = MOCK.known[136]
        MOCK.known[136] = nil
        assert(NS.Game.SpellKnown(136) == false, 'unlearned spell gives ' .. tostring(NS.Game.SpellKnown(136)))
        MOCK.known[136] = true
        assert(NS.Game.SpellKnown(136) == true, 'learned spell not detected')
        MOCK.known[136] = nil
        local t = { kind = 'trainer', level = 12, items = { { ['do'] = 'learn', spells = { 136 } } } }
        local st = NS.Tasks.Status(t, NS.Game.State())
        MOCK.known[136] = saved
        assert(st == 'open', 'trainer task is ' .. tostring(st) .. ' instead of open')
      end)
      step('Without position', function()
        MOCK.playerMap = nil; local e, dist, note = NS.Trainers.Nearest('class'); MOCK.playerMap = 1429
        assert(e and not dist and note == 'position')
      end)
      step('Trainer learned by itself', function()
        MentorForeverDB.trainersSeen[999001] = { name = 'Neuer Lehrer', map = 1429, x = 0.5, y = 0.4, class = 'HUNTER',
                                                 faction = 'Alliance' }
        MentorForeverDB.trainersSeen[999002] = { name = 'Berufslehrer', map = 1429, x = 0.5, y = 0.4, class = 'HUNTER',
                                                 trade = true }
        local e, dist = NS.Trainers.Nearest('class')
        MentorForeverDB.trainersSeen[999001] = nil; MentorForeverDB.trainersSeen[999002] = nil
        assert(e and e.npc == 999001 and dist == 0 and NS.Trainers.Name(e) == 'Neuer Lehrer',
          'remembered trainer not used')
      end)
      step('Trainer commands', function()
        SlashCmdList.MENTORFOREVER('lehrer'); SlashCmdList.MENTORFOREVER('tierlehrer')
      end)
      step('Trainer button', function()
        MentorForeverFrame.trainer:Click('LeftButton'); MentorForeverFrame.trainer:Click('RightButton')
      end)
      step('Taming spots on the map', function()
        local T = 'MentorForeverTamingPinTemplate'
        -- Paws only: the same template also shows the stable masters from the data module.
        local function paws()
          local n = 0
          for _, p in ipairs(MOCK.pins[T] or {}) do if not p.spot.stable then n = n + 1 end end
          return n
        end
        assert(#WorldMapFrame.dataProviders == 1, 'data provider not on the world map')
        MOCK.level, MOCK.mapID = 8, 1438
        WorldMapFrame:Show(); WorldMapFrame:RefreshAll()
        local pins = MOCK.pins[T] or {}
        assert(#pins >= 5, 'too few paws on Teldrassil: ' .. #pins)
        local high, low
        for _, p in ipairs(pins) do
          local npc = p.spot.entry and p.spot.entry.npc
          if npc == 276101 then high = p elseif npc == 2042 then low = p end
        end
        assert(high and low, 'Nightscreech or Nightsaber missing')
        assert(high.frameLevelType and high.normalizedX == high.spot.x, 'pin not placed')
        high:OnMouseEnter()
        local tip = table.concat(MOCK.tooltip, '\n')
        assert(tip:find('Nightscreech', 1, true) and tip:find('Raubvogel', 1, true) and tip:find('Stufe 10', 1, true),
          'tooltip incomplete: ' .. tip)
        assert(tip:find('Zauber1265054 (Rang 1)', 1, true), 'ability with rank missing: ' .. tip)
        assert(tip:find('ab Stufe 10', 1, true), '"too high" hint missing: ' .. tip)
        -- Name in the game language: unknown at first (English fallback), delivered by the client shortly after
        MOCK.npcNames[276101] = 'Nachtkreischer'
        MOCK.runTimers()
        tip = table.concat(MOCK.tooltip, '\n')
        assert(tip:find('Nachtkreischer', 1, true), 'tooltip not rebuilt with the name in the game language: ' .. tip)
        MOCK.npcNames[276101] = nil
        low:OnMouseEnter()
        tip = table.concat(MOCK.tooltip, '\n')
        assert(tip:find('Stufe 5–6', 1, true) and not tip:find('ab Stufe', 1, true), 'tooltip Nightsaber: ' .. tip)
        MOCK.waypoint = nil
        low:OnClick('LeftButton')
        assert(MOCK.waypoint and MOCK.waypoint.uiMapID == 1438 and MOCK.waypoint.position.x == low.spot.x,
          'target not set')
        assert(MOCK.printed[#MOCK.printed]:find('Nightsaber', 1, true), 'no confirmation in chat')
        -- Toggle in the world map's filter menu
        local menu = MOCK.menus and MOCK.menus.MENU_WORLD_MAP_TRACKING
        assert(menu, 'no entry in the world map filter menu')
        local root = { items = {} }
        function root:CreateDivider() end
        function root:CreateTitle(t) self.title = t end
        function root:CreateCheckbox(text, isChecked, toggle)
          self.items[#self.items + 1] = { text = text, isChecked = isChecked, toggle = toggle }
        end
        menu(nil, root)
        local cb = root.items[1]
        assert(cb and cb.text == 'Zähm-Orte' and cb.isChecked() == true, 'filter menu toggle missing')
        cb.toggle()
        assert(paws() == 0 and cb.isChecked() == false, 'filter menu toggle does not hide')
        cb.toggle()
        assert(#MOCK.pins[T] == #pins, 'filter menu toggle does not show')
        NS.Modules.Get('hunter').MapPins.SetEnabled(false)
        assert(paws() == 0 and MentorForeverDB.modules.hunter.mapTaming == false, 'switching off has no effect')
        NS.Settings.Refresh()
        NS.Modules.Get('hunter').MapPins.SetEnabled(true)
        assert(#MOCK.pins[T] == #pins, 'switching on has no effect')
        MOCK.mapID = 1429
        WorldMapFrame:RefreshAll()
        MOCK.level = 13
        WorldMapFrame:Hide()
      end)
      step('Taming tab: learn abilities', function()
        MOCK.level = 40
        MentorForeverDB.modules.hunter.tameView = nil
        MentorForeverFrame.tabs.tame:Click(); MOCK.runTimers()
        assert(NS.Window.tab == 'tame' and NS.Modules.Get('hunter').TamingTab.View() == 'learn',
          'taming tab not in the abilities view')
        local rows = {}
        for _, f in ipairs(MOCK.frames) do if rawget(f, 'spell') and f._shown then rows[#rows + 1] = f end end
        assert(#rows >= 15, 'too few ranks in the window: ' .. #rows)
        local bite4, withTamer
        for _, f in ipairs(rows) do
          if f.spell == 17257 then bite4 = f end
          if rawget(f, 'preview') and not withTamer then withTamer = f end
          local p = NS.Data.PetAbility(f.spell)
          assert(p and p.source == 'tame', 'rank without taming in the window: ' .. f.spell)
        end
        assert(not bite4 or bite4.detail:GetText():find('Ab Stufe 24', 1, true), 'Bite 4 without level')
        assert(withTamer, 'no rank with a pet')
        assert(withTamer.detail:GetText():find('Empfohlenes Tier', 1, true),
          'pet missing in the text: ' .. withTamer.detail:GetText())
        local best = NS.Modules.Get('hunter').MapPins.BestTamer(withTamer.spell)
        assert(best and best.npc == withTamer.preview.npc, 'preview does not show the recommended pet')
        MOCK.creature = nil
        withTamer._scripts.OnEnter(withTamer); MOCK.runTimers()
        assert(NS.ModelPreview.IsShown() and MOCK.creature == best.npc, 'no preview of the pet')
        withTamer._scripts.OnLeave(withTamer)
        MOCK.waypoint = nil
        withTamer.action:Click()
        assert(MOCK.waypoint, 'target for the pet not set')
        -- Best tamer: tameable before too high
        MOCK.level = 10
        local t = NS.Modules.Get('hunter').MapPins.BestTamer(17255) -- Bite 2
        assert(t and t.minLevel <= 10, 'BestTamer picks a pet that is too high')
        MOCK.level = 40
      end)
      step('Taming tab: special pets', function()
        NS.Modules.Get('hunter').TamingTab.SetView('special'); MOCK.runTimers()
        assert(MentorForeverDB.modules.hunter.tameView == 'special', 'view not saved')
        local rows = {}
        for _, f in ipairs(MOCK.frames) do
          if rawget(f, 'preview') and not rawget(f, 'spell') and f._shown then rows[#rows + 1] = f end
        end
        assert(#rows >= 10, 'too few special pets in the window: ' .. #rows)
        local seen = {}
        for _, f in ipairs(rows) do
          assert(not seen[f.preview.npc], 'pet twice in the window: ' .. f.preview.npc); seen[f.preview.npc] = true
          assert(f.preview.faction ~= 'Horde', 'Horde pet shown for Alliance')
          assert(f.preview.special, 'not a special pet: ' .. f.preview.npc)
        end
        local zaricotl
        for _, f in ipairs(rows) do if f.preview.npc == 2931 then zaricotl = f end end
        assert(zaricotl, 'Zaricotl missing')
        local text = zaricotl.detail:GetText()
        assert(text:find('Zauber24579 (Rang 1)', 1, true) and not text:find('{spell:', 1, true),
          'placeholder not replaced: ' .. text)
        assert(text:find('Selten', 1, true), 'tag missing: ' .. text)
        -- The same pet on the map: tooltip with the tag, one pin per spawn point and no duplicate pin
        -- (Taming has one point, the special entry all of them)
        local H = NS.Modules.Get('hunter')
        local spots = #H.MapPins.Spots(zaricotl.preview)
        assert(spots >= 3, 'Zaricotl without all spawn points: ' .. spots)
        WorldMapFrame:Show(); MOCK.mapID = 1418; WorldMapFrame:RefreshAll()
        local n = 0
        for _, pin in ipairs(MOCK.pins['MentorForeverTamingPinTemplate'] or {}) do
          if pin.spot.entry and pin.spot.entry.npc == 2931 then
            n = n + 1; pin:OnMouseEnter()
            assert(pin.spot.entry.special, 'Zaricotl pin without the special entry')
          end
        end
        assert(n == spots, 'Zaricotl not once per spawn point on the map: ' .. n .. ' of ' .. spots)
        -- "Learn abilities" uses all spawn points too (Venomhide Ravasaur: Taming has 3)
        local rava = H.MapPins.BestTamer(1265069)
        assert(rava and rava.npc == 6508 and rava.special and #H.MapPins.Spots(rava) > 3,
          'best tamer without all spawn points')
        local tip = table.concat(MOCK.tooltip, '\n')
        assert(tip:find('Selten', 1, true) and tip:find('Zauber24579', 1, true), 'map tooltip without the tag: ' .. tip)
        WorldMapFrame:Hide(); MOCK.mapID = 1429
        local r = rows[1]
        assert(r.preview.minLevel <= 40, 'first row not tameable now')
        assert(r.title:GetText() ~= '' and r.detail:GetText():find('Stufe', 1, true),
          'row incomplete: ' .. tostring(r.detail:GetText()))
        MOCK.creature, MOCK.modelLoaded = nil, false
        r._scripts.OnEnter(r); MOCK.runTimers()
        assert(NS.ModelPreview.IsShown() and MOCK.creature == r.preview.npc, 'preview without model')
        assert(MentorForeverModelPreview.icon._shown, 'fallback icon missing while there is no model')
        MOCK.modelLoaded = true
        r._scripts.OnLeave(r); r._scripts.OnEnter(r)
        assert(not MentorForeverModelPreview.icon._shown, 'fallback icon despite a loaded model')
        r._scripts.OnLeave(r)
        assert(not NS.ModelPreview.IsShown(), 'preview stays open')
        MOCK.waypoint = nil
        r.action:Click()
        assert(MOCK.waypoint and MOCK.waypoint.uiMapID, 'target not set')
        NS.Modules.Get('hunter').TamingTab.SetView('learn')
      end)
      step('Taming tab: toggle and commands', function()
        NS.Modules.Get('hunter').TamingTab.SetEnabled(false)
        assert(NS.Window.tab == 'now' and not MentorForeverFrame.tabs.tame:IsShown()
          and MentorForeverDB.modules.hunter.tamingTab == false, 'switching off has no effect')
        SlashCmdList.MENTORFOREVER('zaehmen')
        assert(NS.Window.tab == 'now', 'command opens the switched-off tab')
        NS.Settings.Refresh()
        NS.Modules.Get('hunter').TamingTab.SetEnabled(true)
        SlashCmdList.MENTORFOREVER('tame'); MOCK.runTimers()
        assert(NS.Window.tab == 'tame', 'command does not open the tab')
        MOCK.class = 'WARRIOR'; NS.Window.Refresh(true); MOCK.class = 'HUNTER'
        assert(NS.Window.tab == 'now' and not MentorForeverFrame.tabs.tame:IsShown(), 'taming tab visible for warriors')
        MOCK.level = 13
      end)
      step('Pets tab: no pet, warriors', function()
        local H = NS.Modules.Get('hunter')
        MOCK.petLevel, MOCK.petFamily = nil, nil
        local rows = NS.Window.Entries('pets')
        local text = {}
        for _, e in ipairs(rows) do text[#text + 1] = (e.header or '') .. (e.title or '') .. (e.detail or '') end
        text = table.concat(text, '\n')
        assert(text:find(NS.L.PETS_NO_PET, 1, true), 'no hint without a pet: ' .. text)
        assert(text:find(NS.L.PETS_STABLE_UNKNOWN, 1, true), 'no hint without a stable visit')
        assert(text:find(NS.L.AMMO_NO_WEAPON, 1, true), 'no hint without a ranged weapon')
        -- The data module brings the stable masters of the player's faction (tools/data/stable_masters.py).
        assert(text:find(NS.L.STABLE_KNOWN:format(#H.Stables.List()), 1, true), 'stable masters from the data missing')
        MentorForeverFrame.tabs.pets:Click(); MOCK.runTimers()
        assert(NS.Window.tab == 'pets', 'pets tab does not open')
        MOCK.class = 'WARRIOR'; NS.Window.Refresh(true); MOCK.class = 'HUNTER'
        assert(NS.Window.tab == 'now' and not MentorForeverFrame.tabs.pets:IsShown(), 'pets tab visible for warriors')
        SlashCmdList.MENTORFOREVER('begleiter'); MOCK.runTimers()
        assert(NS.Window.tab == 'pets', 'command does not open the pets tab')
        assert(H.PetTab and H.PetCare and H.Ammo and H.Stables, 'module parts not exposed')
      end)
      step('Pets tab: food and happiness', function()
        local H = NS.Modules.Get('hunter')
        MOCK.level, MOCK.petLevel, MOCK.petFamily = 20, 20, 'Wolf'
        MentorForeverCharDB.petsLearned = nil
        MOCK.items[117] = { name = 'Zähes Trockenfleisch', icon = 133972 }
        MOCK.items[4536] = { name = 'Glänzender roter Apfel', icon = 133975 }
        MOCK.edible = { [117] = true }
        MOCK.containers = { [0] = { size = 4, [1] = { id = 117, count = 3 }, [2] = { id = 4536, count = 5 },
                              [3] = { id = 117, count = 2 } } }
        local food = H.PetCare.FoodInBags()
        assert(#food == 1 and food[1].itemID == 117 and food[1].count == 5, 'food in bags wrong')
        local rows = NS.Window.Entries('pets')
        local all = {}
        for _, e in ipairs(rows) do all[#all + 1] = (e.title or '') .. ' ' .. (e.detail or '') end
        all = table.concat(all, '\n')
        assert(all:find('Zähes Trockenfleisch (5)', 1, true) and not all:find('Apfel', 1, true), 'food list: ' .. all)
        assert(all:find('Fleisch, Fisch', 1, true), 'diet missing: ' .. all)
        assert(all:find(NS.L.PETS_HAPPINESS_3, 1, true), 'happiness missing')
        assert(all:find('Fehlt laut Guide', 1, true), 'missing abilities not shown: ' .. all)
        -- Reminder: once per drop, not when summoning, not when switched off
        H.PetCare.ResetHappiness()
        local n = #MOCK.printed
        MOCK.happiness = 2; MOCK.fire('UNIT_HAPPINESS', 'pet')
        assert(#MOCK.printed == n + 1 and MOCK.printed[#MOCK.printed]:find('Zähes Trockenfleisch', 1, true)
          and MOCK.printed[#MOCK.printed]:find('Zauber6991', 1, true), 'no food reminder')
        MOCK.fire('UNIT_HAPPINESS', 'pet')
        assert(#MOCK.printed == n + 1, 'reminder repeated without a drop')
        MOCK.edible = {}
        MOCK.happiness = 1; MOCK.fire('UNIT_HAPPINESS', 'pet')
        assert(MOCK.printed[#MOCK.printed]:find('Fleisch, Fisch', 1, true), 'no diet when there is no food')
        MOCK.happiness = 3; MOCK.fire('UNIT_HAPPINESS', 'pet')
        H.PetCare.SetRemindEnabled(false)
        n = #MOCK.printed
        MOCK.happiness = 2; MOCK.fire('UNIT_HAPPINESS', 'pet')
        assert(#MOCK.printed == n, 'reminder despite the setting')
        H.PetCare.SetRemindEnabled(true)
        MOCK.happiness = 3; MOCK.edible = {}; MOCK.containers = {}
      end)
      step('Stable visit: pets and stable master', function()
        local H = NS.Modules.Get('hunter')
        local learned = NS.activeGuide.petAbilities[1].items[1].spells[1]
        MOCK.stable = {
          [1] = { name = 'Testlehrer', level = 20, familyName = 'Wolf', icon = 1, happinessLevel = 3,
                  petAbilities = {} },
          [2] = { name = 'Kralle', level = 18, familyName = 'Katze', icon = 132185, happinessLevel = 2,
                  petAbilities = { learned }, foods = { 'Fleisch', 'Fisch' } },
        }
        MOCK.npcGuid = 'Creature-0-0-0-0-6749-0'
        MOCK.playerMap, MOCK.playerX, MOCK.playerY = 1429, 0.428, 0.659
        MOCK.fire('PET_STABLE_SHOW')
        local seen = MentorForeverDB.trainersSeen[6749]
        assert(seen and seen.kind == 'stable' and seen.map == 1429, 'stable master not remembered')
        local st = MentorForeverCharDB.modules.hunter.stable
        assert(st and #st.pets == 2 and st.seen, 'stable not remembered')
        local pets = H.PetCare.StabledPets()
        assert(#pets == 1 and pets[1].name == 'Kralle', 'summoned pet listed as stabled')
        local rows = NS.Window.Entries('pets')
        local kralle
        for _, e in ipairs(rows) do if (e.title or ''):find('Kralle', 1, true) then kralle = e end end
        assert(kralle and kralle.detail:find('Kann:', 1, true) and kralle.detail:find('Stallbesuch', 1, true),
          'stabled pet incomplete: ' .. tostring(kralle and kralle.detail))
        -- Find nearest and the map
        -- Near Goldshire; the mock puts every map at the same world origin, so stay close to Erma.
        MOCK.playerX, MOCK.playerY = 0.43, 0.66
        MOCK.waypoint = nil
        SlashCmdList.MENTORFOREVER('stable')
        assert(MOCK.waypoint and MOCK.waypoint.uiMapID == 1429,
          'stable master not marked: ' .. tostring(MOCK.printed[#MOCK.printed]))
        assert(MOCK.printed[#MOCK.printed - 1]:find('Stallmeister', 1, true), 'found text not about stable masters')
        MOCK.npcGuid = 'Creature-0-0-0-0-6749-0'
        MOCK.fire('PET_STABLE_SHOW')
        assert(MOCK.waypoint == nil and NS.Travel.active == nil, 'marker stays after arriving at the stable master')
        WorldMapFrame:Show(); MOCK.mapID = 1429; WorldMapFrame:RefreshAll()
        local pin
        for _, p in ipairs(MOCK.pins['MentorForeverTamingPinTemplate'] or {}) do
          if p.spot.stable then pin = p end
        end
        assert(pin and pin.spot.stable.npc == 6749, 'no stable master on the map')
        pin:OnMouseEnter()
        assert(table.concat(MOCK.tooltip, '\n'):find('Stallmeister', 1, true), 'tooltip without stable master')
        MOCK.waypoint = nil; pin:OnMouseClickAction('LeftButton')
        assert(MOCK.waypoint, 'click on the stable pin sets no waypoint')
        H.Stables.SetMapEnabled(false)
        for _, p in ipairs(MOCK.pins['MentorForeverTamingPinTemplate'] or {}) do
          assert(not p.spot.stable, 'stable pin despite the setting')
        end
        H.Stables.SetMapEnabled(true)
        WorldMapFrame:Hide(); MOCK.npcGuid = nil; MOCK.waypoint = nil
        MOCK.playerMap, MOCK.playerX, MOCK.playerY = 1429, 0.5, 0.4
        MOCK.class = 'WARRIOR'; local n = #MOCK.printed; NS.Trainers.FindAndMark('stable'); MOCK.class = 'HUNTER'
        assert(MOCK.printed[n + 1]:find(NS.L.STABLE_ONLY_HUNTER, 1, true), 'stable masters offered to warriors')
      end)
      step('Ammo and quiver', function()
        local H = NS.Modules.Get('hunter')
        MOCK.items[2504] = { name = 'Bogen', icon = 135490, class = 2, sub = 2 }
        MOCK.items[2512] = { name = 'Grober Pfeil', icon = 132382, class = 6, sub = 2, stack = 200 }
        MOCK.items[2515] = { name = 'Scharfer Pfeil', icon = 132382, class = 6, sub = 2, stack = 200 }
        MOCK.items[2101] = { name = 'Leichter Köcher', icon = 134407, class = 11, sub = 2 }
        MOCK.items[11362] = { name = 'Mittlerer Köcher', icon = 134407, class = 11, sub = 2 }
        MOCK.inventory = { [18] = 2504, [0] = 2512, [21] = 2101 }
        MOCK.containers = { [1] = { size = 6 } }
        MOCK.ammoCount = 150
        MOCK.level = 20
        local s = H.Ammo.State()
        assert(s and s.kind == 'arrow' and s.count == 150 and s.stack == 200 and H.Ammo.IsLow(s), 'ammo state wrong')
        local bag = H.Ammo.Bag()
        assert(bag and bag.item == 2101 and bag.slots == 6 and bag.kind == 'quiver', 'quiver not read')
        local all = {}
        for _, e in ipairs(NS.Window.Entries('pets')) do all[#all + 1] = (e.title or '') .. ' ' .. (e.detail or '') end
        all = table.concat(all, '\n')
        assert(all:find('Scharfer Pfeil (ab Stufe 10)', 1, true), 'better merchant ammo missing: ' .. all)
        assert(all:find('Mittlerer Köcher, 10 Plätze', 1, true), 'better quiver missing: ' .. all)
        assert(all:find('Vorrat: 150', 1, true), 'supply missing')
        -- Warnings once per state, after the bags settle
        local n = #MOCK.printed
        MOCK.fire('BAG_UPDATE_DELAYED'); MOCK.fire('BAG_UPDATE_DELAYED'); MOCK.runTimers()
        assert(#MOCK.printed == n + 1 and MOCK.printed[n + 1]:find('150', 1, true), 'no low-ammo warning')
        MOCK.fire('BAG_UPDATE_DELAYED'); MOCK.runTimers()
        assert(#MOCK.printed == n + 1, 'warning repeated')
        MOCK.ammoCount = 0; MOCK.fire('BAG_UPDATE_DELAYED'); MOCK.runTimers()
        assert(MOCK.printed[#MOCK.printed]:find(NS.L.AMMO_EMPTY, 1, true), 'no out-of-ammo warning')
        MOCK.ammoCount = 400; MOCK.fire('BAG_UPDATE_DELAYED'); MOCK.runTimers()
        n = #MOCK.printed
        MOCK.ammoCount = 100; MOCK.fire('BAG_UPDATE_DELAYED'); MOCK.runTimers()
        assert(#MOCK.printed == n + 1, 'no warning after refilling and running low again')
        -- A gun takes bullets; a wand none
        MOCK.items[2508] = { name = 'Flinte', class = 2, sub = 3 }
        MOCK.inventory[18] = 2508
        assert(H.Ammo.Kind() == 'bullet', 'gun does not use bullets')
        MOCK.items[5069] = { name = 'Zauberstab', class = 2, sub = 19 }
        MOCK.inventory[18] = 5069
        assert(H.Ammo.Kind() == nil and H.Ammo.Check() == nil, 'wand uses ammo')
        MOCK.inventory, MOCK.containers, MOCK.ammoCount = {}, {}, nil
        MOCK.level, MOCK.petLevel, MOCK.petFamily = 13, nil, nil
        MOCK.stable = {}
      end)
      step('Pet tools: abilities per pet and merchant lists', function()
        local H = NS.Modules.Get('hunter')
        local ranks = {
          [1] = { name = 'Bite', rank = 1, petLevel = 1 }, [2] = { name = 'Bite', rank = 2, petLevel = 8 },
          [3] = { name = 'Bite', rank = 3, petLevel = 16 }, [4] = { name = 'Claw', rank = 1, petLevel = 1,
          notFamilies = { 'Wolf' } }, [5] = { name = 'Growl', rank = 1, petLevel = 1 },
          [6] = { name = 'Dash', rank = 1, petLevel = 30 },
        }
        local guide = { petAbilities = {
          { level = 1, items = { { ['do'] = 'learn', spells = { 1, 4, 5 } } } },
          { level = 8, items = { { ['do'] = 'learn', spells = { 2 } }, { ['do'] = 'skip', spells = { 6 } } } },
          { level = 16, items = { { ['do'] = 'learn', spells = { 3 } } } },
          { level = 30, items = { { ['do'] = 'learn', spells = { 6 } } } },
        } }
        local function info(id) return ranks[id] end
        local function knows(list) return function(id) return list[id] end end
        -- Rank 2 known covers rank 1; rank 3 is due at 16; Claw is not for wolves; Dash only at 30
        local r = H.PetCare.AbilityReport(guide, { level = 16, familyKey = 'Wolf' }, knows({ [2] = true }), info)
        assert(#r.known == 1 and r.known[1] == 2, 'known ranks wrong')
        assert(#r.missing == 2 and r.missing[1] == 3 and r.missing[2] == 5, 'missing ranks wrong')
        r = H.PetCare.AbilityReport(guide, { level = 16, familyKey = 'Cat' }, knows({ [3] = true, [5] = true }), info)
        assert(#r.missing == 1 and r.missing[1] == 4, 'Claw missing for cats')
        r = H.PetCare.AbilityReport(guide, { level = 10 }, knows({}), info)
        assert(#r.missing == 3, 'without a family every rank counts: ' .. #r.missing)
        assert(#H.PetCare.AbilityReport(nil, { level = 10 }, knows({}), info).missing == 0, 'no guide, no report')
        local A = H.Ammo
        local now, nxt = A.Tier(A.LIST.arrow, 24)
        assert(now.item == 2515 and nxt.item == 3030, 'arrow tier at 24')
        now, nxt = A.Tier(A.LIST.bullet, 60)
        assert(now.item == 11284 and nxt == nil, 'bullet tier at 60')
        assert(A.LevelOf(A.LIST.arrow, 3030) == 25 and A.LevelOf(A.LIST.arrow, 1) == nil, 'level of an arrow')
        local b, later = A.BetterBag(A.BAGS.quiver, 6, 5)
        assert(b.item == 5439 and later.item == 11362, 'quiver at level 5')
        b, later = A.BetterBag(A.BAGS.quiver, 14, 60)
        assert(b == nil and later == nil, 'nothing beats a 14-slot quiver in the list')
        assert(A.IsLow({ item = 1, count = 199, stack = 200 }) and not A.IsLow({ item = 1, count = 200, stack = 200 })
          and A.IsLow({ count = 0 }) and not A.IsLow(nil), 'IsLow')
        for _, list in pairs(A.LIST) do
          for i = 2, #list do assert(list[i].level > list[i - 1].level, 'ammo list not sorted by level') end
        end
      end)
      step('Fixes 1.10.0: hunter module', function()
        local H = NS.Modules.Get('hunter')
        -- Slot 1 of the stable is the current pet: not "in the stable", even while it is dismissed.
        MOCK.stable = {
          [1] = { name = 'Testlehrer', level = 20, familyName = 'Wolf', icon = 1, happinessLevel = 3,
                  petAbilities = {} },
          [2] = { name = 'Kralle', level = 18, familyName = 'Katze', icon = 1, happinessLevel = 2,
                  petAbilities = {} },
        }
        MOCK.npcGuid = 'Creature-0-0-0-0-6749-0'
        MOCK.fire('PET_STABLE_SHOW')
        local petLevel = MOCK.petLevel
        MOCK.petLevel = nil
        local pets = H.PetCare.StabledPets()
        assert(#pets == 1 and pets[1].name == 'Kralle', 'dismissed current pet listed as stabled: ' .. #pets)
        MOCK.petLevel = petLevel
        -- PET_STABLE_UPDATE away from the stable does not wipe the remembered stable
        MOCK.fire('PET_STABLE_CLOSED')
        MOCK.stable = {}
        MOCK.fire('PET_STABLE_UPDATE')
        assert(#MentorForeverCharDB.modules.hunter.stable.pets == 2, 'stable wiped by an update outside the stable')
        MOCK.npcGuid = nil
        -- A realm without ammo (C_PaperDollInfo.AmmoNeeded false): no ammo advice
        MOCK.items[2504] = { name = 'Bogen', icon = 135490, class = 2, sub = 2 }
        MOCK.inventory = { [18] = 2504 }
        assert(H.Ammo.Kind() == 'arrow', 'bow uses arrows')
        MOCK.ammoNeeded = false
        assert(H.Ammo.Kind() == nil, 'ammo advice although the realm needs no ammo')
        MOCK.ammoNeeded = nil
        -- Arrows with an ammo pouch: the pouch does not count as a quiver
        MOCK.items[2102] = { name = 'Kleiner Munitionsbeutel', icon = 1, class = 11, sub = 3 }
        MOCK.inventory = { [18] = 2504, [0] = 2512, [21] = 2102 }
        MOCK.containers = { [1] = { size = 6 } }
        MOCK.ammoCount, MOCK.level = 150, 20
        local all = {}
        for _, e in ipairs(NS.Window.Entries('pets')) do all[#all + 1] = (e.title or '') .. ' ' .. (e.detail or '') end
        assert(table.concat(all, '\n'):find(NS.L.AMMO_NO_BAG, 1, true), 'ammo pouch counted as a quiver for arrows')
        MOCK.inventory, MOCK.containers, MOCK.ammoCount, MOCK.level = {}, {}, nil, 13
        MOCK.stable = {}
        -- Unknown pet family: family-only abilities are not reported as missing
        local ranks = { [1] = { name = 'Dive', rank = 1, petLevel = 1, families = { 'Bat' } },
          [2] = { name = 'Growl', rank = 1, petLevel = 1 } }
        local guide = { petAbilities = { { level = 1, items = { { ['do'] = 'learn', spells = { 1, 2 } } } } } }
        local r = H.PetCare.AbilityReport(guide, { level = 10 }, function() return nil end,
          function(id) return ranks[id] end)
        assert(#r.missing == 1 and r.missing[1] == 2, 'family-only ability missing for an unknown family')
        -- ... and an ability the pet knows counts even if its family is not in the list
        r = H.PetCare.AbilityReport(guide, { level = 10, familyKey = 'Wolf' }, function(id) return id == 1 end,
          function(id) return ranks[id] end)
        assert(r.known[1] == 1, 'known ability of another family not counted as known')
        -- A map pin waypoint ends an older "Find trainer" route
        NS.Travel.active = { steps = {}, i = 1 }
        H.MapPins.SetWaypoint(1429, 0.5, 0.5, { npc = 1 })
        assert(NS.Travel.active == nil, 'map pin waypoint keeps the old route')
      end)
      step('Fixes 1.10.0: core', function()
        -- Forever has 30 character macros (Constants.MacroConsts), not 18
        local c, a = NS.Game.MacroLimits()
        assert(c == 30 and a == 120, 'macro limits ' .. tostring(c) .. '/' .. tostring(a))
        -- Class quests: Skyborne get only the chains of their own faction
        local chains = { { key = 'a', class = 'DRUID', level = 14, races = { 'NIGHTELF', 'SKYBORNE' },
          faction = 'Alliance', steps = { {} } },
          { key = 'h', class = 'DRUID', level = 14, races = { 'TAUREN', 'SKYBORNE' }, faction = 'Horde',
            steps = { {} } },
          { key = 'n', class = 'DRUID', level = 10, races = { 'SKYBORNE' }, steps = { {} } } }
        local list = NS.ClassQuests.ForPlayer(chains, 'DRUID', 'SKYBORNE', 'Horde')
        assert(#list == 2 and list[1].key == 'n' and list[2].key == 'h', 'Skyborne get the other faction\'s chain')
        assert(#NS.ClassQuests.ForPlayer(chains, 'DRUID', 'SKYBORNE') == 3, 'without a faction all chains')
        -- Imported playstyle with a non-text stat or "how" is refused, not saved to break the tab later
        local src = NS.activeGuide.source or NS.activeGuide
        local g = {}
        for k, v in pairs(src) do g[k] = v end
        local ps = {}
        for k, v in pairs(src.playstyle) do ps[k] = v end
        g.playstyle = ps
        ps.stats = { { level = 1, order = { 'AGI', {} } } }
        local rep = NS.Format.Validate(g)
        assert(#rep.errors > 0, 'stat order with a table accepted')
        ps.stats = src.playstyle.stats
        ps.gear = { { level = 5, items = { { slot = 'RANGED', item = 4362, how = 5 } } } }
        rep = NS.Format.Validate(g)
        assert(#rep.errors > 0, 'gear how as a number accepted')
        -- ... and an old saved guide with such values does not break the tab
        assert(NS.PlaystyleTab.ItemWhere({ slot = 'RANGED', how = 5 }):find('5', 1, true), 'how as a number')
        local how = NS.PlaystyleTab.ItemWhere({ slot = 'RANGED', how = 'trade' })
        assert(how:find('trade', 1, true) and not how:find('GEAR_HOW', 1, true), 'unknown how: ' .. how)
        assert(NS.PlaystyleTab.StatLine({ 'AGI', true }):find('true', 1, true), 'stat as a boolean')
        -- Error lines stay right with a code fence after the header
        local _, frep = NS.Format.Parse('!MENTOR1!\n```json\n{\n"a": tru')
        local line = frep.errors[1] and frep.errors[1].line
        assert(line == 4, 'error line ' .. tostring(line))
        -- Two macros replacing the same one: the earlier replacement already hides it
        local mg = { macros = { { key = 'A', level = 1 }, { key = 'B', level = 20, replaces = 'A' },
          { key = 'C', level = 40, replaces = 'A' } } }
        local tasks = { { kind = 'macro', level = 1, macro = mg.macros[1] },
          { kind = 'macro', level = 20, macro = mg.macros[2] } }
        local due = NS.Tasks.Due(mg, tasks, 25)
        assert(#due == 1 and due[1].macro.key == 'B', 'replaced macro still shown')
        -- A trainer without any spell of the guide (weapon master) is no class trainer
        MOCK.npcGuid = 'Creature-0-0-0-0-99901-0'
        NS.Trainers.Remember('class', nil, true)
        assert(MentorForeverDB.trainersSeen[99901].kind == 'other', 'weapon master saved as class trainer')
        MentorForeverDB.trainersSeen[99901] = nil
        MOCK.npcGuid = nil
        -- A character that never chose a guide also gets the newer imported copy of a built-in guide
        local builtin = NS.Guides.Builtin('hunter-bm-standard')
        local copy = {}
        for k, v in pairs(builtin) do copy[k] = v end
        copy.updated = '2099-01-01'
        local savedGuide, savedEdition, savedCopy = MentorForeverCharDB.guide, MentorForeverCharDB.edition,
          MentorForeverDB.guides['hunter-bm-standard']
        MentorForeverCharDB.guide, MentorForeverCharDB.edition = nil, nil
        MentorForeverDB.guides['hunter-bm-standard'] = copy
        assert(NS.Guides.Active('HUNTER') == copy, 'newer imported copy ignored without a chosen guide')
        -- ... and an edition shadowed by the other copy is still found by its number
        copy.edition, copy.updated = 9, '2000-01-01'
        assert(NS.Guides.Get('hunter-bm-standard', 9) == copy, 'shadowed imported edition not found')
        MentorForeverDB.guides['hunter-bm-standard'] = savedCopy
        MentorForeverCharDB.guide, MentorForeverCharDB.edition = savedGuide, savedEdition
        -- Quest and item data is requested once; only Mentor's own answers redraw the tab
        assert(NS.ClassQuests.DataArrived('quest', 123456789) == false, 'unrequested quest data counted')
        -- An item the client cannot load is requested once, not on every redraw
        local requests, req = 0, C_Item.RequestLoadItemDataByID
        local getName = C_Item.GetItemNameByID
        C_Item.GetItemNameByID = function() return nil end
        C_Item.RequestLoadItemDataByID = function() requests = requests + 1 end
        NS.Game.ItemName(987654); NS.Game.ItemName(987654)
        C_Item.RequestLoadItemDataByID, C_Item.GetItemNameByID = req, getName
        assert(requests == 1, 'item requested ' .. requests .. ' times')
        -- Without the data module nothing is downgraded: the trainer stays a class trainer
        local load = NS.Data.Load
        NS.Data.Load = function() return nil, 'combat' end
        MOCK.npcGuid = 'Creature-0-0-0-0-99902-0'
        NS.Trainers.Remember('class', nil, true)
        NS.Data.Load = load
        assert(MentorForeverDB.trainersSeen[99902].kind == 'class', 'trainer downgraded without data')
        MentorForeverDB.trainersSeen[99902] = nil
        MOCK.npcGuid = nil
        -- The bug report names a guide from a talent link only for such guides
        local active = NS.activeGuide
        NS.activeGuide = { id = 'hunter-bm-standard' }
        assert(not NS.Feedback.Info():find('talent link', 1, true), 'normal guide reported as from a talent link')
        NS.activeGuide = { id = 'hunter-link' }
        assert(NS.Feedback.Info():find('from talent link', 1, true), 'talent link guide not reported')
        NS.activeGuide = active
      end)
      step('Fixes 1.10.1', function()
        local L, g = NS.L, NS.activeGuide
        -- Catch-up list: tick by hand, saved per character, can be taken back
        MentorForeverFrame.tabs.now:Click(); MOCK.runTimers()
        local function first(pred)
          for _, e in ipairs(NS.Window.Entries('now')) do if pred(e) then return e end end
        end
        local e = first(function(x) return x.check and not x.check.on end)
        assert(e and e.check.title == L.CATCHUP_MARK, 'no tick box on an open task')
        local title = e.title
        e.check.func()
        assert(first(function(x) return x.header == L.CATCHUP_CHECKED_HEADER end), 'no "checked off" section')
        local back = first(function(x) return x.check and x.check.on end)
        assert(back and back.frame == 'gelernt' and back.title:find(title, 1, true) and not back.action,
          'ticked task not moved down')
        assert(not first(function(x) return x.check and not x.check.on and x.title == title end),
          'ticked task still open')
        assert(next(MentorForeverCharDB.checked[g.id]), 'tick not saved per character')
        back.check.func()
        assert(not first(function(x) return x.header == L.CATCHUP_CHECKED_HEADER end)
          and not next(MentorForeverCharDB.checked[g.id]), 'tick not taken back')
        -- A tick on a task the game reports as done is removed
        local t = { key = 'x' }
        NS.Tasks.SetChecked(g, t, true)
        assert(NS.Tasks.IsChecked(g, t), 'tick not set')
        local open, checked = NS.Tasks.Open(g, {}, { level = 1 })
        assert(#open == 0 and #checked == 0, 'empty task list')
        NS.Tasks.SetChecked(g, t, false)
        assert(not NS.Tasks.IsChecked(g, t) and NS.Tasks.IsChecked({ id = 'none' }, t) == false, 'tick not removed')
        -- Macro codes in guide texts become the macro's name in quotes of the language
        local fake = { macros = { { key = 'M06', name = { de = 'Fallen', en = 'Traps' } } },
          levels = { { notes = { de = 'Nimm M06, nicht M99.', en = 'Use M06.' } } } }
        NS.Guides.ResolveMacroRefs(fake)
        assert(fake.levels[1].notes.de == 'Nimm „Fallen“, nicht M99.' and fake.levels[1].notes.en == 'Use “Traps”.',
          'macro code not resolved: ' .. fake.levels[1].notes.de)
        local function codes(x, depth)
          for k, v in pairs(x) do
            local code = type(v) == 'string' and k ~= 'key' and k ~= 'replaces' and v:find('%f[%w]M%d%d%f[%W]')
            if code then return v end
            if type(v) == 'table' and depth < 10 then local f = codes(v, depth + 1) if f then return f end end
          end
        end
        for _, bg in ipairs(NS.Guides.builtin) do
          local left = codes(bg, 1)
          assert(not left, 'macro code left in ' .. bg.id .. ': ' .. tostring(left))
        end
        -- Macros tab: the replacement updates the existing macro; macros for later levels are grey
        local m6, m8
        for _, m in ipairs(g.macros) do if m.key == 'M06' then m6 = m elseif m.key == 'M08' then m8 = m end end
        local macros = {}
        for i, m in ipairs(MOCK.macros) do macros[i] = m end
        wipe(MOCK.macros); MentorForeverCharDB.guideMacros = {}
        NS.Game.EnsureMacro(m6, g)
        local function row(m)
          for _, x in ipairs(NS.Window.Entries('macros')) do
            if x.title == NS.Game.MacroName(m) and x.detail:find(L.MACRO_FROM_LEVEL:format(m.level), 1, true)
              and (not m.replaces or x.detail:find(L.MACRO_REPLACES:match('^[^%%]*'), 1, true)) then return x end
          end
        end
        local level = MOCK.level
        MOCK.level = m8.level
        local r8 = row(m8)
        assert(r8 and r8.action and r8.action[1] == L.MACRO_UPDATE, 'replacement offers "Create" instead of "Update"')
        MOCK.level = m8.level - 1
        r8 = row(m8)
        assert(r8.frame == 'gesperrt', 'macro for a later level not grey: ' .. tostring(r8.frame))
        MOCK.level = level
        wipe(MOCK.macros)
        for i, m in ipairs(macros) do MOCK.macros[i] = m end
        MentorForeverCharDB.guideMacros = {}
        -- Pets tab: no family twice, one stable master in the singular
        local H = NS.Modules.Get('hunter')
        local list = H.Stables.List
        H.Stables.List = function() return { {} } end
        MOCK.petLevel, MOCK.petFamily = 12, 'Testlehrer'
        local text = {}
        for _, x in ipairs(NS.Window.Entries('pets')) do
          text[#text + 1] = (x.title or '') .. '|' .. (x.detail or '')
        end
        text = table.concat(text, '\n')
        assert(text:find(L.STABLE_KNOWN_ONE, 1, true), 'one stable master not in the singular')
        assert(text:find('Testlehrer · ' .. L.PETS_LEVEL:format(12) .. '|', 1, true), 'family shown twice')
        H.Stables.List, MOCK.petFamily = list, nil
        -- Character frame: no recommendation for a slot whose worn item is better
        local P = NS.Playstyle
        local ps = { gear = { { level = 10, items = { { item = 4362, slot = 'RANGED' } } } } }
        local better = function(worn, rec) return worn == 999 and rec == 4362 end
        assert(#P.SlotEntries(ps, 13, 18) == 1, 'test gear not found')
        local none = function() return 'missing' end
        assert(P.SlotMark(ps, 13, 18, 999, none, better) == 'better', 'worse item recommended over a better one')
        assert(P.SlotMark(ps, 13, 18, 998, none, better) == 'missing', 'recommendation lost')
        assert(P.SlotMark(ps, 13, 18, 4362, none, better) == 'bis', 'worn recommendation not marked')
        assert(P.WornIsBetter({ { item = { item = 4362 } } }, 999, better) == true
          and P.WornIsBetter({ { item = { item = 4362 } } }, 999, function() return nil end) == false
          and P.WornIsBetter({}, 999, better) == false, 'WornIsBetter wrong')
        -- Window: all tabs in one font, header stamp on its own line when too long
        MentorForeverFrame:SetWidth(900)
        NS.Window.Refresh(true)
        local fonts = {}
        for _, b in pairs(MentorForeverFrame.tabs) do if b:IsShown() then fonts[b._font or 'none'] = true end end
        local n = 0
        for _ in pairs(fonts) do n = n + 1 end
        assert(n == 1, 'tabs in different fonts')
        MentorForeverFrame:SetWidth(300)
        NS.Window.Refresh(true)
        n, fonts = 0, {}
        for _, b in pairs(MentorForeverFrame.tabs) do if b:IsShown() then fonts[b._font or 'none'] = true end end
        for _ in pairs(fonts) do n = n + 1 end
        assert(n == 1, 'tabs in different fonts in a narrow window')
        -- Header: a narrow header puts the stamp on a second line, and the tabs move down with it
        local sub = MentorForeverFrame.sub
        local getWidth = sub.GetWidth
        local function tabTop()
          local b = MentorForeverFrame.tabs.now
          local points = rawget(b, '_points')
          local p = points and points[1]
          return p and p[#p]
        end
        sub.GetWidth = function() return 2000 end
        NS.Window.Refresh(true)
        local oneLine, top1 = sub:GetText(), tabTop()
        sub.GetWidth = function() return 60 end
        NS.Window.Refresh(true)
        local twoLines, top2 = sub:GetText(), tabTop()
        sub.GetWidth = getWidth
        assert(not oneLine:find('\n', 1, true) and twoLines:find('\n', 1, true), 'stamp not moved to a second line')
        assert(top1 == -54 and (top2 == nil or top2 < top1), 'tabs not below the header: '
          .. tostring(top1) .. ' / ' .. tostring(top2))
        MentorForeverFrame:SetWidth(440)
        NS.Window.Refresh(true)
      end)
      step('Fixes 1.10.2', function()
        local L, g = NS.L, NS.activeGuide
        local H = NS.Modules.Get('hunter')
        -- Ammo and quivers: names from the lists until the game has loaded the item (play test: "Item 3030")
        local getName = C_Item.GetItemNameByID
        C_Item.GetItemNameByID = function() return nil end
        assert(H.PetCare.ItemName(3030) == 'Schneidenpfeil' and H.PetCare.ItemName(11362) == 'Mittlerer Köcher',
          'no fallback name: ' .. tostring(H.PetCare.ItemName(3030)))
        assert(H.PetCare.ItemName(987650) == L.SWITCH_ITEM_ID:format(987650), 'unknown item without its ID')
        MOCK.items[2504] = { name = 'Bogen', icon = 135490, class = 2, sub = 2 }
        MOCK.inventory = { [18] = 2504, [0] = 2515, [21] = 2101 }
        MOCK.containers = { [1] = { size = 6 } }
        MOCK.ammoCount = 1153
        local text = {}
        for _, x in ipairs(NS.Window.Entries('pets')) do
          text[#text + 1] = (x.title or '') .. ' ' .. (x.detail or '')
        end
        text = table.concat(text, '\n')
        C_Item.GetItemNameByID = getName
        MOCK.inventory, MOCK.containers, MOCK.ammoCount = {}, {}, nil
        assert(text:find('Schneidenpfeil', 1, true) and text:find('Mittlerer Köcher', 1, true)
          and not text:find(L.SWITCH_ITEM_ID:format(3030), 1, true), 'pets tab shows item IDs: ' .. text)
        -- Every listed ammo and quiver has a name in all six languages
        for id, n in pairs(H.Ammo.NAMES) do
          for _, code in ipairs({ 'de', 'en', 'fr', 'es', 'pt', 'ru' }) do
            assert(type(n[code]) == 'string' and n[code] ~= '', 'ammo name missing: ' .. id .. ' ' .. code)
          end
        end
        for _, list in pairs(H.Ammo.LIST) do
          for _, e in ipairs(list) do assert(H.Ammo.NAMES[e.item], 'no name for ammo ' .. e.item) end
        end
        for _, list in pairs(H.Ammo.BAGS) do
          for _, e in ipairs(list) do assert(H.Ammo.NAMES[e.item], 'no name for bag ' .. e.item) end
        end
        -- Tabs: the selected tab uses the normal font in white, not the (smaller) highlight font
        NS.Window.Refresh(true)
        for t, b in pairs(MentorForeverFrame.tabs) do
          local hf = rawget(b, '_hfont')
          assert(hf and hf._base == rawget(b, '_font') and hf._color and hf._color[1] == 1 and hf._color[3] == 1,
            'tab ' .. t .. ': highlight font is not the normal font in white')
        end
        -- Macros: later macros are grey; a replacement whose macro does not exist yet says so next to "Create"
        local m6, m8
        for _, m in ipairs(g.macros) do if m.key == 'M06' then m6 = m elseif m.key == 'M08' then m8 = m end end
        local macros = {}
        for i, m in ipairs(MOCK.macros) do macros[i] = m end
        wipe(MOCK.macros); MentorForeverCharDB.guideMacros = {}
        local function row(m)
          for _, x in ipairs(NS.Window.Entries('macros')) do
            if x.title == NS.Game.MacroName(m) and x.detail:find(L.MACRO_FROM_LEVEL:format(m.level), 1, true) then
              return x
            end
          end
        end
        local level = MOCK.level
        MOCK.level = m8.level - 1
        local r8 = row(m8)
        assert(r8.dim == true and r8.action[1] == L.MACRO_CREATE
          and r8.detail:find(L.MACRO_REPLACES_MISSING:format(NS.Game.MacroName(m6)), 1, true),
          'replacement without its macro: ' .. tostring(r8.detail))
        MOCK.level = m8.level
        r8 = row(m8)
        assert(not r8.dim, 'macro for the current level greyed')
        NS.Game.EnsureMacro(m6, g)
        r8 = row(m8)
        assert(r8.action[1] == L.MACRO_UPDATE and r8.detail:find(L.MACRO_REPLACES:format(NS.Game.MacroName(m6)), 1,
          true) and not r8.detail:find(L.MACRO_REPLACES_MISSING:format(NS.Game.MacroName(m6)), 1, true),
          'replacement of an existing macro')
        -- The grey row is drawn grey: icon desaturated, text grey
        MOCK.level = m8.level - 1
        MentorForeverFrame.tabs.macros:Click(); MOCK.runTimers(); NS.Window.Refresh(true)
        local grey = false
        for _, f in ipairs(MOCK.textures) do if rawget(f, '_desat') == true then grey = true end end
        assert(grey, 'no grey icon in the macros tab')
        MentorForeverFrame.tabs.now:Click(); MOCK.runTimers()
        MOCK.level = level
        wipe(MOCK.macros)
        for i, m in ipairs(macros) do MOCK.macros[i] = m end
        MentorForeverCharDB.guideMacros = {}
        -- "M02 (Melee)" with the macro's own name in brackets names it once
        local fake = { macros = { { key = 'M02', name = { de = 'Nahkampf' } } },
          levels = { { notes = { de = 'M02 (Nahkampf) darf raus, M02 (Taste 2) auch.' } } } }
        NS.Guides.ResolveMacroRefs(fake)
        assert(fake.levels[1].notes.de == '„Nahkampf“ darf raus, „Nahkampf“ (Taste 2) auch.',
          'macro name twice: ' .. fake.levels[1].notes.de)
      end)
      step('Fixes 1.10.3', function()
        local L, P, Game, g = NS.L, NS.Playstyle, NS.Game, NS.activeGuide
        -- A slot whose worn item is at least as good counts as covered (play test: 0/2 with a better bow)
        local gun = { item = 4362, slot = 'RANGED', how = 'craft', note = { de = 'Ingenieurskunst (50)' } }
        local boots = { item = 252425, slot = 'FEET', how = 'craft' }
        local grp = { level = 5, title = { de = 'Leveln' }, items = { gun, boots } }
        local none = function() return false end
        local worn = { [18] = 999, [8] = 997 }
        local equipped = function(slot) return worn[slot] end
        local ilvl = { [999] = 20, [4362] = 12, [997] = 5, [252425] = 10 }
        local atLeast = function(a, b) return ilvl[a] >= ilvl[b] end
        assert(P.WornBetterFor(gun, equipped, atLeast) == 999 and P.WornBetterFor(boots, equipped, atLeast) == nil,
          'WornBetterFor wrong')
        assert(P.WornBetterFor(gun, equipped, nil) == nil and P.WornBetterFor(gun, function() return 4362 end,
          atLeast) == nil, 'WornBetterFor without comparison or with the recommendation itself')
        local better = function(it) return P.WornBetterFor(it, equipped, atLeast) end
        local st, id = P.ItemState(gun, none, better)
        assert(st == 'better' and id == 999, 'ItemState: ' .. tostring(st))
        assert(P.ItemState(gun, none) == 'missing', 'ItemState without better changed')
        local have, total = P.GroupSummary(grp, none, better)
        assert(have == 1 and total == 2, 'summary ' .. have .. '/' .. total)
        assert(P.GroupSummary(grp, none) == 0, 'summary without better changed')
        local ps = { gear = { grp } }
        assert(P.SlotMark(ps, 13, 18, 999, none, atLeast) == 'better'
          and P.SlotMark(ps, 13, 8, 997, none, atLeast) == 'missing', 'slot marks')
        -- Playstyle tab: the same count, "already better" row, crafted items not read as a requirement
        local keep, eq, lvl = g.playstyle, Game.EquippedItem, Game.ItemLevel
        g.playstyle, Game.EquippedItem, Game.ItemLevel = ps, equipped, function(i) return ilvl[i] end
        local text = {}
        for _, x in ipairs(NS.Window.Entries('playstyle')) do
          text[#text + 1] = (x.header or '') .. '|' .. (x.title or '') .. '|' .. (x.detail or '') .. '|'
            .. tostring(x.frame)
        end
        g.playstyle, Game.EquippedItem, Game.ItemLevel = keep, eq, lvl
        text = table.concat(text, '\n')
        assert(text:find(L.PLAYSTYLE_GEAR:format('Leveln', 1, 2), 1, true), 'tab summary not 1/2')
        assert(text:find(L.GEAR_STATE_BETTER .. ': ', 1, true), 'no "already better" line')
        local _, crafts = text:gsub(L.GEAR_CRAFT_BUY:gsub('%p', '%%%0'), '')
        assert(crafts == 1, 'craft hint ' .. crafts .. 'x, expected only on the missing boots')
        local keys = { 'GEAR_STATE_BETTER', 'GEAR_CRAFT_BUY', 'GEAR_TOOLTIP_BETTER', 'GEAR_TOOLTIP_RECOMMENDED' }
        for _, k in ipairs(keys) do
          assert(L[k] ~= k, 'text missing: ' .. k)
        end
      end)
      step('Minimap', function()
        MentorForeverMinimapButton:Click('LeftButton'); MentorForeverMinimapButton:Click('RightButton')
      end)
      step('Module interface: hunter module', function()
        local M = NS.Modules
        local h = M.Get('hunter')
        assert(h and h.api == 1 and h.version == NS.VERSION, 'hunter module not registered with its TOC version')
        assert(M.Tab('tame') and #M.settings >= 2 and #WorldMapFrame.dataProviders == 1, 'hunter hooks missing')
        assert(M.Storage('hunter') == MentorForeverDB.modules.hunter, 'storage area not in MentorForeverDB.modules')
        assert(M.CharStorage('hunter') == MentorForeverCharDB.modules.hunter, 'character storage area missing')
        assert(M.Summary():find('hunter ' .. NS.VERSION, 1, true), 'debug summary: ' .. M.Summary())
        NS.Settings.Refresh()
        local box
        for _, f in ipairs(MOCK.frames) do
          local label = rawget(f, 'text')
          if type(label) == 'table' and label.GetText and label:GetText() == NS.L.SETTINGS_MAP_TAMING then box = f end
        end
        assert(box and box._shown and box:GetChecked() == true, 'module setting not in the options')
      end)
      step('Module interface: other modules', function()
        local M = NS.Modules
        local n = #MOCK.printed
        local ok, why = NS.RegisterModule({ name = 'future', api = M.API + 1 })
        assert(ok == false and why == 'api' and #MOCK.printed == n + 1, 'module for a newer interface not refused')
        assert(not M.Get('future'), 'refused module is registered')
        assert(NS.RegisterModule({ api = 1 }) == false, 'module without a name accepted')
        local ran, hooked = false, 0
        assert(NS.RegisterModule({ name = 'test', api = 1,
          tabs = { { key = 'testtab', text = 'WINDOW_TAB_TIPS',
            build = function(out) out[1] = { detail = 'hi' } end } },
          commands = { { words = { 'testcmd' }, run = function() ran = true end } },
          trainerWindow = function()
            hooked = hooked + 1
            error('a broken module must not stop the window')
          end,
        }) == true, 'test module refused')
        assert(NS.Window.Entries('testtab')[1].detail == 'hi', 'module tab not built')
        SlashCmdList.MENTORFOREVER('testcmd')
        assert(ran, 'module command not run')
        M.TrainerWindow()
        assert(hooked == 1, 'trainer window hook not called')
        NS.Window.Show('testtab'); MOCK.runTimers()
        local b = MentorForeverFrame.tabs.testtab
        assert(b and b:IsShown(), 'module tab button missing')
        NS.Window.Show('now')
        -- A saved tab of a module that is not loaded falls back to "now".
        NS.Window.Show('notloaded'); MOCK.runTimers()
        assert(NS.Window.tab == 'now' and #NS.Window.Entries('notloaded') == 0, 'unknown tab not handled')
      end)
      step('Class quests tab (1.5.0)', function()
        local CQ, L = NS.ClassQuests, NS.L
        assert(NS.Modules.Tab('quests') and NS.Modules.Get('classquests'), 'class quest tab not registered')
        -- Pure logic: a started later step means the breadcrumb before it lies behind the player.
        local chain = { key = 'x', class = 'HUNTER', level = 10, steps = { { quests = { 1, 2 } }, { quest = 3 },
          { quest = 4 } } }
        local function log(done, on, complete)
          return { done = function(id) return done[id] == true end, on = function(id) return on[id] == true end,
            complete = function(id) return complete[id] == true end }
        end
        local s, n = CQ.Progress(chain, log({}, {}, {}))
        assert(s[1] == 'open' and n == 1, 'fresh chain: first step next')
        s, n = CQ.Progress(chain, log({}, { [3] = true }, {}))
        assert(s[1] == 'done' and s[2] == 'active' and n == 2, 'breadcrumb before an active step counts as done')
        s, n = CQ.Progress(chain, log({ [2] = true }, { [3] = true }, { [3] = true }))
        assert(s[1] == 'done' and s[2] == 'turnin' and n == 2, 'finished objectives: turn in')
        s, n = CQ.Progress(chain, log({ [1] = true, [3] = true, [4] = true }, {}, {}))
        assert(n == nil and CQ.Status(chain, n, 5) == 'done', 'all steps done')
        assert(CQ.Status(chain, 1, 9) == 'later' and CQ.Status(chain, 1, 10) == 'now', 'level check')
        assert(CQ.Status({ closed = {}, level = 1 }, 1, 60) == 'closed', 'closed chain')
        local list = CQ.ForPlayer({ { key = 'b', class = 'HUNTER', level = 50, steps = { {} } },
          { key = 'a', class = 'HUNTER', level = 10, races = { 'DWARF' }, steps = { {} } },
          { key = 'c', class = 'HUNTER', level = 10, races = { 'ORC' }, steps = { {} } },
          { key = 'd', class = 'MAGE', level = 1, steps = { {} } }, 'broken' }, 'HUNTER', 'DWARF')
        assert(#list == 2 and list[1].key == 'a' and list[2].key == 'b', 'filter by class and race, sort by level')
        -- In the window: dwarf hunter, level 13, quest log mocked
        local saved = {}
        for k, v in pairs(C_QuestLog) do saved[k] = v end
        local done, on, complete = {}, {}, {}
        local mocked = { IsQuestFlaggedCompleted = function(id) return done[id] == true end,
          IsOnQuest = function(id) return on[id] == true end, IsComplete = function(id) return complete[id] == true end,
          GetTitleForQuestID = function(id) return id == 6064 and 'Das Wildtier zähmen' or nil end,
          RequestLoadQuestByID = function() end }
        for k, v in pairs(mocked) do C_QuestLog[k] = v end
        MOCK.level = 13
        assert(CQ.Visible(), 'tab hidden for hunters')
        local function find(entries, pred)
          for i, e in ipairs(entries) do if pred(e) then return e, i end end
        end
        local entries = NS.Window.Entries('quests')
        assert(entries[1].title == L.CLASSQUEST_TITLE, 'intro row missing')
        local head = L.CLASSQUEST_HEADER:format(10, 'Das Wildtier zähmen')
        local _, hi = find(entries, function(e) return e.header == head end)
        assert(hi, 'taming chain header missing (title from the game)')
        local path = entries[hi + 1]
        -- Name not in the game's cache: the English name, marked as such on a German client
        assert(path.frame == 'naechster-schritt' and path.action
          and path.title == L.CLASSQUEST_NAME_EN:format("The Hunter's Path") and path.title ~= "The Hunter's Path",
          'first step not marked as next, without waypoint or English name not marked')
        MOCK.waypoint = nil
        local printed = #MOCK.printed
        path.action[2]()
        assert(MOCK.waypoint and MOCK.waypoint.uiMapID == 1426, 'waypoint not set to the trainer in Dun Morogh')
        local said = table.concat(MOCK.printed, '\n', printed + 1)
        assert(said:find(L.GOTO_TARGET:match('^[^%%]*'), 1, true), 'no destination line in chat: ' .. said)
        local rune = L.CLASSQUEST_HEADER:format(1, L.CLASSQUEST_NAME_EN:format('Etched Rune'))
        assert(find(entries, function(e) return e.header == rune end), 'level 1 class quest missing')
        assert(not find(entries, function(e) return e.header and e.header:find("Etched Tablet", 1, true) end),
          'quest of another race shown')
        local function has(text)
          return find(entries, function(e) return e.detail and e.detail:find(text, 1, true) end)
        end
        assert(has(L.CLASSQUEST_FROM_LEVEL:format(50)), 'level 50 chain not marked as later')
        assert(has(L.CLASSQUEST_CLOSED:format('2026-12-02')), 'epic bow not marked as closed')
        -- Chains for later (or closed) are folded to one row; "Show" unfolds them for this session
        local later, li = find(entries, function(e) return e.detail
          and e.detail:find(L.CLASSQUEST_FROM_LEVEL:format(50), 1, true) end)
        assert(later.frame == 'gesperrt' and later.action and later.action[1] == L.CLASSQUEST_SHOW_STEPS
          and later.detail:find(L.CLASSQUEST_STEP_COUNT:match('^[^%%]*'), 1, true), 'later chain not folded')
        local before = #entries
        local nextHeader = entries[li + 1] and entries[li + 1].header
        assert(nextHeader, 'folded chain shows its steps')
        later.action[2]()
        entries = NS.Window.Entries('quests')
        assert(#entries > before, 'unfolding shows no steps')
        later = find(entries, function(e) return e.action and e.action[1] == L.CLASSQUEST_HIDE_STEPS end)
        assert(later, 'unfolded chain has no hide button')
        later.action[2]()
        entries = NS.Window.Entries('quests')
        assert(#entries == before and not next(NS.ClassQuests.unfolded), 'folding again does not work')
        -- On the first taming quest: the breadcrumb counts as done, the beast is the task
        on[6064] = true
        entries = NS.Window.Entries('quests')
        _, hi = find(entries, function(e) return e.header == head end)
        assert(entries[hi + 1].frame == 'gelernt' and entries[hi + 2].frame == 'naechster-schritt', 'progress wrong')
        assert(entries[hi + 2].detail:find(L.CLASSQUEST_TAME:format('Large Crag Boar'), 1, true), 'tame task missing')
        complete[6064] = true
        entries = NS.Window.Entries('quests')
        assert(entries[hi + 2].detail:find(L.CLASSQUEST_TURNIN:format('Grif Wildheart'), 1, true), 'turn-in missing')
        -- Whole chain done: one row under "Completed"
        on[6064], complete[6064] = nil, nil
        for _, id in ipairs({ 3108, 6064, 6084, 6085, 6086 }) do done[id] = true end
        entries = NS.Window.Entries('quests')
        assert(find(entries, function(e) return e.header == L.CLASSQUEST_FINISHED end)
          and not find(entries, function(e) return e.header == head end), 'finished chain not moved down')
        -- Skyborne: own chain on Zephras Isle
        MOCK.race = 'Skyborne'
        entries = NS.Window.Entries('quests')
        local sky = find(entries, function(e) return e.action and e.detail
          and e.detail:find(L.CLASSQUEST_ACCEPT:format('Elayaa Easewind'), 1, true) end)
        assert(sky, 'skyborne taming chain missing')
        sky.action[2]()
        -- From Dun Morogh this is a route: the marker shows the next step, the target stays Zephras Isle
        assert(MOCK.waypoint and NS.Travel.active and NS.Travel.active.map == 2521,
          'skyborne waypoint not on Zephras Isle')
        NS.Travel.Stop()
        MOCK.race = nil
        SlashCmdList.MENTORFOREVER('quests'); MOCK.runTimers()
        assert(NS.Window.tab == 'quests', '/mentor quests does not open the tab')
        assert(MentorForeverFrame.tabs.quests and MentorForeverFrame.tabs.quests:IsShown(), 'tab button missing')
        MOCK.class = 'WARRIOR'
        assert(not CQ.Visible(), 'quest tab visible for a class without quests')
        NS.Window.Refresh(true)
        assert(NS.Window.tab == 'now', 'hidden tab stays open')
        MOCK.class = 'HUNTER'
        wipe(C_QuestLog)
        for k, v in pairs(saved) do C_QuestLog[k] = v end
        NS.Window.Show('now')
      end)
      step('Export in one language', function()
        local g = NS.activeGuide
        local all, one = NS.Format.Export(g), NS.Format.Export(g, 'en')
        assert(#one * 2 < #all, ('one language not much shorter: %d of %d'):format(#one, #all))
        local back, rep = NS.Format.Parse(one)
        assert(back and #rep.errors == 0, 'one-language export is not a valid import text')
        assert(back.title.en == NS.Util.Text(g.title, 'en') and back.title.de == nil, 'title not in English only')
        NS.Settings.Export(g)
        local box, opt = MentorForeverCopyFrame.box, MentorForeverCopyFrame.option
        assert(opt._shown and opt:GetChecked() == true and box:GetText() == NS.Format.Export(g, 'de'),
          'export does not start with "only my language" (German client)')
        opt:SetChecked(false); opt._scripts.OnClick(opt)
        assert(box:GetText() == all and MentorForeverDB.exportAllLanguages == true, 'unticking does not export all')
        NS.Settings.Export(g)
        assert(opt:GetChecked() == false, 'choice not remembered')
        opt:SetChecked(true); opt._scripts.OnClick(opt)
        assert(MentorForeverDB.exportAllLanguages == nil, 'choice not reset')
        NS.Widgets.ShowCopy('x', 'y')
        assert(not opt._shown, 'option shown on a plain copy window')
      end)
      step('Open import and copy windows follow a language change', function()
        local g = NS.activeGuide
        NS.Settings.Export(g)
        NS.Import.Open('kein Guide')
        MentorForeverImportFrame.check:Click()
        local copyHint, importTitle = MentorForeverCopyFrame.hint:GetText(), MentorForeverImportFrame.title:GetText()
        local result = MentorForeverImportFrame.result:GetText()
        NS.SetLanguage('enUS')
        assert(MentorForeverCopyFrame.box:GetText() == NS.Format.Export(g, 'en'),
          'open export stays in the old language')
        assert(MentorForeverCopyFrame.hint:GetText() ~= copyHint, 'copy window hint stays in the old language')
        assert(MentorForeverImportFrame.title:GetText() ~= importTitle, 'import window title stays in the old language')
        assert(MentorForeverImportFrame.result:GetText() ~= result, 'check result stays in the old language')
        NS.SetLanguage('auto')
        assert(MentorForeverImportFrame.title:GetText() == importTitle, 'import window not back in German')
        MentorForeverCopyFrame:Hide(); MentorForeverImportFrame:Hide()
      end)
      step('AddOn menu at the minimap and square minimaps', function()
        local c = MOCK.compartment
        assert(c and c.text == 'Mentor Forever' and type(c.icon) == 'string', 'no entry in the AddOn menu')
        local shown = NS.Window.IsShown()
        c.func(nil, { buttonName = 'LeftButton' })
        assert(NS.Window.IsShown() ~= shown, 'left click does not toggle the window')
        c.func(nil, { buttonName = 'LeftButton' })
        c.func(nil, { buttonName = 'RightButton' })
        c.funcOnEnter(MentorForeverMinimapButton)
        assert(not table.concat(MOCK.tooltip, '\n'):find(NS.L.MINIMAP_DRAG, 1, true), 'menu tooltip mentions dragging')
        c.funcOnLeave()
        local O = NS.Minimap.Offset
        local x, y = O(0, 140, 140, 'ROUND')
        assert(math.abs(x - 76) < 1e-9 and math.abs(y) < 1e-9, 'round: wrong place')
        x, y = O(45, 140, 140, 'ROUND')
        assert(math.abs(x - 76 * math.cos(math.rad(45))) < 1e-9, 'round: not on the circle')
        x, y = O(45, 140, 140, 'SQUARE')
        assert(math.abs(x - 76) < 1e-9 and math.abs(y - 76) < 1e-9, 'square: not in the corner')
        x, y = O(225, 140, 140, 'CORNER-TOPLEFT')
        assert(math.abs(x + 76) < 1e-9 and math.abs(y + 76) < 1e-9, 'square quarter of a corner minimap')
        x, y = O(135, 140, 140, 'CORNER-TOPLEFT')
        assert(math.abs(x + 76 * math.cos(math.rad(45))) < 1e-9, 'round quarter of a corner minimap')
        rawset(_G, 'GetMinimapShape', function() return 'SQUARE' end)
        NS.Minimap.Update()
        rawset(_G, 'GetMinimapShape', nil)
      end)
      step('Missing class module', function()
        local g = NS.activeGuide
        NS.activeGuide, NS.moduleMissing = nil, 'MentorForever_Hunter'
        local e = NS.Window.Entries('now')[1]
        assert(e.detail:find('MentorForever_Hunter', 1, true), 'no hint for the missing module: ' .. e.detail)
        NS.activeGuide, NS.moduleMissing = g, nil
      end)
      return table.concat(errors, '\n'), #MOCK.printed
    end""")
    example = lua.eval("function() local t = NS.Prompt.Text('de') "
                       "return t:sub((t:find('!MENTOR1!', t:find('BEISPIEL'), true))) end")()
    errs, printed = steps(example)
    check(errs == "", "smoke test without errors:\n" + errs)
    check_globals([str(k) for k in lua.globals().GLOBAL_WRITES.keys()])
    print("  %d files loaded, %d chat messages" % (loaded, printed))
    if os.environ.get("MENTOR_CHAT"):
        for m in lua.globals().MOCK.printed.values():
            print("    | " + str(m))


# Global names the game requires: saved variables (TOC), slash commands, the table for the class modules,
# the data module, the map pin mixin (XML) and named frames. All with the prefix.
GLOBALS_ALLOWED = {"MentorForever", "MentorForeverDB", "MentorForeverCharDB", "MentorForever_Data",
                   "SLASH_MENTORFOREVER1", "SLASH_MENTORFOREVER2", "MentorForeverTamingPinMixin"}


def check_globals(written):
    """No needless global variables: everything the addon creates globally in the smoke test is in
    GLOBALS_ALLOWED or is a named frame with the prefix MentorForever."""
    print("Global names")
    extra = sorted(n for n in written if n not in GLOBALS_ALLOWED and not re.match(r"^MentorForever[A-Z]\w*$", n))
    check(not extra, "needless global variables: " + ", ".join(extra))
    print("  %d global names created, all allowed" % len(written) if not extra else "")


# Deprecated or removed game functions. Source: Ketho's WoW API extension (annotations, Blizzard_Deprecated)
# and the game documentation of the Forever client (Blizzard_APIDocumentationGenerated, branch "forever").
# Replacements: C_SpellBook.IsSpellKnown / IsSpellInSpellBook, C_Spell.*, C_AddOns.*, Settings.*,
# C_CurrencyInfo.GetCoinTextureString, Frame:SetResizeBounds.
DEPRECATED = ["IsSpellKnown", "IsPlayerSpell", "IsSpellKnownOrOverridesKnown", "GetSpellInfo", "GetSpellTexture",
              "GetSpellSubtext", "GetSpellCooldown", "GetSpellCharges", "GetSpellLink", "IsAddOnLoaded", "LoadAddOn",
              "GetAddOnMetadata", "GetAddOnInfo", "GetNumAddOns", "EnableAddOn", "DisableAddOn",
              "InterfaceOptions_AddCategory", "InterfaceOptionsFrame_OpenToCategory", "GetCoinTextureString",
              "GetCoinText", "GetItemInfo", "GetItemIcon", "GetItemCount", "UnitAura", "UnitBuff", "UnitDebuff",
              "SetMinResize", "SetMaxResize", "SendChatMessage", "message", "getn", "foreach", "foreachi"]


def strip_lua(code):
    """Roughly removes comments and strings so only code is checked."""
    code = re.sub(r"--\[(=*)\[.*?\]\1\]", " ", code, flags=re.S)
    code = re.sub(r"\[(=*)\[.*?\]\1\]", '""', code, flags=re.S)
    code = re.sub(r'"(?:\\.|[^"\\\n])*"', '""', code)
    code = re.sub(r"'(?:\\.|[^'\\\n])*'", "''", code)
    return re.sub(r"--[^\n]*", " ", code)


def test_deprecated():
    """No deprecated code: none of the functions in DEPRECATED, neither global nor as a method (a:SetMinResize).
    The replacement in a C_ table (C_AddOns.LoadAddOn) is allowed."""
    print("Deprecated game functions")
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
    check(not hits, "deprecated game functions: " + "; ".join(hits))


def test_pkgmeta():
    """Every module folder under addon/ must be listed in .pkgmeta under move-folders, otherwise the
    BigWigs packager does not ship it as its own addon folder."""
    text = (ROOT / ".pkgmeta").read_text(encoding="utf-8")
    block = text.split("move-folders:", 1)[1] if "move-folders:" in text else ""
    block = re.split(r"\n\S", block, maxsplit=1)[0]
    moved = dict(re.findall(r"^\s+MentorForever/addon/(\S+):\s*(\S+)\s*$", block, flags=re.M))
    folders = sorted(p.name for p in (ROOT / "addon").iterdir() if p.is_dir() and (p / (p.name + ".toc")).exists())
    check(len(folders) >= 3, ".pkgmeta: no module folders found under addon/")
    for name in folders:
        check(moved.get(name) == name, ".pkgmeta: move-folders is missing addon/%s" % name)
    for name in moved:
        check(name in folders, ".pkgmeta: move-folders names addon/%s, that folder does not exist" % name)


def test_toc_icons():
    """Every TOC has an IconTexture pointing to an existing file, otherwise the AddOn list shows a question mark."""
    for toc in sorted((ROOT / "addon").glob("*/*.toc")):
        m = re.search(r"^## IconTexture:\s*(\S+)\s*$", toc.read_text(encoding="utf-8"), flags=re.M)
        check(m is not None, "%s: ## IconTexture missing" % toc.name)
        if m:
            rel = m.group(1).replace("\\", "/")
            path = ROOT / "addon" / rel.split("Interface/AddOns/", 1)[-1]
            check(rel.startswith("Interface/AddOns/") and path.exists(), "%s: icon file missing (%s)" % (toc.name, rel))


def test_hunter_languages():
    """Every text in the hunter guide is in all six languages (playtest: the English client showed German notes)."""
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
    check(not missing, "hunter guide: texts without all languages: %s" % "; ".join(missing[:5]))


def font_has(ch):
    """Can the game font draw this character? The Latin game font (FRIZQT__) covers Windows-1252; the Russian client
    brings Cyrillic. "►" (1.0.1) and "→" (1.10.1) showed as empty boxes in the game, both outside Windows-1252."""
    if ord(ch) < 0x80 or 0x400 <= ord(ch) <= 0x4FF:
        return True
    try:
        ch.encode("cp1252")
        return True
    except UnicodeEncodeError:
        return False


def test_game_font_glyphs():
    """1.10.2: every text the addon shows uses characters the game font has (no empty boxes)."""
    print("Characters in the game font")
    bad = []
    for p in sorted((ROOT / "addon").rglob("*.lua")):
        for no, line in enumerate(p.read_text(encoding="utf-8").split("\n"), 1):
            code = re.sub(r"^\s*--.*$", "", line)
            for ch in sorted({c for c in code if not font_has(c)}):
                bad.append("%s:%d %r" % (p.relative_to(ROOT), no, ch))
    check(not bad, "characters the game font does not have: %s" % "; ".join(bad[:8]))


def test_ammo_names():
    """1.10.2: the fallback names of ammo and quivers match the client data (tools/guides/items.json)."""
    print("Ammo and quiver names")
    items = json.loads((ROOT / "tools" / "guides" / "items.json").read_text(encoding="utf-8"))["items"]
    lua = LuaRuntime(unpack_returned_tuples=True)
    lua.execute("MentorForever = { L = {}, Util = {} }")
    text = (ROOT / "addon" / "MentorForever_Hunter" / "Ammo.lua").read_text(encoding="utf-8")
    ammo = lua.execute("local f = assert(loadstring((...))); local ns = {}; f('MentorForever_Hunter', ns); "
                       "return ns.Ammo", text)
    names = ammo.NAMES
    wrong = []
    for iid in names.keys():
        want = items.get(str(iid))
        got = {k: names[iid][k] for k in names[iid].keys()}
        if want != got:
            wrong.append(str(iid))
    check(not wrong, "ammo names differ from items.json: %s" % ", ".join(wrong))


def main():
    lua = new_runtime()
    core(lua)
    test_json(lua)
    test_format(lua)
    test_hunter(lua)
    test_talent_positions(lua)
    test_tasks(lua)
    test_prompt(lua)
    test_migrate(lua)
    test_editions(lua)
    test_archive(lua)
    test_switch(lua)
    test_playstyle(lua)
    test_shipped()
    test_pkgmeta()
    test_toc_icons()
    test_hunter_languages()
    test_game_font_glyphs()
    test_ammo_names()
    test_deprecated()
    smoke()
    import test_trainer  # trainer advisor (UI/TrainerAdvisor.lua)
    test_trainer.main_part(check)
    import test_guides  # class guides and Talents.lua (tools/guides)
    test_guides.main_part(check)
    import test_public  # no internal notes in the public repository
    test_public.main_part(check)
    print("Locales and data module")
    test_standalone("test_locales.py", ["-q"])
    test_standalone("test_data.py", [])
    import test_rules  # coding guidelines (docs/coding-guidelines.md)
    test_rules.main_part(check)
    import test_pr  # pull request template (.github/pull_request_template.md)
    test_pr.main_part(check)
    import test_release  # releases (rule V6): CHANGELOG, release notes, workflow
    test_release.main_part(check)
    print()
    if FAILS:
        print("%d of %d checks failed." % (len(FAILS), COUNT))
        sys.exit(1)
    print("All %d checks passed." % COUNT)


if __name__ == "__main__":
    main()
