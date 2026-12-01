#!/usr/bin/env python3
"""Prüft die eingebauten Klassen-Guides (addon/MentorForever_<Klasse>/Guide.lua) und Talents.lua.

Aufruf:  python3 tests/test_guides.py   (läuft auch in tests/run.py mit)
Voraussetzung: pip install lupa

Je Klassenmodul: meldet sich an, passt zur Klasse des Ordners, besteht die Import-Prüfung ohne Fehler und
Hinweise, übersteht Export und Import, jede Zauber-ID und jedes Talent stimmt mit tools/guides/gamedata.json
überein, und jedes Volk der Klasse bekommt eine brauchbare gefilterte Fassung. Für erzeugte Guides
(tools/guides/classes/<klasse>.py) muss die Datei genau dem entsprechen, was der Generator heute schreibt.
"""
import json
import pathlib
import sys

from lupa.lua51 import LuaRuntime

ROOT = pathlib.Path(__file__).resolve().parent.parent
ADDON = ROOT / "addon"
GUIDES = ROOT / "tools" / "guides"
sys.path.insert(0, str(GUIDES))

CORE = ["Core/Init.lua", "Core/Util.lua", "Core/Json.lua", "Core/Format.lua", "Core/LocaleDefaults.lua",
        "Core/Guides.lua", "Core/Tasks.lua"]


def runtime():
    lua = LuaRuntime(unpack_returned_tuples=True)
    lua.execute("""
      GetLocale = function() return "deDE" end
      unpack = unpack or table.unpack
      wipe = function(t) for k in pairs(t) do t[k] = nil end return t end
      strtrim = function(s) return (s:gsub("^%s+", ""):gsub("%s+$", "")) end
      NS = {}
    """)
    loader = lua.eval("""function(code, name, addon)
      local f, e = loadstring(code, name)
      if not f then return e end
      local ok, err = pcall(f, addon, NS)
      if not ok then return tostring(err) end
    end""")
    for f in CORE:
        p = ADDON / "MentorForever" / f
        if p.exists():
            err = loader(p.read_text(encoding="utf-8"), f, "MentorForever")
            if err:
                raise SystemExit("Kern lädt nicht: %s" % err)
    lua.execute("MentorForever = NS")
    return lua, loader


def class_modules():
    out = []
    for p in sorted(ADDON.glob("MentorForever_*")):
        if p.name == "MentorForever_Data" or not (p / "Guide.lua").exists():
            continue
        out.append(p)
    return out


