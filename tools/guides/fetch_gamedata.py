#!/usr/bin/env python3
"""Fetches the game data for the standard guides and stores an extract in tools/guides/gamedata.json.

Sources:
- talentsforever.com/data.json (CC BY 4.0): talent trees, trainer spells per class with rank, level and spell ID,
  plus which ranks the class trainer does not sell (portal trainer, book/quest, talent).
- Blizzard's client tables from WoW Forever (product wowf) via wago.tools: the talent trees (Trait tables,
  one tree per class) and SpellName in all languages. These are the official client names; Mentor uses
  them to match talents in the game (Game.TalentNode). The old Talent table is a Classic leftover in
  Forever and is not used.

Only IDs, positions, levels and names are stored, no tooltip texts.

Also spell icons (SpellMisc) as the default macro icon, places (instances from Map, zones from AreaTable)
for {place:Name} in guide texts and, with --items, the names of all items a source names as {item:ID}
(tools/guides/items.json).

Usage (same on Mac and Windows, Python 3.9+, needs internet):
    python3 tools/guides/fetch_gamedata.py              # build from tools/locales/texts.py
    python3 tools/guides/fetch_gamedata.py 1.60.2.xxxxx
    python3 tools/guides/fetch_gamedata.py --items      # only rebuild items.json (after new {item:ID})
Then: python3 tools/guides/build_guides.py
"""
import csv
import io
import json
import os
import re
import sys
import urllib.request

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, os.path.join(ROOT, "tools", "locales"))
import texts  # noqa: E402

TF_URL = "https://talentsforever.com/data.json"
WAGO = "https://wago.tools/db2/{table}/csv?build={build}&locale={locale}"
OUT = os.path.join(HERE, "gamedata.json")
ITEMS = os.path.join(HERE, "items.json")
SKIP_PLACE = re.compile(r"UNUSED|DELETE|\*\*\*|Test|Prototype|^Unused$|^City$|^Nine$|^Crafting$|GM Island", re.I)
UA = {"User-Agent": "mentor-forever-tools"}

# guide language code -> client locale. "es" takes esES; esMX is compared and differences are reported.
LANG = {"de": "deDE", "en": "enUS", "fr": "frFR", "es": "esES", "pt": "ptBR", "ru": "ruRU"}
ALL_LANG = dict(LANG, mx="esMX")
# race on talentsforever -> token in the guide format (Format.RACES; UnitRace, Scourge becomes UNDEAD)
RACE_TOKEN = {"Human": "HUMAN", "Dwarf": "DWARF", "Night Elf": "NIGHTELF", "Gnome": "GNOME", "Orc": "ORC",
              "Undead": "UNDEAD", "Tauren": "TAUREN", "Troll": "TROLL", "Skyborne (High Order)": "SKYBORNE",
              "Skyborne (Windshaper)": "SKYBORNE"}
CLASSES = {"Warrior": ("WARRIOR", 1), "Paladin": ("PALADIN", 2), "Hunter": ("HUNTER", 4), "Rogue": ("ROGUE", 8),
           "Priest": ("PRIEST", 16), "Shaman": ("SHAMAN", 64), "Mage": ("MAGE", 128), "Warlock": ("WARLOCK", 256),
           "Druid": ("DRUID", 1024)}


def get(url):
    req = urllib.request.Request(url, headers=UA)
    with urllib.request.urlopen(req, timeout=180) as r:
        return r.read().decode("utf-8")


def table(name, build, locale="enUS"):
    return list(csv.DictReader(io.StringIO(get(WAGO.format(table=name, build=build, locale=locale)))))


