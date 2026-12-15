#!/usr/bin/env python3
"""Checks the data module MentorForever_Data outside the game with Lua 5.1 (lupa).

Usage:  python3 tests/test_data.py
Requires: pip install lupa
Loads Trainers.lua, Taming.lua, TamingRanks.lua, TamingSpecial.lua, PetAbilities.lua, Families.lua, Travel.lua,
ClassQuests.lua
in TOC order and checks every entry against the format in docs/mentor/schnittstellen.md (section "Daten-Modul").
"""
import pathlib
import sys

from lupa.lua51 import LuaRuntime

ROOT = pathlib.Path(__file__).resolve().parent.parent
DATA = ROOT / "addon" / "MentorForever_Data"
CLASSES = {"WARRIOR", "PALADIN", "HUNTER", "ROGUE", "PRIEST", "SHAMAN", "MAGE", "WARLOCK", "DRUID"}
FACTIONS = {"Alliance", "Horde", "Neutral"}
# UiMapIDs of the zones in the Forever client 1.60.1.71139 (UiMap, type Zone)
MAPS = (set(range(1411, 1459)) - {1414, 1415}) | {2482, 2521, 2548, 2652, 2665}
FAMILIES = {"Bat", "Bear", "Boar", "Carrion Bird", "Cat", "Crab", "Crocolisk", "Fox", "Gorilla", "Hyena", "Owl",
            "Bird of Prey", "Raptor", "Scorpid", "Spider", "Tallstrider", "Turtle", "Wind Serpent", "Wolf",
            "Core Hound"}
TRAINER_KEYS = {"npc", "kind", "class", "faction", "map", "x", "y", "name", "src", "loc", "check", "verified",
                "starter"}
TAMING_KEYS = {"npc", "family", "minLevel", "maxLevel", "faction", "map", "x", "y", "spots", "abilities",
               "name", "src", "loc", "check", "verified", "starter"}
SPECIAL_KEYS = TAMING_KEYS - {"starter"} | {"tags", "note"}
TAGS = {"rare", "elite", "look", "ability", "exotic", "new"}
NOTE_CODES = {"de", "en", "fr", "es", "pt", "ru"}
FAILS = []


def fail(msg):
    FAILS.append(msg)
    print("  ERROR:", msg)


def to_py(v):
    if hasattr(v, "items"):
        d = dict(v.items())
        if d and set(d) == set(range(1, len(d) + 1)):
            return [to_py(d[i]) for i in range(1, len(d) + 1)]
        return {k: to_py(x) for k, x in d.items()}
    return v


def load():
    toc = (DATA / "MentorForever_Data.toc").read_text(encoding="utf-8")
    files = [line.strip() for line in toc.splitlines() if line.strip() and not line.startswith("#")]
    assert ("## LoadOnDemand: 1" in toc and "## Dependencies: MentorForever" in toc
            and "## Interface: 16001" in toc), "TOC incomplete"
    lua = LuaRuntime(unpack_returned_tuples=True)
    for f in files:
        code = (DATA / f).read_text(encoding="utf-8")
        err = lua.eval("function(c, n) local f, e = loadstring(c, n) if not f then return e end "
                       "local ok, e2 = pcall(f) if not ok then return e2 end end")(code, "@" + f)
        if err:
            raise SystemExit("Lua error in %s: %s" % (f, err))
    return to_py(lua.globals().MentorForever_Data)


def check_place(where, e):
    if "spots" in e:
        if not isinstance(e["spots"], list) or not e["spots"]:
            fail(f"{where}: spots empty")
            return
        pts = e["spots"]
    else:
        pts = [e]
    for p in pts:
        if p.get("map") not in MAPS:
            fail(f"{where}: unknown map {p.get('map')}")
        for k in ("x", "y"):
            v = p.get(k)
            if not isinstance(v, (int, float)) or not 0 < v < 1:
                fail(f"{where}: {k}={v} not between 0 and 1")


def check_common(where, e, sources, keys):
    for k in e:
        if k not in keys:
            fail(f"{where}: unknown field {k}")
    if not isinstance(e.get("npc"), int) or e["npc"] <= 0:
        fail(f"{where}: npc missing")
    if e.get("faction") is not None and e["faction"] not in FACTIONS:
        fail(f"{where}: faction {e['faction']}")
    if e.get("map") not in MAPS:
        fail(f"{where}: map missing or unknown")
    for k in ("src", "loc"):
        if k in e and e[k] not in sources:
            fail(f"{where}: source {e[k]} not in Sources")
    if "src" not in e:
        fail(f"{where}: src missing")
    name = e.get("name") or {}
    if not isinstance(name.get("enUS"), str) or not name["enUS"]:
        fail(f"{where}: name.enUS missing")
    if e.get("verified"):
        fail(f"{where}: verified may only be set after confirmation in the game")
    check_place(where, e)