def main_part(check):
    print("Klassen-Guides")
    game = json.loads((GUIDES / "gamedata.json").read_text(encoding="utf-8"))
    import build_guides
    tokens = {v: k for k, v in build_guides.MODULE.items()}
    for folder in class_modules():
        cls = tokens.get(folder.name[len("MentorForever_"):])
        lua, loader = runtime()
        err = loader((folder / "Guide.lua").read_text(encoding="utf-8"), "Guide.lua", folder.name)
        check(err is None, "%s lädt: %s" % (folder.name, err))
        n = lua.eval("function() return NS.Guides and #NS.Guides.builtin or 0 end")()
        check(n == 1, "%s: genau ein Guide angemeldet (%d)" % (folder.name, n))
        if n != 1:
            continue
        g = lua.eval("function() return NS.Guides.builtin[1] end")()
        check(g["class"] == cls, "%s: Klasse %s passt zum Ordner" % (folder.name, g["class"]))
        rep = lua.eval("""function(g) local r = NS.Format.Validate(g) local out = {}
          for _, e in ipairs(r.errors) do out[#out+1] = 'E ' .. e.code .. ':' .. table.concat((function() local a = {} for i, x in ipairs(e.args) do a[i] = tostring(x) end return a end)(), ',') end
          for _, e in ipairs(r.warnings) do out[#out+1] = 'W ' .. e.code .. ':' .. table.concat((function() local a = {} for i, x in ipairs(e.args) do a[i] = tostring(x) end return a end)(), ',') end
          return table.concat(out, ' | ') end""")(g)
        check(rep == "", "%s: Import-Prüfung ohne Fehler und Hinweise: %s" % (folder.name, rep))
        rt = lua.eval("""function(g) local s = NS.Format.Export(g) local g2 = NS.Format.Parse(s)
          return g2 ~= nil and NS.Json.Encode(g2) == NS.Json.Encode(g), #s end""")
        ok, size = rt(g)
        check(ok, "%s: übersteht Export und erneuten Import" % folder.name)

        # Abgleich mit den Spieldaten
        c = game["classes"][cls]
        spell_ids = {s["id"] for s in c["spells"]}
        bad = []
        for lv in g["trainer"].values():
            for it in lv["items"].values():
                for sid in (it["spells"] or {}).values() if it["spells"] else []:
                    if sid not in spell_ids:
                        bad.append(str(sid))
        check(not bad, "%s: alle Lehrer-Zauber-IDs aus den Spieldaten der Klasse: %s" % (folder.name, ", ".join(bad)))
        cells = {(t["tree"], t["row"], t["col"]): t for t in c["talents"]}
        bad = []
        for t in g["talents"].values():
            d = cells.get((t["tree"], t["row"], t["col"]))
            if not d or d["max"] != t["max"] or d["name"].get("en") != t["name"]["en"] or (t["spell"] and t["spell"] != d.get("spell")):
                bad.append(t["key"])
        check(not bad, "%s: Talente stimmen mit dem Forever-Baum überein: %s" % (folder.name, ", ".join(bad)))

        # Völker: gefilterte Fassung je Volk der Klasse
        for race in c["races"]:
            v = lua.eval("function(g, r) local v = NS.Guides.ForRace(g, r) return v, #v.trainer, #v.notes end")(g, race)
            check(v[1] >= 20 and v[2] >= 1, "%s: Fassung für %s hat Lehrerstufen (%d) und Notizen (%d)" % (folder.name, race, v[1], v[2]))

        # Erzeugte Guides: Datei entspricht dem Generator
        src = GUIDES / "classes" / (folder.name[len("MentorForever_"):].lower() + ".py")
        if src.exists():
            mod = build_guides.load_source(src.stem)
            built, _ = build_guides.build(mod, game)
            text = (folder / "Guide.lua").read_text(encoding="utf-8")
            body = text[text.index("MentorForever.RegisterGuide("):]
            check(body == "MentorForever.RegisterGuide(" + build_guides.to_lua(built) + ")\n",
                  "%s: Guide.lua ist aktuell (python3 tools/guides/build_guides.py)" % folder.name)
        print("  %s: %d Lehrerstufen, Import-Text %d Zeichen" % (folder.name, len(g["trainer"]), size))

    smoke(check, game)

    # Talents.lua für den Talent-Link-Import
    lua, loader = runtime()
    err = loader((ADDON / "MentorForever_Data" / "Talents.lua").read_text(encoding="utf-8"), "Talents.lua", "MentorForever_Data")
    check(err is None, "Talents.lua lädt: %s" % err)
    toc = (ADDON / "MentorForever_Data" / "MentorForever_Data.toc").read_text(encoding="utf-8")
    check("\nTalents.lua" in toc, "Talents.lua steht in der TOC des Datenmoduls")
    counts = lua.eval("""function() local out = {}
      for cls, trees in pairs(MentorForever_Data.Talents) do out[#out+1] = cls .. '=' .. #trees[1] .. '/' .. #trees[2] .. '/' .. #trees[3] end
      table.sort(out) return table.concat(out, ' ') end""")()
    want = []
    for cls, c in sorted(game["classes"].items()):
        n = [sum(1 for t in c["talents"] if t["tree"] == i) for i in (1, 2, 3)]
        want.append("%s=%d/%d/%d" % (cls, n[0], n[1], n[2]))
    check(counts == " ".join(want), "Talents.lua hat je Klasse alle Talente: %s" % counts)


CLIENT_RACE = {"HUMAN": "Human", "DWARF": "Dwarf", "NIGHTELF": "NightElf", "GNOME": "Gnome", "ORC": "Orc",
               "UNDEAD": "Scourge", "TAUREN": "Tauren", "TROLL": "Troll", "SKYBORNE": "Skyborne"}


