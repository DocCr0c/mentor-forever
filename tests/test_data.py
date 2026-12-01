#!/usr/bin/env python3
"""Prüft das Datenmodul MentorForever_Data außerhalb des Spiels mit Lua 5.1 (lupa).

Aufruf:  python3 tests/test_data.py
Voraussetzung: pip install lupa
Lädt Trainers.lua, Taming.lua, TamingRanks.lua, TamingSpecial.lua, PetAbilities.lua, Families.lua, Travel.lua in der Reihenfolge der TOC und prüft jeden Eintrag gegen das
Format aus docs/mentor/schnittstellen.md (Abschnitt „Daten-Modul“).
"""
import pathlib
import sys

from lupa.lua51 import LuaRuntime

ROOT = pathlib.Path(__file__).resolve().parent.parent
DATA = ROOT / "addon" / "MentorForever_Data"
CLASSES = {"WARRIOR", "PALADIN", "HUNTER", "ROGUE", "PRIEST", "SHAMAN", "MAGE", "WARLOCK", "DRUID"}
FACTIONS = {"Alliance", "Horde", "Neutral"}
# UiMapIDs der Zonen im Forever-Client 1.60.1.71139 (UiMap, Typ Zone)
MAPS = (set(range(1411, 1459)) - {1414, 1415}) | {2482, 2521, 2548, 2652, 2665}
FAMILIES = {"Bat", "Bear", "Boar", "Carrion Bird", "Cat", "Crab", "Crocolisk", "Fox", "Gorilla", "Hyena", "Owl",
            "Bird of Prey", "Raptor", "Scorpid", "Spider", "Tallstrider", "Turtle", "Wind Serpent", "Wolf",
            "Core Hound"}
TRAINER_KEYS = {"npc", "kind", "class", "faction", "map", "x", "y", "name", "src", "loc", "check", "verified", "starter"}
TAMING_KEYS = {"npc", "family", "minLevel", "maxLevel", "faction", "map", "x", "y", "spots", "abilities",
               "name", "src", "loc", "check", "verified", "starter"}
SPECIAL_KEYS = TAMING_KEYS - {"starter"} | {"tags", "note"}
TAGS = {"rare", "elite", "look", "ability", "exotic", "new"}
NOTE_CODES = {"de", "en", "fr", "es", "pt", "ru"}
FAILS = []


def fail(msg):
    FAILS.append(msg)
    print("  FEHLER:", msg)


def to_py(v):
    if hasattr(v, "items"):
        d = dict(v.items())
        if d and set(d) == set(range(1, len(d) + 1)):
            return [to_py(d[i]) for i in range(1, len(d) + 1)]
        return {k: to_py(x) for k, x in d.items()}
    return v


def load():
    toc = (DATA / "MentorForever_Data.toc").read_text(encoding="utf-8")
    files = [l.strip() for l in toc.splitlines() if l.strip() and not l.startswith("#")]
    assert "## LoadOnDemand: 1" in toc and "## Dependencies: MentorForever" in toc and "## Interface: 16001" in toc, "TOC unvollständig"
    lua = LuaRuntime(unpack_returned_tuples=True)
    for f in files:
        code = (DATA / f).read_text(encoding="utf-8")
        err = lua.eval("function(c, n) local f, e = loadstring(c, n) if not f then return e end local ok, e2 = pcall(f) if not ok then return e2 end end")(code, "@" + f)
        if err:
            raise SystemExit("Lua-Fehler in %s: %s" % (f, err))
    return to_py(lua.globals().MentorForever_Data)


def check_place(where, e):
    if "spots" in e:
        if not isinstance(e["spots"], list) or not e["spots"]:
            fail(f"{where}: spots leer")
            return
        pts = e["spots"]
    else:
        pts = [e]
    for p in pts:
        if p.get("map") not in MAPS:
            fail(f"{where}: unbekannte Karte {p.get('map')}")
        for k in ("x", "y"):
            v = p.get(k)
            if not isinstance(v, (int, float)) or not 0 < v < 1:
                fail(f"{where}: {k}={v} nicht zwischen 0 und 1")