RACES = {"HUMAN", "DWARF", "NIGHTELF", "GNOME", "ORC", "UNDEAD", "TAUREN", "TROLL", "SKYBORNE"}
CQ_NPC_KEYS = {"npc", "map", "x", "y", "name", "src", "loc", "check"}
CQ_CHAIN_KEYS = {"key", "class", "races", "faction", "level", "title", "src", "check", "closed", "steps"}
CQ_STEP_KEYS = {"quest", "quests", "giver", "turnin", "tame", "items", "startItem", "fromTrainer", "kill", "dungeon",
                "rewards", "name", "check"}


def check_class_quests(cq, sources, trainers):
    """ClassQuests.lua: chains of class quests (format in docs/mentor/schnittstellen.md)."""
    npcs = cq.get("Npcs") or {}
    chains = cq.get("Chains") or []
    if not chains:
        fail("ClassQuests: no chains")
    known = {e.get("npc") for e in trainers}
    for k, n in npcs.items():
        w = f"ClassQuests.Npcs.{k}"
        for f in n:
            if f not in CQ_NPC_KEYS:
                fail(f"{w}: unknown field {f}")
        if not isinstance((n.get("name") or {}).get("enUS"), str):
            fail(f"{w}: name.enUS missing")
        for f in ("src", "loc"):
            if f in n and n[f] not in sources:
                fail(f"{w}: source {n[f]} not in Sources")
        if "src" not in n:
            fail(f"{w}: src missing")
        if "npc" in n:
            if not isinstance(n["npc"], int) or n["npc"] <= 0:
                fail(f"{w}: npc {n['npc']}")
            known.add(n["npc"])
        if "map" in n and n["map"] not in MAPS:
            fail(f"{w}: unknown map {n['map']}")
        if ("x" in n) != ("y" in n) or ("x" in n and "map" not in n):
            fail(f"{w}: x and y need each other and a map")
        if "x" in n:
            check_place(w, n)

    def ref_ok(ref):
        return (isinstance(ref, str) and ref in npcs) or (isinstance(ref, int) and ref in known)

    keys, quests = set(), {}
    for i, c in enumerate(chains, 1):
        w = f"ClassQuests.Chains[{i}] {c.get('key')}"
        for f in c:
            if f not in CQ_CHAIN_KEYS:
                fail(f"{w}: unknown field {f}")
        if not isinstance(c.get("key"), str) or c["key"] in keys:
            fail(f"{w}: key missing or duplicate")
        keys.add(c.get("key"))
        if c.get("class") not in CLASSES:
            fail(f"{w}: class {c.get('class')}")
        for r in c.get("races") or []:
            if r not in RACES:
                fail(f"{w}: race {r}")
        if "faction" in c and c["faction"] not in ("Alliance", "Horde"):
            fail(f"{w}: faction {c['faction']}")
        # Skyborne play on both factions: a chain they share with races of one faction must name that faction.
        if "SKYBORNE" in (c.get("races") or []) and "faction" not in c and (
                len(c["races"]) > 1 or c.get("key", "").endswith(("-alliance", "-horde"))):
            fail(f"{w}: Skyborne chain bound to one faction needs faction")
        if not (isinstance(c.get("level"), int) and 1 <= c["level"] <= 60):
            fail(f"{w}: level {c.get('level')}")
        if c.get("src") not in sources:
            fail(f"{w}: src missing or not in Sources")
        closed = c.get("closed")
        if closed is not None and (not closed.get("date") or closed.get("src") not in sources):
            fail(f"{w}: closed needs a date and a source")
        steps = c.get("steps") or []
        if not steps:
            fail(f"{w}: no steps")
        ids_in_chain = set()
        for j, st in enumerate(steps, 1):
            ws = f"{w} step {j}"
            for f in st:
                if f not in CQ_STEP_KEYS:
                    fail(f"{ws}: unknown field {f}")
            ids = st.get("quests") if "quests" in st else [st.get("quest")]
            if ("quest" in st) == ("quests" in st) or not ids or not all(isinstance(q, int) and q > 0 for q in ids):
                fail(f"{ws}: needs quest or quests (IDs)")
            for q in ids or []:
                if q in quests:
                    fail(f"{ws}: quest {q} also in {quests[q]}")
                quests[q] = c.get("key")
                ids_in_chain.add(q)
            for f in ("giver", "turnin"):
                if f in st and not ref_ok(st[f]):
                    fail(f"{ws}: {f} {st[f]} neither a trainer nor in Npcs")
            if "giver" not in st and "turnin" not in st:
                fail(f"{ws}: needs giver or turnin")
            if "tame" in st and st["tame"] not in npcs:
                fail(f"{ws}: tame {st['tame']} not in Npcs")
            for it in st.get("items") or []:
                if not (isinstance(it.get("id"), int) and isinstance(it.get("count"), int) and it["count"] > 0):
                    fail(f"{ws}: item needs id and count")
            for r in st.get("rewards") or []:
                if not isinstance(r, int):
                    fail(f"{ws}: reward {r} is not an item ID")
            if "startItem" in st and not isinstance(st["startItem"], int):
                fail(f"{ws}: startItem is not an item ID")
            if not isinstance((st.get("name") or {}).get("enUS"), str):
                fail(f"{ws}: name.enUS missing")
        if c.get("title") not in ids_in_chain:
            fail(f"{w}: title {c.get('title')} is not a quest of the chain")
    return len(chains), len(quests)