def places(build):
    """Instances (Map, dungeon/raid) and zones of both continents (AreaTable) with names per language."""
    out = {}
    for code, loc in LANG.items():
        for r in table("Map", build, loc):
            if r["InstanceType"] in ("1", "2"):
                key = (int(r["ID"]), "raid" if r["InstanceType"] == "2" else "dungeon")
                out.setdefault(key, {})[code] = r["MapName_lang"]
        for r in table("AreaTable", build, loc):
            if r["ParentAreaID"] == "0" and r["ContinentID"] in ("0", "1"):
                out.setdefault((int(r["ID"]), "zone"), {})[code] = r["AreaName_lang"]
    res = {}
    for (pid, kind), names in sorted(out.items(), key=lambda kv: (kv[0][1] == "zone", kv[0][0])):
        en = names.get("en", "")
        if not en or SKIP_PLACE.search(en) or en in res:
            continue
        res[en] = {"id": pid, "type": kind, "name": names}
    return res


def fetch_items(build):
    """Names of the items a class source names as {item:ID} (ItemSparse per language)."""
    ids = set()
    cdir = os.path.join(HERE, "classes")
    for fn in sorted(os.listdir(cdir)):
        if fn.endswith(".py"):
            with open(os.path.join(cdir, fn), encoding="utf-8") as f:
                text = f.read()
            ids |= {int(x) for x in re.findall(r"\{item:(\d+)\}", text)}
            # playstyle gear (1.7.0): "item": 12640, "alt": [13340, ...]
            ids |= {int(x) for x in re.findall(r'"item":\s*(\d+)', text)}
            for alt in re.findall(r'"alt":\s*\[([\d,\s]*)\]', text):
                ids |= {int(x) for x in re.findall(r"\d+", alt)}
    # the hunter guide is maintained by hand in Lua: gear entries "item = 12640, alt = { ... }"
    with open(os.path.join(ROOT, "addon", "MentorForever_Hunter", "Guide.lua"), encoding="utf-8") as f:
        text = f.read()
    ids |= {int(x) for x in re.findall(r"\bitem = (\d+)", text)}
    for alt in re.findall(r"\balt = \{([\d,\s]*)\}", text):
        ids |= {int(x) for x in re.findall(r"\d+", alt)}
    # hunter ammunition and quivers (1.10.2): their names are the fallback until the game has loaded the item
    with open(os.path.join(ROOT, "addon", "MentorForever_Hunter", "Ammo.lua"), encoding="utf-8") as f:
        ids |= {int(x) for x in re.findall(r"\bitem = (\d+)", f.read())}
    items = {}
    for code, loc in LANG.items():
        for r in table("ItemSparse", build, loc):
            iid = int(r["ID"])
            if iid in ids:
                items.setdefault(str(iid), {})[code] = r["Display_lang"]
    # ItemSparse holds names only for part of the items (the rest reaches the client by hotfix); the table Item
    # lists every item. Gear entries need only the ID, the game shows the name; {item:ID} in texts needs names.
    all_ids = {int(r["ID"]) for r in table("Item", build)}
    known = sorted(i for i in ids if i in all_ids and str(i) not in items)
    missing = sorted(i for i in ids if i not in all_ids)
    with open(ITEMS, "w", encoding="utf-8", newline="\n") as f:
        json.dump({"build": build, "items": items, "known": known}, f, ensure_ascii=False, indent=1, sort_keys=True)
        f.write("\n")
    print("Saved: %s (%d items with names, %d without)" % (os.path.relpath(ITEMS, ROOT), len(items), len(known)))
    for m in missing:
        print("MISMATCH: item %d not in the client" % m)