def check_common(where, e, sources, keys):
    for k in e:
        if k not in keys:
            fail(f"{where}: unbekanntes Feld {k}")
    if not isinstance(e.get("npc"), int) or e["npc"] <= 0:
        fail(f"{where}: npc fehlt")
    if e.get("faction") is not None and e["faction"] not in FACTIONS:
        fail(f"{where}: faction {e['faction']}")
    if e.get("map") not in MAPS:
        fail(f"{where}: map fehlt oder unbekannt")
    for k in ("src", "loc"):
        if k in e and e[k] not in sources:
            fail(f"{where}: Quelle {e[k]} nicht in Sources")
    if "src" not in e:
        fail(f"{where}: src fehlt")
    name = e.get("name") or {}
    if not isinstance(name.get("enUS"), str) or not name["enUS"]:
        fail(f"{where}: name.enUS fehlt")
    if e.get("verified"):
        fail(f"{where}: verified darf erst nach Bestätigung im Spiel gesetzt werden")
    check_place(where, e)


TRAVEL_KINDS = {"boat", "zeppelin", "skycutter", "tram", "portal"}
LINK_KEYS = {"kind", "faction", "oneway", "a", "b", "src", "loc", "check"}


def check_travel(t, sources):
    """Reisewege für „Lehrer finden“: belegte Verbindungen (mindestens zwei Quellen), gültige Anlegestellen."""
    links = t.get("Links") or []
    if not links:
        fail("Travel.Links fehlt")
    for i, e in enumerate(links, 1):
        w = f"Travel.Links[{i}]"
        for k in e:
            if k not in LINK_KEYS:
                fail(f"{w}: unbekanntes Feld {k}")
        if e.get("kind") not in TRAVEL_KINDS:
            fail(f"{w}: kind {e.get('kind')}")
        if e.get("faction") is not None and e["faction"] not in ("Alliance", "Horde"):
            fail(f"{w}: faction {e['faction']}")
        src = e.get("src") or []
        if len(src) < 2 or any(s not in sources for s in src):
            fail(f"{w}: braucht mindestens zwei Quellen aus Sources, hat {src}")
        if "loc" in e and e["loc"] not in sources:
            fail(f"{w}: loc {e['loc']} nicht in Sources")
        for side in ("a", "b"):
            p = e.get(side) or []
            if not p or p[0] not in MAPS:
                fail(f"{w}.{side}: Karte fehlt oder unbekannt")
            if len(p) not in (1, 3) or any(not 0 < v < 1 for v in p[1:]):
                fail(f"{w}.{side}: Ort {p}")
            if len(p) == 1 and side == "a":
                fail(f"{w}: Abfahrt braucht Koordinaten")
            if len(p) == 1 and not e.get("check"):
                fail(f"{w}: Ankunft ohne Koordinaten nur mit check")
    for m, r in (t.get("Landmass") or {}).items():
        if m not in MAPS or not (isinstance(r, str) or isinstance(r, dict) and 0 < r.get("at", 0) < 1 and r.get("low") and r.get("high")):
            fail(f"Travel.Landmass[{m}]: {r}")
    for m, r in (t.get("ZoneLevels") or {}).items():
        if m not in MAPS or not isinstance(r, list) or not 1 <= len(r) <= 2 or not all(1 <= v <= 60 for v in r) or r != sorted(r):
            fail(f"Travel.ZoneLevels[{m}]: {r}")
    return len(links)