TRAVEL_KINDS = {"boat", "zeppelin", "skycutter", "tram", "portal"}
LINK_KEYS = {"kind", "faction", "oneway", "a", "b", "src", "loc", "check"}


def check_travel(t, sources):
    """Travel routes for "find trainer": sourced connections (at least two sources), valid docks."""
    links = t.get("Links") or []
    if not links:
        fail("Travel.Links missing")
    for i, e in enumerate(links, 1):
        w = f"Travel.Links[{i}]"
        for k in e:
            if k not in LINK_KEYS:
                fail(f"{w}: unknown field {k}")
        if e.get("kind") not in TRAVEL_KINDS:
            fail(f"{w}: kind {e.get('kind')}")
        if e.get("faction") is not None and e["faction"] not in ("Alliance", "Horde"):
            fail(f"{w}: faction {e['faction']}")
        src = e.get("src") or []
        if len(src) < 2 or any(s not in sources for s in src):
            fail(f"{w}: needs at least two sources from Sources, has {src}")
        if "loc" in e and e["loc"] not in sources:
            fail(f"{w}: loc {e['loc']} not in Sources")
        for side in ("a", "b"):
            p = e.get(side) or []
            if not p or p[0] not in MAPS:
                fail(f"{w}.{side}: map missing or unknown")
            if len(p) not in (1, 3) or any(not 0 < v < 1 for v in p[1:]):
                fail(f"{w}.{side}: place {p}")
            if len(p) == 1 and side == "a":
                fail(f"{w}: departure needs coordinates")
            if len(p) == 1 and not e.get("check"):
                fail(f"{w}: arrival without coordinates only with check")
    for m, r in (t.get("Landmass") or {}).items():
        if m not in MAPS or not (isinstance(r, str) or isinstance(r, dict) and 0 < r.get("at", 0) < 1
                                 and r.get("low") and r.get("high")):
            fail(f"Travel.Landmass[{m}]: {r}")
    for m, r in (t.get("ZoneLevels") or {}).items():
        if (m not in MAPS or not isinstance(r, list) or not 1 <= len(r) <= 2
                or not all(1 <= v <= 60 for v in r) or r != sorted(r)):
            fail(f"Travel.ZoneLevels[{m}]: {r}")
    return len(links)


def check_classic_spawns(w, e):
    """Classic spawn points (tools/data/classic_spawns.py): may differ in Forever, merged to 2 map percent."""
    if e.get("loc") != "cmangos":
        return
    if not e.get("check"):
        fail(f"{w}: Classic spawn points without check")
    pts = [(p["x"], p["y"]) for p in e.get("spots") or []]
    if any((a[0] - b[0]) ** 2 + (a[1] - b[1]) ** 2 < 0.0199 ** 2 for k, a in enumerate(pts) for b in pts[:k]):
        fail(f"{w}: spawn points closer than 2 map percent")


