#!/usr/bin/env python3
"""Checks the built-in class guides (addon/MentorForever_<Class>/Guide.lua) and Talents.lua.

Usage:  python3 tests/test_guides.py   (also runs as part of tests/run.py)
Requires: pip install lupa

Per class module: it registers, matches the class of its folder, passes the import check without errors or
warnings, survives export and import, every spell ID and talent matches tools/guides/gamedata.json, and every
race of the class gets a usable filtered version. For generated guides (tools/guides/classes/<class>.py) the
file must match exactly what the generator writes today.
"""
import json
import pathlib
import re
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
                raise SystemExit("Core does not load: %s" % err)
    lua.execute("MentorForever = NS")
    return lua, loader


CHECK_MARKS = ("zu prüfen", "to verify", "to be checked", "à vérifier", "por comprobar", "a verificar",
               "требует проверки")


def class_modules():
    out = []
    for p in sorted(ADDON.glob("MentorForever_*")):
        if p.name == "MentorForever_Data" or not (p / "Guide.lua").exists():
            continue
        out.append(p)
    return out


def main_part(check):
    print("Class guides")
    game = json.loads((GUIDES / "gamedata.json").read_text(encoding="utf-8"))
    import build_guides
    tokens = {v: k for k, v in build_guides.MODULE.items()}
    for folder in class_modules():
        cls = tokens.get(folder.name[len("MentorForever_"):])
        text = (folder / "Guide.lua").read_text(encoding="utf-8")
        # Since 1.10.7 a built-in guide carries no "to verify" marks: attributed to its source or left out.
        marks = [m for m in CHECK_MARKS if m in text]
        check(not marks, "%s: check marks in the guide text: %s" % (folder.name, ", ".join(marks)))
        lua, loader = runtime()
        err = loader(text, "Guide.lua", folder.name)
        check(err is None, "%s loads: %s" % (folder.name, err))
        n = lua.eval("function() return NS.Guides and #NS.Guides.builtin or 0 end")()
        check(n == 1, "%s: exactly one guide registered (%d)" % (folder.name, n))
        if n != 1:
            continue
        g = lua.eval("function() return NS.Guides.builtin[1] end")()
        check(g["class"] == cls, "%s: class %s matches the folder" % (folder.name, g["class"]))
        rep = lua.eval("""function(g) local r = NS.Format.Validate(g) local out = {}
          for _, e in ipairs(r.errors) do out[#out+1] = 'E ' .. e.code .. ':' .. table.concat((function()
            local a = {} for i, x in ipairs(e.args) do a[i] = tostring(x) end return a end)(), ',') end
          for _, e in ipairs(r.warnings) do out[#out+1] = 'W ' .. e.code .. ':' .. table.concat((function()
            local a = {} for i, x in ipairs(e.args) do a[i] = tostring(x) end return a end)(), ',') end
          return table.concat(out, ' | ') end""")(g)
        check(rep == "", "%s: import check without errors or warnings: %s" % (folder.name, rep))
        rt = lua.eval("""function(g) local s = NS.Format.Export(g) local g2 = NS.Format.Parse(s)
          return g2 ~= nil and NS.Json.Encode(g2) == NS.Json.Encode(g), #s end""")
        ok, size = rt(g)
        check(ok, "%s: survives export and re-import" % folder.name)

        # Compare with the game data
        c = game["classes"][cls]
        spell_ids = {s["id"] for s in c["spells"]}
        bad = []
        for lv in g["trainer"].values():
            for it in lv["items"].values():
                for sid in (it["spells"] or {}).values() if it["spells"] else []:
                    if sid not in spell_ids:
                        bad.append(str(sid))
        check(not bad, "%s: all trainer spell IDs come from the class's game data: %s" % (folder.name, ", ".join(bad)))
        cells = {(t["tree"], t["row"], t["col"]): t for t in c["talents"]}
        bad = []
        for t in g["talents"].values():
            d = cells.get((t["tree"], t["row"], t["col"]))
            if (not d or d["max"] != t["max"] or d["name"].get("en") != t["name"]["en"]
                    or (t["spell"] and t["spell"] != d.get("spell"))):
                bad.append(t["key"])
        check(not bad, "%s: talents match the Forever tree: %s" % (folder.name, ", ".join(bad)))

        # Races: a filtered version for every race of the class
        for race in c["races"]:
            v = lua.eval("function(g, r) local v = NS.Guides.ForRace(g, r) return v, #v.trainer, #v.notes end")(
                g, race)
            check(v[1] >= 20 and v[2] >= 1, "%s: version for %s has trainer levels (%d) and notes (%d)"
                  % (folder.name, race, v[1], v[2]))

        # Generated guides: the file matches the generator
        src = GUIDES / "classes" / (folder.name[len("MentorForever_"):].lower() + ".py")
        if src.exists():
            mod = build_guides.load_source(src.stem)
            built, _ = build_guides.build(mod, game)
            text = (folder / "Guide.lua").read_text(encoding="utf-8")
            body = text[text.index("MentorForever.RegisterGuide("):]
            check(body == build_guides.guide_body(built),
                  "%s: Guide.lua is up to date (python3 tools/guides/build_guides.py)" % folder.name)
            # Every {Name} is replaced, also names with a colon ({Shadow Word: Pain}); only {spell:ID} stays.
            left = sorted(set(re.findall(r"\{(?!spell:\d+\})[A-Za-z][^{}\"\n]*\}", body)))
            check(not left, "%s: no placeholder left in the texts: %s" % (folder.name, ", ".join(left[:5])))
        print("  %s: %d trainer levels, import text %d characters" % (folder.name, len(g["trainer"]), size))

    smoke(check, game)
    playstyle_lists(check, build_guides)

    # Talents.lua for the talent link import
    lua, loader = runtime()
    err = loader((ADDON / "MentorForever_Data" / "Talents.lua").read_text(encoding="utf-8"), "Talents.lua",
                 "MentorForever_Data")
    check(err is None, "Talents.lua loads: %s" % err)
    toc = (ADDON / "MentorForever_Data" / "MentorForever_Data.toc").read_text(encoding="utf-8")
    check("\nTalents.lua" in toc, "Talents.lua is listed in the data module's TOC")
    counts = lua.eval("""function() local out = {}
      for cls, trees in pairs(MentorForever_Data.Talents) do
        out[#out+1] = cls .. '=' .. #trees[1] .. '/' .. #trees[2] .. '/' .. #trees[3]
      end
      table.sort(out) return table.concat(out, ' ') end""")()
    want = []
    for cls, c in sorted(game["classes"].items()):
        n = [sum(1 for t in c["talents"] if t["tree"] == i) for i in (1, 2, 3)]
        want.append("%s=%d/%d/%d" % (cls, n[0], n[1], n[2]))
    check(counts == " ".join(want), "Talents.lua has all talents for every class: %s" % counts)