def main():
    d = load()
    print("Datenmodul: Version", d.get("version"))
    sources = d.get("Sources") or {}
    for k, s in sources.items():
        if not s.get("name") or not s.get("url", "").startswith("https://") or not s.get("date"):
            fail(f"Sources.{k}: name, url oder date fehlt")
    trainers = d.get("Trainers") or []
    seen = set()
    for i, e in enumerate(trainers, 1):
        w = f"Trainers[{i}] npc={e.get('npc')}"
        check_common(w, e, sources, TRAINER_KEYS)
        if e.get("kind") not in ("class", "pet"):
            fail(f"{w}: kind {e.get('kind')}")
        if e.get("kind") == "class" and e.get("class") not in CLASSES:
            fail(f"{w}: class {e.get('class')}")
        if e.get("kind") == "pet" and "class" in e:
            fail(f"{w}: Tierlehrer ohne class")
        key = (e.get("npc"), e.get("kind"))
        if key in seen:
            fail(f"{w}: doppelt")
        seen.add(key)
    # Jede Klasse braucht Lehrer für beide Fraktionen (Forever: alle 9 Klassen auf beiden Seiten)
    for c in sorted(CLASSES):
        for f in ("Alliance", "Horde"):
            n = sum(1 for e in trainers if e.get("class") == c and e.get("faction") in (f, "Neutral", None))
            if n == 0:
                fail(f"kein {c}-Lehrer für {f}")
            full = sum(1 for e in trainers if e.get("class") == c and e.get("faction") in (f, "Neutral", None) and not e.get("starter"))
            if full == 0:
                print(f"  HINWEIS: {c} für {f} hat nur Startgebiets-Lehrer")
    for f in ("Alliance", "Horde"):
        if not any(e.get("kind") == "pet" and e.get("faction") in (f, "Neutral", None) for e in trainers):
            fail(f"kein Tierlehrer für {f}")
    taming = d.get("Taming") or []
    seen = set()
    for i, e in enumerate(taming, 1):
        w = f"Taming[{i}] npc={e.get('npc')}"
        check_common(w, e, sources, TAMING_KEYS)
        if e.get("family") not in FAMILIES:
            fail(f"{w}: family {e.get('family')}")
        lo, hi = e.get("minLevel"), e.get("maxLevel")
        if not (isinstance(lo, int) and isinstance(hi, int) and 1 <= lo <= hi <= 63):
            fail(f"{w}: Stufen {lo}-{hi}")
        ab = e.get("abilities") or []
        if not ab:
            fail(f"{w}: abilities leer")
        if e.get("starter"):
            fail(f"{w}: starter gibt es nur bei Lehrern")
        for a in ab:
            if not (isinstance(a.get("spell"), int) or (isinstance(a.get("key"), str) and isinstance(a.get("rank"), int))):
                fail(f"{w}: Fähigkeit ohne spell oder key/rank")
        if e.get("npc") in seen:
            fail(f"{w}: doppelt")
        seen.add(e.get("npc"))
    # Besondere Tiere: allein stehend wie Taming, oder nur npc/tags/note zu einem Taming-Eintrag
    base = {e.get("npc"): e for e in taming}
    special = d.get("TamingSpecial") or []
    seen = set()
    for i, s in enumerate(special, 1):
        w = f"TamingSpecial[{i}] npc={s.get('npc')}"
        for k in s:
            if k not in SPECIAL_KEYS:
                fail(f"{w}: unbekanntes Feld {k}")
        tags = s.get("tags") or []
        if not tags or any(t not in TAGS for t in tags) or len(set(tags)) != len(tags):
            fail(f"{w}: tags {tags}")
        if tags == ["elite"]:
            fail(f"{w}: elite nur zusammen mit einer anderen Besonderheit")
        note = s.get("note") or {}
        if set(note) - NOTE_CODES or not all(note.get(c) for c in NOTE_CODES):
            fail(f"{w}: note nicht in allen sechs Textsprachen ({sorted(note)})")
        if any("|" in v for v in note.values()):
            fail(f"{w}: note enthält |")
        if s.get("npc") in seen:
            fail(f"{w}: doppelt")
        seen.add(s.get("npc"))
        e = dict(base.get(s.get("npc"), {}))
        e.update(s)
        e.pop("tags", None), e.pop("note", None)
        check_common(w, e, sources, TAMING_KEYS)
        if e.get("family") not in FAMILIES:
            fail(f"{w}: family {e.get('family')}")
        lo, hi = e.get("minLevel"), e.get("maxLevel")
        if not (isinstance(lo, int) and isinstance(hi, int) and 1 <= lo <= hi <= 63):
            fail(f"{w}: Stufen {lo}-{hi}")
        for a in e.get("abilities") or []:
            if not (isinstance(a.get("spell"), int) or (isinstance(a.get("key"), str) and isinstance(a.get("rank"), int))):
                fail(f"{w}: Fähigkeit ohne spell oder key/rank")
    families = d.get("Families") or {}
    langs = {"deDE", "enUS", "frFR", "esES", "esMX", "ptBR", "ruRU"}
    for key, f in families.items():
        if not (isinstance(f.get("id"), int) and isinstance(f.get("icon"), int) and f["icon"] > 0):
            fail(f"Families[{key}]: id oder icon fehlt")
        if set((f.get("name") or {}).keys()) != langs or not all(f["name"].values()):
            fail(f"Families[{key}]: Namen nicht in allen sieben Sprachen")
        if f.get("name", {}).get("enUS") != key:
            fail(f"Families[{key}]: Schlüssel ist nicht der englische Name")
    for fam in sorted({e.get("family") for e in taming} | {e.get("family") for e in special if e.get("family")}):
        if fam not in families:
            fail(f"Familie {fam} fehlt in Families.lua (tools/data/build_families.py)")
    # Begleiter-Fähigkeiten (tools/data/build_pet_abilities.py)
    pets = d.get("PetAbilities") or []
    by_spell, ranks = {}, set()
    for i, p in enumerate(pets, 1):
        w = f"PetAbilities[{i}] {p.get('name')} {p.get('rank')}"
        if not (isinstance(p.get("name"), str) and isinstance(p.get("rank"), int) and isinstance(p.get("spell"), int)):
            fail(f"{w}: name, rank oder spell fehlt")
            continue
        if p["spell"] in by_spell:
            fail(f"{w}: Zauber {p['spell']} doppelt")
        by_spell[p["spell"]] = p
        if (p["name"], p["rank"]) in ranks:
            fail(f"{w}: Rang doppelt")
        ranks.add((p["name"], p["rank"]))
        if p.get("source") not in (None, "trainer", "tame"):
            fail(f"{w}: source {p.get('source')}")
        for key in ("level", "petLevel"):
            if p.get(key) is not None and not (isinstance(p[key], int) and 1 <= p[key] <= 60):
                fail(f"{w}: {key} {p.get(key)}")
        if p.get("families") and p.get("notFamilies"):
            fail(f"{w}: families und notFamilies zugleich")
        for fam in (p.get("families") or []) + (p.get("notFamilies") or []):
            if fam not in families:
                fail(f"{w}: Familie {fam} fehlt in Families.lua")
    for name in {p.get("name") for p in pets}:
        rs = sorted(p["rank"] for p in pets if p.get("name") == name)
        if rs != list(range(1, len(rs) + 1)):
            fail(f"PetAbilities {name}: Ränge lückenhaft {rs}")
    for e in taming:
        for a in e.get("abilities") or []:
            p = by_spell.get(a.get("spell"))
            if a.get("spell") and not p:
                fail(f"Taming npc={e.get('npc')}: Zauber {a.get('spell')} fehlt in PetAbilities.lua")
            elif p and p.get("source") == "trainer":
                fail(f"Taming npc={e.get('npc')}: {p['name']} {p['rank']} gibt es laut Quelle nur beim Tierlehrer")
    for e in special:
        for a in e.get("abilities") or []:
            p = by_spell.get(a.get("spell"))
            if a.get("spell") and not p:
                fail(f"TamingSpecial npc={e.get('npc')}: Zauber {a.get('spell')} fehlt in PetAbilities.lua")
            elif p and p.get("source") == "trainer":
                fail(f"TamingSpecial npc={e.get('npc')}: {p['name']} {p['rank']} gibt es laut Quelle nur beim Tierlehrer")
        if e.get("npc") not in base and not isinstance(e.get("map"), int):
            fail(f"TamingSpecial npc={e.get('npc')}: map fehlt (PetAbilityTamers braucht sie)")
    links = check_travel(d.get("Travel") or {}, sources)
    trainer_only = sorted({p["name"] for p in pets if p.get("source") == "trainer"})
    print(f"{len(pets)} Ränge von Begleiter-Fähigkeiten, beim Tierlehrer: {', '.join(trainer_only)}")
    print(f"{len(trainers)} Lehrer, {len(taming)} Zähm-Orte, {len(special)} besondere Tiere, {len(families)} Tierfamilien, "
          f"{links} Reisewege, {len(sources)} Quellen geprüft")
    if FAILS:
        print(f"{len(FAILS)} Fehler")
        sys.exit(1)
    print("Alles in Ordnung.")


if __name__ == "__main__":
    main()