def main():
    d = load()
    print("Data module: version", d.get("version"))
    sources = d.get("Sources") or {}
    for k, s in sources.items():
        if not s.get("name") or not s.get("url", "").startswith("https://") or not s.get("date"):
            fail(f"Sources.{k}: name, url or date missing")
    trainers = d.get("Trainers") or []
    seen = set()
    for i, e in enumerate(trainers, 1):
        w = f"Trainers[{i}] npc={e.get('npc')}"
        check_common(w, e, sources, TRAINER_KEYS)
        if e.get("kind") not in ("class", "pet", "stable"):
            fail(f"{w}: kind {e.get('kind')}")
        if e.get("kind") == "stable" and (e.get("loc") != "cmangos" or not e.get("check") or "class" in e):
            fail(f"{w}: stable master from Classic data needs loc cmangos, check and no class")
        if e.get("kind") == "class" and e.get("class") not in CLASSES:
            fail(f"{w}: class {e.get('class')}")
        if e.get("kind") == "pet" and "class" in e:
            fail(f"{w}: pet trainer without class")
        key = (e.get("npc"), e.get("kind"))
        if key in seen:
            fail(f"{w}: duplicate")
        seen.add(key)
    # Every class needs trainers for both factions (Forever: all 9 classes on both sides)
    for c in sorted(CLASSES):
        for f in ("Alliance", "Horde"):
            n = sum(1 for e in trainers if e.get("class") == c and e.get("faction") in (f, "Neutral", None))
            if n == 0:
                fail(f"no {c} trainer for {f}")
            full = sum(1 for e in trainers
                       if e.get("class") == c and e.get("faction") in (f, "Neutral", None) and not e.get("starter"))
            if full == 0:
                print(f"  NOTE: {c} for {f} only has starting-zone trainers")
    for f in ("Alliance", "Horde"):
        for kind in ("pet", "stable"):
            if not any(e.get("kind") == kind and e.get("faction") in (f, "Neutral", None) for e in trainers):
                fail(f"no {kind} entry for {f}")
    taming = d.get("Taming") or []
    seen = set()
    for i, e in enumerate(taming, 1):
        w = f"Taming[{i}] npc={e.get('npc')}"
        check_common(w, e, sources, TAMING_KEYS)
        if e.get("family") not in FAMILIES:
            fail(f"{w}: family {e.get('family')}")
        lo, hi = e.get("minLevel"), e.get("maxLevel")
        if not (isinstance(lo, int) and isinstance(hi, int) and 1 <= lo <= hi <= 63):
            fail(f"{w}: levels {lo}-{hi}")
        ab = e.get("abilities") or []
        if not ab:
            fail(f"{w}: abilities empty")
        if e.get("starter"):
            fail(f"{w}: starter only exists for trainers")
        for a in ab:
            if not (isinstance(a.get("spell"), int)
                    or (isinstance(a.get("key"), str) and isinstance(a.get("rank"), int))):
                fail(f"{w}: ability without spell or key/rank")
        if e.get("npc") in seen:
            fail(f"{w}: duplicate")
        seen.add(e.get("npc"))
    # Special pets: standalone like Taming, or only npc/tags/note added to a Taming entry
    base = {e.get("npc"): e for e in taming}
    special = d.get("TamingSpecial") or []
    seen = set()
    for i, s in enumerate(special, 1):
        w = f"TamingSpecial[{i}] npc={s.get('npc')}"
        for k in s:
            if k not in SPECIAL_KEYS:
                fail(f"{w}: unknown field {k}")
        tags = s.get("tags") or []
        if not tags or any(t not in TAGS for t in tags) or len(set(tags)) != len(tags):
            fail(f"{w}: tags {tags}")
        if tags == ["elite"]:
            fail(f"{w}: elite only together with another tag")
        note = s.get("note") or {}
        if set(note) - NOTE_CODES or not all(note.get(c) for c in NOTE_CODES):
            fail(f"{w}: note not in all six text languages ({sorted(note)})")
        if any("|" in v for v in note.values()):
            fail(f"{w}: note contains |")
        if s.get("npc") in seen:
            fail(f"{w}: duplicate")
        seen.add(s.get("npc"))
        e = dict(base.get(s.get("npc"), {}))
        e.update(s)
        e.pop("tags", None), e.pop("note", None)
        check_common(w, e, sources, TAMING_KEYS)
        check_classic_spawns(w, e)
        if e.get("family") not in FAMILIES:
            fail(f"{w}: family {e.get('family')}")
        lo, hi = e.get("minLevel"), e.get("maxLevel")
        if not (isinstance(lo, int) and isinstance(hi, int) and 1 <= lo <= hi <= 63):
            fail(f"{w}: levels {lo}-{hi}")
        for a in e.get("abilities") or []:
            if not (isinstance(a.get("spell"), int)
                    or (isinstance(a.get("key"), str) and isinstance(a.get("rank"), int))):
                fail(f"{w}: ability without spell or key/rank")
    families = d.get("Families") or {}
    langs = {"deDE", "enUS", "frFR", "esES", "esMX", "ptBR", "ruRU"}
    for key, f in families.items():
        if not (isinstance(f.get("id"), int) and isinstance(f.get("icon"), int) and f["icon"] > 0):
            fail(f"Families[{key}]: id or icon missing")
        if set((f.get("name") or {}).keys()) != langs or not all(f["name"].values()):
            fail(f"Families[{key}]: names not in all seven languages")
        if f.get("name", {}).get("enUS") != key:
            fail(f"Families[{key}]: key is not the English name")
    for fam in sorted({e.get("family") for e in taming} | {e.get("family") for e in special if e.get("family")}):
        if fam not in families:
            fail(f"family {fam} missing in Families.lua (tools/data/build_families.py)")
    # Pet abilities (tools/data/build_pet_abilities.py)
    pets = d.get("PetAbilities") or []
    by_spell, ranks = {}, set()
    for i, p in enumerate(pets, 1):
        w = f"PetAbilities[{i}] {p.get('name')} {p.get('rank')}"
        if not (isinstance(p.get("name"), str) and isinstance(p.get("rank"), int) and isinstance(p.get("spell"), int)):
            fail(f"{w}: name, rank or spell missing")
            continue
        if p["spell"] in by_spell:
            fail(f"{w}: spell {p['spell']} duplicated")
        by_spell[p["spell"]] = p
        if (p["name"], p["rank"]) in ranks:
            fail(f"{w}: rank duplicated")
        ranks.add((p["name"], p["rank"]))
        if p.get("source") not in (None, "trainer", "tame"):
            fail(f"{w}: source {p.get('source')}")
        for key in ("level", "petLevel"):
            if p.get(key) is not None and not (isinstance(p[key], int) and 1 <= p[key] <= 60):
                fail(f"{w}: {key} {p.get(key)}")
        if p.get("families") and p.get("notFamilies"):
            fail(f"{w}: families and notFamilies at the same time")
        for fam in (p.get("families") or []) + (p.get("notFamilies") or []):
            if fam not in families:
                fail(f"{w}: family {fam} missing in Families.lua")
    for name in {p.get("name") for p in pets}:
        rs = sorted(p["rank"] for p in pets if p.get("name") == name)
        if rs != list(range(1, len(rs) + 1)):
            fail(f"PetAbilities {name}: gaps in ranks {rs}")
    for e in taming:
        for a in e.get("abilities") or []:
            p = by_spell.get(a.get("spell"))
            if a.get("spell") and not p:
                fail(f"Taming npc={e.get('npc')}: spell {a.get('spell')} missing in PetAbilities.lua")
            elif p and p.get("source") == "trainer":
                fail(f"Taming npc={e.get('npc')}: {p['name']} {p['rank']} is only sold by the pet trainer per source")
    for e in special:
        for a in e.get("abilities") or []:
            p = by_spell.get(a.get("spell"))
            if a.get("spell") and not p:
                fail(f"TamingSpecial npc={e.get('npc')}: spell {a.get('spell')} missing in PetAbilities.lua")
            elif p and p.get("source") == "trainer":
                fail(f"TamingSpecial npc={e.get('npc')}: {p['name']} {p['rank']} "
                     "is only sold by the pet trainer per source")
        if e.get("npc") not in base and not isinstance(e.get("map"), int):
            fail(f"TamingSpecial npc={e.get('npc')}: map missing (PetAbilityTamers needs it)")
    links = check_travel(d.get("Travel") or {}, sources)
    n_chains, n_quests = check_class_quests(d.get("ClassQuests") or {}, sources, trainers)
    trainer_only = sorted({p["name"] for p in pets if p.get("source") == "trainer"})
    print(f"{len(pets)} pet ability ranks, at the pet trainer: {', '.join(trainer_only)}")
    print(f"{len(trainers)} trainers, {len(taming)} taming spots, {len(special)} special pets, "
          f"{len(families)} pet families, {links} travel routes, {n_chains} class quest chains with {n_quests} quests, "
          f"{len(sources)} sources checked")
    if FAILS:
        print(f"{len(FAILS)} errors")
        sys.exit(1)
    print("All good.")


if __name__ == "__main__":
    main()