def main():
    args = [a for a in sys.argv[1:] if not a.startswith("--")]
    build = args[0] if args else texts.BUILD
    if "--items" in sys.argv:
        fetch_items(build)
        return
    tf = json.loads(get(TF_URL))
    class_names, race_names, race_bits = {}, {}, {}
    for code, loc in LANG.items():
        for r in table("ChrClasses", build, loc):
            class_names.setdefault(r["Filename"], {})[code] = r["Name_lang"]
        for r in table("ChrRaces", build, loc):
            tok = r["ClientFileString"].upper().replace("SCOURGE", "UNDEAD")
            if tok in set(RACE_TOKEN.values()) and int(r["PlayableRaceBit"]) >= 0:
                race_names.setdefault(tok, {})[code] = r["Name_lang"]
                race_bits.setdefault(tok, int(r["PlayableRaceBit"]))
    # talents in the game: one Trait tree per class; name = OverrideName of the definition, else the spell name
    defs = {code: {r["ID"]: r for r in table("TraitDefinition", build, loc)} for code, loc in ALL_LANG.items()}
    spell = {code: {int(r["ID"]): r["Name_lang"] for r in table("SpellName", build, loc)}
             for code, loc in ALL_LANG.items()}
    nodes = {r["ID"]: r for r in table("TraitNode", build)}
    entries = {r["ID"]: r for r in table("TraitNodeEntry", build)}
    trees = {}
    for r in table("TraitNodeXTraitNodeEntry", build):
        n, e = nodes.get(r["TraitNodeID"]), entries.get(r["TraitNodeEntryID"])
        if not n or not e or e["TraitDefinitionID"] not in defs["en"]:
            continue
        did = e["TraitDefinitionID"]
        names = {}
        for code in ALL_LANG:
            d = defs[code][did]
            names[code] = d["OverrideName_lang"] or spell[code].get(int(d["SpellID"]), "")
        trees.setdefault(n["TraitTreeID"], {}).setdefault(names["en"], []).append(
            {"max": int(e["MaxRanks"]), "spell": int(defs["en"][did]["SpellID"]), "names": names})

    def loc_spell(sid):
        return {code: spell[code].get(sid, "") for code in LANG}

    out = {"source": "talentsforever.com data.json (CC BY 4.0, %s) and client tables WoW Forever (wowf) %s"
                     " via wago.tools" % (tf.get("generated", "?"), build), "build": build, "classes": {}}
    problems = []
    for cname, (token, _mask) in CLASSES.items():
        tf_trees = tf["talents"][cname]["trees"]
        all_names = {t["name"] for tr in tf_trees for t in tr["talents"]}
        tid = max(trees, key=lambda k: len(all_names & set(trees[k])))
        client = trees[tid]
        talents = []
        for ti, tree in enumerate(tf_trees, 1):
            for t in tree["talents"]:
                hits = client.get(t["name"], [])
                item = {"tree": ti, "row": t["row"], "col": t["col"], "max": t["max"], "req": t.get("req"),
                        "en": t["name"], "name": {"en": t["name"]}}
                if not hits:
                    problems.append("%s: talent %s (%d/%d/%d) not in client tree %s (server hotfix?)"
                                    % (cname, t["name"], ti, t["row"], t["col"], tid))
                else:
                    h = hits[0]
                    item["spell"] = h["spell"]
                    item["name"] = {code: h["names"][code] for code in LANG if h["names"][code]}
                    if h["names"]["mx"] and h["names"]["mx"] != h["names"]["es"]:
                        item["name_mx"] = h["names"]["mx"]
                    if h["max"] != t["max"]:
                        problems.append("%s: %s has %d ranks on talentsforever, %d in the client"
                                        % (cname, t["name"], t["max"], h["max"]))
                talents.append(item)
        for n in sorted(set(client) - all_names):
            problems.append("%s: %s only in client tree %s, not on talentsforever" % (cname, n, tid))
        spells = []
        for key, v in tf["spell_desc"].items():
            cls, sname, rank = key.split("|")
            if cls != cname or not v.get("id"):
                continue
            m = re.search(r"level (\d+)", v.get("lv") or "")
            if not m:
                continue
            rk = re.match(r"Rank (\d+)", rank or "")
            sid = int(v["id"])
            s = {"en": sname, "rank": int(rk.group(1)) if rk else 0, "id": sid, "level": int(m.group(1)),
                 "name": loc_spell(sid)}
            for k in ("nt", "ns"):
                if v.get(k):
                    s[k] = v[k]
            spells.append(s)
            if not spell["en"].get(sid):
                problems.append("%s: spell %s %s (ID %d) missing from the client" % (cname, sname, rank, sid))
        tabbed = {x[0] for tab in tf["spellbooks"][cname]["tabs"] for x in tab["spells"]}
        race_spells = {}
        for race, lst in tf.get("class_racials", {}).get(cname, {}).get("races", {}).items():
            for a in lst:
                race_spells.setdefault(a[0], []).append(RACE_TOKEN[race])
        for s in spells:
            if s["en"] not in tabbed:
                s["book"] = False
            if s["en"] in race_spells:
                s["races"] = sorted(race_spells[s["en"]])
        spells.sort(key=lambda s: (s["level"], s["en"], s["rank"]))
        out["classes"][token] = {"trees": [tr["name"] for tr in tf_trees], "traitTree": int(tid),
                                 "name": class_names[token], "talentSpells": tf["spellbooks"][cname].get("talents", []),
                                 "races": sorted(RACE_TOKEN[r["race"]] for f in tf["racials"].values() for r in f
                                                 if cname in r["classes"] and RACE_TOKEN[r["race"]]),
                                 "talents": talents, "spells": spells}
    # Races: names from the client. Racial abilities: the spell of the same name that SkillLineAbility lists for
    # this race (RaceMask); without a hit the only one listed there, otherwise the smallest ID.
    by_name = {}
    for sid, n in sorted(spell["en"].items()):
        by_name.setdefault(n, sid)
    sla = {}
    for r in table("SkillLineAbility", build):
        n = spell["en"].get(int(r["Spell"]))
        if n:
            sla.setdefault(n, []).append((int(r["Spell"]), int(r["RaceMasks_0"] or 0), int(r["ClassMask"] or 0)))

    def racial_id(name, token):
        cands = sla.get(name, [])
        bit = race_bits.get(token)
        hit = sorted(sid for sid, mask, cls in cands if bit is not None and mask & (1 << bit))
        if hit:
            return hit[0]
        ids = sorted({sid for sid, _, _ in cands})
        if len(ids) == 1:
            return ids[0]
        return by_name.get(name)
    races = {}
    for lst in tf["racials"].values():
        for r in lst:
            tok = RACE_TOKEN[r["race"]]
            entry = races.setdefault(tok, {"name": race_names[tok], "classes": [], "abilities": []})
            entry["classes"] = sorted(set(entry["classes"]) | {CLASSES[c][0] for c in r["classes"]})
            for a in r["abilities"]:
                sid = racial_id(a[0], tok)
                if a[0] not in [x["en"] for x in entry["abilities"]]:
                    entry["abilities"].append({"en": a[0], "id": sid, "name": loc_spell(sid) if sid else {"en": a[0]}})
                if not sid:
                    problems.append("racial ability %s (%s) not found in the client" % (a[0], r["race"]))
    out["races"] = races
    out["places"] = places(build)
    # icons (FileDataID from SpellMisc) for macros that set no icon of their own
    icons = {int(r["SpellID"]): int(r["SpellIconFileDataID"]) for r in table("SpellMisc", build)
             if r["DifficultyID"] == "0" and int(r["SpellIconFileDataID"] or 0)}
    for c in out["classes"].values():
        for x in c["spells"] + c["talents"]:
            sid = x.get("id") or x.get("spell")
            if sid in icons:
                x["icon"] = icons[sid]
    for r in races.values():
        for a in r["abilities"]:
            if a.get("id") in icons:
                a["icon"] = icons[a["id"]]
    with open(OUT, "w", encoding="utf-8", newline="\n") as f:
        json.dump(out, f, ensure_ascii=False, indent=1, sort_keys=True)
        f.write("\n")
    print("Saved: %s" % os.path.relpath(OUT, ROOT))
    for p in problems:
        print("MISMATCH: " + p)


if __name__ == "__main__":
    main()