def playstyle_lists(check, build_guides):
    """The generator's stat keys, gear slots and source kinds match Core/Format.lua (1.7.0); every gear ID of a
    shipped guide is in items.json (names or the complete client table Item)."""
    lua, _ = runtime()
    for name, py in (("PLAYSTYLE_STATS", build_guides.STAT_KEYS), ("GEAR_SLOTS", build_guides.GEAR_SLOTS),
                     ("GEAR_HOW", build_guides.GEAR_HOW)):
        keys = lua.eval("function(n) local t = {} for k in pairs(NS.Format[n]) do t[#t+1] = k end "
                        "table.sort(t) return table.concat(t, ' ') end")(name)
        check(keys == " ".join(sorted(py)), "Format.%s matches build_guides.py" % name)
    data = json.loads((GUIDES / "items.json").read_text(encoding="utf-8"))
    known = set(data["items"]) | {str(i) for i in data.get("known", [])}
    for folder in class_modules():
        lua, loader = runtime()
        loader((folder / "Guide.lua").read_text(encoding="utf-8"), "Guide.lua", folder.name)
        ids = lua.eval("""function() local g = NS.Guides and NS.Guides.builtin[1] local out = {}
          local ps = g and g.playstyle
          for _, grp in ipairs(ps and ps.gear or {}) do for _, it in ipairs(grp.items or {}) do
            out[#out+1] = tostring(it.item)
            for _, a in ipairs(it.alt or {}) do out[#out+1] = tostring(a) end
          end end
          return table.concat(out, ' ') end""")()
        bad = [i for i in ids.split() if i not in known]
        check(not bad, "%s: every gear item is in items.json: %s" % (folder.name, ", ".join(bad)))