def smoke(check, game):
    """Ganzes Addon im nachgebildeten Spiel, je erzeugtem Klassenmodul mit einer Figur jedes Volkes der Klasse."""
    import build_guides
    tokens = {v: k for k, v in build_guides.MODULE.items()}
    core_dir = ADDON / "MentorForever"
    toc = (core_dir / "MentorForever.toc").read_text(encoding="utf-8")
    files = [l.strip().replace("\\", "/") for l in toc.splitlines() if l.strip() and not l.startswith("#")]
    for folder in class_modules():
        src = GUIDES / "classes" / (folder.name[len("MentorForever_"):].lower() + ".py")
        if not src.exists():
            continue
        cls = tokens[folder.name[len("MentorForever_"):]]
        guide = (folder / "Guide.lua").read_text(encoding="utf-8")
        gid = build_guides.load_source(src.stem).GUIDE["id"]
        for race in game["classes"][cls]["races"]:
            lua = LuaRuntime(unpack_returned_tuples=True)
            lua.execute((ROOT / "tests" / "wow_mock.lua").read_text(encoding="utf-8"))
            lua.execute("NS = {}")
            lua.globals().MOCK["class"] = cls
            lua.globals().MOCK["race"] = CLIENT_RACE[race]
            loader = lua.eval("""function(code, name, addon, ns)
              local f, e = loadstring(code, name)
              if not f then return e end
              local ok, err = pcall(f, addon, ns)
              if not ok then return tostring(err) end
            end""")
            for f in files:
                p = core_dir / f
                if p.exists() and p.suffix != ".xml":
                    err = loader(p.read_text(encoding="utf-8"), f, "MentorForever", lua.globals().NS)
                    if err:
                        check(False, "Rauchtest %s: Laden %s: %s" % (cls, f, err))
            data_dir = ADDON / "MentorForever_Data"

            def load_module(name):
                if name == "MentorForever_Data":
                    dtoc = (data_dir / "MentorForever_Data.toc").read_text(encoding="utf-8")
                    for f in [l.strip() for l in dtoc.splitlines() if l.strip() and not l.startswith("#")]:
                        loader((data_dir / f).read_text(encoding="utf-8"), f, name, lua.eval("{}"))
                elif name == folder.name:
                    loader(guide, "Guide.lua", name, lua.eval("{}"))
                else:
                    return False
                return True
            lua.globals().MOCK.loadModule = load_module
            errs = lua.eval(r"""function(gid, race)
              local errors = {}
              local function step(name, f)
                local ok, e = pcall(f)
                if not ok then errors[#errors+1] = name .. ': ' .. tostring(e) end
              end
              step('Start', function() MOCK.fire('ADDON_LOADED', 'MentorForever'); MOCK.fire('PLAYER_LOGIN'); MOCK.runTimers() end)
              step('Guide aktiv', function() assert(NS.activeGuide and NS.activeGuide.id == gid, 'Guide nicht aktiv: ' .. tostring(NS.activeGuide and NS.activeGuide.id)) end)
              step('Volk gefiltert', function()
                for _, list in ipairs({ NS.activeGuide.notes or {}, NS.activeGuide.tips or {}, NS.activeGuide.macros or {} }) do
                  for _, e in ipairs(list) do
                    if e.races then local hit = false for _, r in ipairs(e.races) do if r == race then hit = true end end assert(hit, 'fremder Volkseintrag sichtbar') end
                  end
                end
              end)
              step('Fenster', function() SlashCmdList.MENTORFOREVER(''); MOCK.runTimers(); assert(NS.Window.IsShown(), 'Fenster nicht offen') end)
              for _, lvl in ipairs({ 1, 10, 20, 40, 60 }) do
                MOCK.level = lvl
                for _, tab in ipairs({ 'now', 'levels', 'macros', 'tips' }) do
                  step('Stufe ' .. lvl .. ' Reiter ' .. tab, function() MentorForeverFrame.tabs[tab]:Click(); MOCK.runTimers() end)
                end
              end
              step('Makros anlegen', function()
                for _, m in ipairs(NS.activeGuide.macros) do
                  local idx, why = NS.Game.EnsureMacro(m, NS.activeGuide)
                  assert(idx, m.key .. ' nicht angelegt: ' .. tostring(why))
                end
              end)
              return table.concat(errors, ' | ')
            end""")(gid, race)
            check(errs == "", "Rauchtest %s als %s: %s" % (cls, race, errs))
        print("  Rauchtest %s: %d Völker" % (cls, len(game["classes"][cls]["races"])))


if __name__ == "__main__":
    fails = []

    def check(cond, msg):
        if not cond:
            fails.append(msg)
            print("  FEHLER:", msg)
    main_part(check)
    print("%d Fehler" % len(fails))
    sys.exit(1 if fails else 0)