CLIENT_RACE = {"HUMAN": "Human", "DWARF": "Dwarf", "NIGHTELF": "NightElf", "GNOME": "Gnome", "ORC": "Orc",
               "UNDEAD": "Scourge", "TAUREN": "Tauren", "TROLL": "Troll", "SKYBORNE": "Skyborne"}


def smoke(check, game):
    """Whole addon in the mock game: per generated class module, one character of every race of the class."""
    import build_guides
    tokens = {v: k for k, v in build_guides.MODULE.items()}
    core_dir = ADDON / "MentorForever"
    toc = (core_dir / "MentorForever.toc").read_text(encoding="utf-8")
    files = [line.strip().replace("\\", "/") for line in toc.splitlines() if line.strip() and not line.startswith("#")]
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
                        check(False, "Smoke test %s: loading %s: %s" % (cls, f, err))
            data_dir = ADDON / "MentorForever_Data"

            # Bound as defaults: ruff B023 (the mock calls it only within this iteration, with one argument)
            def load_module(name, loader=loader, guide=guide, folder=folder, lua=lua, data_dir=data_dir):
                if name == "MentorForever_Data":
                    dtoc = (data_dir / "MentorForever_Data.toc").read_text(encoding="utf-8")
                    for f in [line.strip() for line in dtoc.splitlines() if line.strip() and not line.startswith("#")]:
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
              step('Start', function()
                MOCK.fire('ADDON_LOADED', 'MentorForever'); MOCK.fire('PLAYER_LOGIN'); MOCK.runTimers()
              end)
              step('Guide active', function()
                assert(NS.activeGuide and NS.activeGuide.id == gid,
                  'guide not active: ' .. tostring(NS.activeGuide and NS.activeGuide.id))
              end)
              step('Race filtered', function()
                for _, list in ipairs({ NS.activeGuide.notes or {}, NS.activeGuide.tips or {},
                                        NS.activeGuide.macros or {} }) do
                  for _, e in ipairs(list) do
                    if e.races then
                      local hit = false
                      for _, r in ipairs(e.races) do if r == race then hit = true end end
                      assert(hit, 'entry for another race visible')
                    end
                  end
                end
              end)
              step('Window', function()
                SlashCmdList.MENTORFOREVER(''); MOCK.runTimers(); assert(NS.Window.IsShown(), 'window not open')
              end)
              for _, lvl in ipairs({ 1, 10, 20, 40, 60 }) do
                MOCK.level = lvl
                for _, tab in ipairs({ 'now', 'levels', 'macros', 'tips' }) do
                  step('Level ' .. lvl .. ' tab ' .. tab, function()
                    MentorForeverFrame.tabs[tab]:Click(); MOCK.runTimers()
                  end)
                end
              end
              step('Create macros', function()
                for _, m in ipairs(NS.activeGuide.macros) do
                  local idx, why = NS.Game.EnsureMacro(m, NS.activeGuide)
                  assert(idx, m.key .. ' not created: ' .. tostring(why))
                end
              end)
              return table.concat(errors, ' | ')
            end""")(gid, race)
            check(errs == "", "Smoke test %s as %s: %s" % (cls, race, errs))
        print("  Smoke test %s: %d races" % (cls, len(game["classes"][cls]["races"])))


if __name__ == "__main__":
    fails = []

    def check(cond, msg):
        if not cond:
            fails.append(msg)
            print("  ERROR:", msg)
    main_part(check)
    print("%d errors" % len(fails))
    sys.exit(1 if fails else 0)
