#!/usr/bin/env python3
"""Generates the built-in class guides from their sources in tools/guides/classes/<class>.py.

Each class gets addon/MentorForever_<Class>/ with Guide.lua, TOC and license. Based on the game data in
tools/guides/gamedata.json (fetch_gamedata.py): talent trees, trainer spells with rank ID and level, and
the official client names in all languages.

What the generator does and checks itself:
- Talents: position, ranks, spell ID and names from the game data; the order is checked as in the game
  (levels 10 to 60, 5 points per row in the same tree, prerequisite fully ranked, never above the max rank).
- Trainer: every level with all ranks the class trainer offers. Default is "learn"; the source sets
  exceptions (skip, optional, note). Ranks of talent spells only if the guide picks the talent.
  Ranks not sold by the class trainer (portal trainer, book, quest) become notes.
- Texts: {Name} is replaced per language by the official name (spell, talent, racial ability, race);
  in macros {spell:Name} becomes {spell:ID}.
- Macros: only from the level at which all their spells are learned; name at most 16, text at most 255
  bytes in every language.
It also writes addon/MentorForever_Data/Talents.lua (all classes, order as on talentsforever, for the
talent link import).

Usage (same on Mac and Windows, Python 3.9+):
    python3 tools/guides/build_guides.py            # all classes with a source
    python3 tools/guides/build_guides.py warrior    # just one
Then: python3 tests/run.py
"""
import importlib.util
import json
import os
import re
import shutil
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
ROOT = os.path.dirname(os.path.dirname(HERE))
ADDON = os.path.join(ROOT, "addon")
CODES = ["de", "en", "fr", "es", "pt", "ru"]
RACES = ["HUMAN", "DWARF", "NIGHTELF", "GNOME", "ORC", "UNDEAD", "TAUREN", "TROLL", "SKYBORNE"]
DECISIONS = ("learn", "optional", "skip")
SOURCES = ("quest", "tome", "portal")  # rule decisions for ranks the class trainer does not sell
MODULE = {"WARRIOR": "Warrior", "PALADIN": "Paladin", "HUNTER": "Hunter", "ROGUE": "Rogue", "PRIEST": "Priest",
          "SHAMAN": "Shaman", "MAGE": "Mage", "WARLOCK": "Warlock", "DRUID": "Druid"}
VERSION = "1.10.4"


class GuideError(Exception):
    pass


ICON_TEXTURE = "Interface\\AddOns\\MentorForever\\Media\\Icons\\mentor.tga"


def T(**kw):
    """Text in several languages. de and en are required; a standard guide has all six."""
    return kw


def RACE_TITLE(token):
    """Title of a race note: "Race: <official name>" in all languages."""
    return T(de="Volk: {%s}" % token, en="Race: {%s}" % token, fr="Race : {%s}" % token,
             es="Raza: {%s}" % token, pt="Raça: {%s}" % token, ru="Раса: {%s}" % token)


# Lua ---------------------------------------------------------------------

def lua_str(s):
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n") + '"'


IDENT = re.compile(r"^[A-Za-z_][A-Za-z0-9_]*$")
LUA_KEYWORDS = {"do", "end", "for", "if", "in", "or", "and", "not", "nil", "then", "else", "true", "false",
                "local", "while", "repeat", "until", "return", "break", "function", "elseif", "goto"}


def to_lua(v, ind=1):
    pad = "  " * ind
    if isinstance(v, bool):
        return "true" if v else "false"
    if isinstance(v, (int, float)):
        return str(v)
    if isinstance(v, str):
        return lua_str(v)
    if isinstance(v, list):
        if all(isinstance(x, (int, str)) and not isinstance(x, bool) for x in v):
            return "{ " + ", ".join(to_lua(x) for x in v) + " }"
        return "{\n" + ",\n".join(pad + to_lua(x, ind + 1) for x in v) + "\n" + "  " * (ind - 1) + "}"
    if isinstance(v, dict):
        def key(k):
            return k if IDENT.match(k) and k not in LUA_KEYWORDS else "[" + lua_str(k) + "]"
        flat = all(isinstance(x, str) for x in v.values()) and set(v) <= set(CODES)
        if flat:
            return "{ " + ", ".join("%s = %s" % (k, to_lua(v[k])) for k in CODES if k in v) + " }"
        return ("{\n" + ",\n".join(pad + key(k) + " = " + to_lua(x, ind + 1) for k, x in v.items())
                + "\n" + "  " * (ind - 1) + "}")
    raise TypeError(type(v))


# Data --------------------------------------------------------------------

class ClassData:
    def __init__(self, game, token):
        c = game["classes"][token]
        self.token = token
        self.c = c
        self.talents = c["talents"]
        self.talent_by_en = {t["en"]: t for t in self.talents}
        self.spells = [s for s in c["spells"] if s["level"] >= 1]
        self.spell_by_en = {}
        for s in self.spells:
            self.spell_by_en.setdefault(s["en"], []).append(s)
        for lst in self.spell_by_en.values():
            lst.sort(key=lambda s: (s["rank"] == 0, s["rank"]))  # rank 0 (cosmetic variants) last
        self.talent_spells = set(c.get("talentSpells", []))
        self.races = game["races"]
        self.places = game.get("places", {})
        self.icons = {}
        for x in c["spells"] + c["talents"] + [a for r in game["races"].values() for a in r["abilities"]]:
            sid = x.get("id") or x.get("spell")
            if sid and x.get("icon"):
                self.icons.setdefault(sid, x["icon"])
        self.items = game.get("items")
        self.known_items = set(game.get("known_items", []))
        if self.items is None:
            path = os.path.join(HERE, "items.json")
            self.items = {}
            if os.path.exists(path):
                with open(path, encoding="utf-8") as f:
                    data = json.load(f)
                self.items = data["items"]
                self.known_items = {str(i) for i in data.get("known", [])}

    def place(self, en):
        if en not in self.places:
            raise GuideError("Unknown place {place:%s} (English name from Map/AreaTable, see gamedata.json places)"
                             % en)
        return self.places[en]["name"]

    def item(self, iid):
        if iid not in self.items:
            raise GuideError("Item {item:%s} missing from items.json: python3 tools/guides/fetch_gamedata.py --items"
                             % iid)
        return self.items[iid]

    def item_exists(self, iid):
        """Gear needs only the ID: the client table Item lists every item, ItemSparse (names) only some; the
        game shows the name itself (C_Item.GetItemNameByID)."""
        if iid not in self.items and iid not in self.known_items:
            raise GuideError("Item %s is not in the Forever client (Item table): python3 tools/guides/fetch_gamedata.py"
                             " --items" % iid)

    def names(self, en):
        """Official names per language for an English name (spell, talent, race, racial ability)."""
        if en in self.spell_by_en:
            return self.spell_by_en[en][0]["name"]
        if en in self.talent_by_en:
            return self.talent_by_en[en]["name"]
        for tok, r in self.races.items():
            if r["name"].get("en") == en or tok == en:
                return r["name"]
            for a in r["abilities"]:
                if a["en"] == en:
                    return a["name"]
        raise GuideError("Unknown name {%s}" % en)

    def first_id(self, en):
        if en in self.spell_by_en:
            return self.spell_by_en[en][0]["id"]
        if en in self.talent_by_en and self.talent_by_en[en].get("spell"):
            return self.talent_by_en[en]["spell"]
        for r in self.races.values():
            for a in r["abilities"]:
                if a["en"] == en and a.get("id"):
                    return a["id"]
        raise GuideError("No spell ID for {spell:%s}" % en)


# {Name} of a spell, talent, race or racial; names may contain a colon ({Shadow Word: Pain}).
# Typed placeholders ({spell:…}, {place:…}, {item:…}) are handled separately.
NAME = re.compile(r"\{(?!(?:spell|place|item):)([^{}]+)\}")


def fill(text, cd, where):
    """Replaces {Name} per language with the official name."""
    if text is None:
        return None
    if not isinstance(text, dict) or "de" not in text or "en" not in text:
        raise GuideError("%s: text needs at least de and en" % where)
    out = {}
    for code in CODES:
        if code not in text:
            continue
        def rep(m, code=code):
            names = cd.names(m.group(1))
            return names.get(code) or names.get("en")

        def rep_typed(m, code=code):
            names = cd.place(m.group(2)) if m.group(1) == "place" else cd.item(m.group(2))
            return names.get(code) or names.get("en")
        t = re.sub(r"\{(place|item):([^{}]+)\}", rep_typed, text[code])
        out[code] = NAME.sub(rep, t)
    return out


def check_races(races, cd, where):
    if races is None:
        return None
    for r in races:
        if r not in RACES:
            raise GuideError("%s: unknown race %s" % (where, r))
        if r not in cd.c["races"]:
            raise GuideError("%s: %s cannot be a %s in Forever" % (where, r, cd.token))
    return list(races)


# Build -------------------------------------------------------------------

def build(src, game):
    g = src.GUIDE
    cd = ClassData(game, g["class"])
    out = {"format": "mentor-guide", "version": 1, "id": g["id"], "class": g["class"],
           "title": fill(g["title"], cd, "title"), "author": g.get("author", "Mentor Forever"),
           "updated": g["updated"],
           # Game version the guide is based on (shown with the date, rule W2: from gamedata.json only).
           "game": game["build"]}
    if g.get("edition", 1) > 1:
        out["edition"] = g["edition"]
    if g.get("wowhead"):
        out["wowhead"] = g["wowhead"]

    # Talents
    keys = g["talents"]  # key -> (English name, note)
    talents = []
    by_key = {}
    for key, (en, note) in keys.items():
        t = cd.talent_by_en.get(en)
        if not t:
            raise GuideError("Talent %s is not in the class's tree" % en)
        item = {"key": key, "tree": t["tree"], "row": t["row"], "col": t["col"], "max": t["max"],
                "name": dict(t["name"])}
        if t.get("spell"):
            item["spell"] = t["spell"]
        if note:
            item["note"] = fill(note, cd, "talent " + key)
        talents.append(item)
        by_key[key] = (item, t)
    order = []
    for tok in g["order"].split():
        k, _, n = tok.partition(":")
        order += [k] * int(n or 1)
    if len(order) != 51:
        raise GuideError("talentOrder has %d points instead of 51" % len(order))
    per_tree, rank = {}, {}
    talent_level = {}
    for i, k in enumerate(order):
        level = 10 + i
        if k not in by_key:
            raise GuideError("Level %d: unknown talent key %s" % (level, k))
        item, t = by_key[k]
        need = (t["row"] - 1) * 5
        if per_tree.get(t["tree"], 0) < need:
            raise GuideError("Level %d: %s (row %d) needs %d points in the tree, has %d"
                             % (level, t["en"], t["row"], need, per_tree.get(t["tree"], 0)))
        if t.get("req"):
            req = cd.talent_by_en[t["req"]]
            have = sum(1 for kk in order[:i] if by_key[kk][1]["en"] == t["req"])
            if have < req["max"]:
                raise GuideError("Level %d: %s needs %s %d/%d, has %d"
                                 % (level, t["en"], t["req"], req["max"], req["max"], have))
        rank[k] = rank.get(k, 0) + 1
        if rank[k] > t["max"]:
            raise GuideError("Level %d: %s above max rank" % (level, t["en"]))
        per_tree[t["tree"]] = per_tree.get(t["tree"], 0) + 1
        talent_level.setdefault(t["en"], level)
    unused = [k for k in by_key if k not in rank]
    if unused:
        raise GuideError("Talents without a point: %s" % ", ".join(unused))
    out["talents"] = talents
    out["talentOrder"] = order

    # Trainer
    tr = g.get("trainer", {})
    rules = tr.get("spells", {})  # English name or (name, rank) -> (do, note) | do
    # Spells the class trainer does not teach the player, e.g. the hunter's pet abilities (they are in the
    # game data of the class but belong to the guide's petAbilities).
    exclude = set(tr.get("exclude", []))
    for name in list(rules) + sorted(exclude):
        en = name[0] if isinstance(name, tuple) else name
        if en not in cd.spell_by_en:
            raise GuideError("Trainer rule for unknown spell %s" % en)
    levels = {}
    for s in cd.spells:
        if s.get("book") is False or s["en"] in exclude:
            continue
        level = s["level"]
        if s["en"] in cd.talent_spells:
            if s["en"] not in talent_level or s.get("nt") == 3:
                continue  # talent spell: rank 1 comes with the talent, higher ranks only with the talent
            if tr.get("ranks_after_talent"):
                # list a higher rank at the talent's level when the game data has it earlier (it can only be
                # bought once the talent is there); without the flag the source explains it in a note (mage)
                level = max(level, talent_level[s["en"]])
        rule = rules.get((s["en"], s["rank"]), rules.get(s["en"], "learn"))
        if isinstance(rule, str):
            rule = (rule, None)
        do, note = rule
        if do in SOURCES or s.get("nt") in (1, 2, 4) or s.get("ns") == "quest":
            # not sold by the class trainer: becomes a note with the spell name. The rule "quest"/"tome"/"portal"
            # sets the source when the game data does not know it (evidence goes into the note).
            where = do.upper() if do in SOURCES else {1: "PORTAL", 2: "TOME", 4: "UNKNOWN"}.get(s.get("nt"), "QUEST")
            if do == "skip" and note is None:
                continue
            info = src.SOURCE_TEXT[where] if hasattr(src, "SOURCE_TEXT") else DEFAULT_SOURCE_TEXT[where]
            text = {c: info[c].replace("%s", cd.names(s["en"]).get(c) or s["name"]["en"]) for c in CODES if c in info}
            if note:
                n = fill(note, cd, s["en"])
                text = {c: text[c] + " " + n.get(c, n["en"]) for c in text}
            item = {"do": "info", "note": text}
        else:
            if do not in DECISIONS:
                raise GuideError("%s: unknown decision %s" % (s["en"], do))
            item = {"do": do, "spells": [s["id"]]}
            if do != "learn" and not note:
                raise GuideError("%s rank %d: %s needs a reason (note)" % (s["en"], s["rank"], do))
            if note:
                item["note"] = fill(note, cd, s["en"])
        if s.get("races"):
            item["races"] = check_races(s["races"], cd, s["en"])
        levels.setdefault(level, []).append(item)
    for entry in tr.get("info", []):
        level, text = entry[0], entry[1]
        races = entry[2] if len(entry) > 2 else None
        item = {"do": "info", "note": fill(text, cd, "info %d" % level)}
        if races:
            item["races"] = check_races(races, cd, "info %d" % level)
        levels.setdefault(level, []).append(item)
    out["trainer"] = []
    for level in sorted(levels):
        items = levels[level]
        if len(items) > 30:
            raise GuideError("Level %d: %d trainer entries (at most 30)" % (level, len(items)))
        out["trainer"].append({"level": level, "items": items})
    if g.get("petAbilities"):
        out["petAbilities"] = build_pet_abilities(g["petAbilities"], cd)

    # when is a spell available? trainer (learn) or talent
    known_at = {}
    for s in cd.spells:
        known_at.setdefault(s["en"], s["level"])
    for en, lv in talent_level.items():
        known_at[en] = lv

    # Macros
    macros = []
    keys_seen = set()
    for m in g.get("macros", []):
        where = "macro " + m["key"]
        body = m["body"]
        needs = 1
        def rep(mm):
            nonlocal needs
            en = mm.group(1)
            if en in known_at:
                needs = max(needs, known_at[en])
            return "{spell:%d}" % cd.first_id(en)
        body_ids = re.sub(r"\{spell:([^{}]+)\}", lambda mm: mm.group(0) if mm.group(1).isdigit() else rep(mm), body)
        if m["level"] < needs:
            raise GuideError("%s from level %d, but needs level %d" % (where, m["level"], needs))
        name = fill(m["name"], cd, where)
        for code, n in name.items():
            if len(n.encode("utf-8")) > 16:
                raise GuideError("%s: name \"%s\" (%s) longer than 16 bytes" % (where, n, code))
        for code in CODES:
            final = re.sub(r"\{spell:(\d+)\}", lambda mm, code=code: spell_name_by_id(cd, int(mm.group(1)), code),
                           body_ids)
            if len(final.encode("utf-8")) > 255:
                raise GuideError("%s: text in %s longer than 255 bytes (%d)"
                                 % (where, code, len(final.encode("utf-8"))))
        item = {"key": m["key"], "level": m["level"], "name": name, "body": body_ids}
        if m.get("icon"):
            item["icon"] = m["icon"]
        else:
            # default: icon of the first spell in the macro (FileDataID from the client)
            first = re.search(r"\{spell:(\d+)\}", body_ids)
            if first and cd.icons.get(int(first.group(1))):
                item["icon"] = cd.icons[int(first.group(1))]
        if m.get("replaces"):
            if m["replaces"] not in keys_seen:
                raise GuideError("%s replaces unknown %s" % (where, m["replaces"]))
            item["replaces"] = m["replaces"]
        item["note"] = fill(m["note"], cd, where)
        if m.get("races"):
            item["races"] = check_races(m["races"], cd, where)
        keys_seen.add(m["key"])
        macros.append(item)
    out["macros"] = macros

    tips = []
    for entry in g.get("tips", []):
        item = {"level": entry[0], "text": fill(entry[1], cd, "tip %d" % entry[0])}
        if len(entry) > 2 and entry[2]:
            item["races"] = check_races(entry[2], cd, "tip %d" % entry[0])
        tips.append(item)
    tips.sort(key=lambda t: t["level"])
    out["tips"] = tips
    notes = []
    for entry in g.get("notes", []):
        item = {"title": fill(entry[0], cd, "note"), "text": fill(entry[1], cd, "note")}
        if len(entry) > 2 and entry[2]:
            item["races"] = check_races(entry[2], cd, "note")
        notes.append(item)
    out["notes"] = notes
    if g.get("playstyle"):
        out["playstyle"] = build_playstyle(g["playstyle"], cd)
    return out, cd


def build_pet_abilities(levels, cd):
    """Hunter: what to teach the pet per level, in the guide format ({"level", "items": [{"do", "spells", "note"}]}).
    Spell IDs must be ranks of the class's game data; notes get the usual {Name} replacement."""
    ids = {s["id"] for s in cd.spells}
    out, last = [], 0
    for lv in levels:
        if not (1 <= lv["level"] <= 60) or lv["level"] <= last:
            raise GuideError("petAbilities: level %s out of order (1-60, ascending)" % lv["level"])
        last = lv["level"]
        items = []
        for it in lv["items"]:
            where = "petAbilities %d" % lv["level"]
            if it["do"] not in DECISIONS:
                raise GuideError("%s: unknown decision %s" % (where, it["do"]))
            bad = [sid for sid in it["spells"] if sid not in ids]
            if bad or not it["spells"]:
                raise GuideError("%s: spell IDs not in the game data: %s" % (where, bad or "none"))
            item = {"do": it["do"], "spells": list(it["spells"])}
            if it.get("note"):
                item["note"] = fill(it["note"], cd, where)
            items.append(item)
        out.append({"level": lv["level"], "items": items})
    return out


# Playstyle tab (1.7.0): the keys must match Core/Format.lua (PLAYSTYLE_STATS, GEAR_SLOTS, GEAR_HOW).
STAT_KEYS = ("STR", "AGI", "STA", "INT", "SPI", "AP", "RAP", "SP", "SPELLDMG", "HEAL", "HIT", "SPELLHIT", "CRIT",
             "SPELLCRIT", "HASTE", "MP5", "DEF", "DODGE", "PARRY", "BLOCK", "ARMOR", "WEAPONDPS", "WEAPONSKILL",
             "FIRERES", "NATURERES", "FROSTRES", "SHADOWRES", "ARCANERES")
GEAR_SLOTS = ("HEAD", "NECK", "SHOULDER", "BACK", "CHEST", "WRIST", "HANDS", "WAIST", "LEGS", "FEET", "FINGER",
              "TRINKET", "MAINHAND", "OFFHAND", "TWOHAND", "SHIELD", "HOLDABLE", "RANGED", "RELIC")
GEAR_HOW = ("drop", "quest", "craft", "vendor", "reputation", "world", "pvp")
SOURCE_NAME = re.compile(r"^[A-Za-z0-9 .'&()-]{2,40}$")


def spell_ids_in(text, cd):
    """IDs of the spells a text names as {Name}, in order, for the icons of a rotation entry."""
    ids = []
    for en in NAME.findall(text.get("en", "")):
        try:
            sid = cd.first_id(en)
        except GuideError:
            continue  # races and talents without a spell
        if sid not in ids:
            ids.append(sid)
    return ids[:8]


def build_playstyle(ps, cd):
    """Checks and converts the playstyle part of a source (see tools/guides/README.md)."""
    unknown = set(ps) - {"about", "phases", "stats", "gear", "sources"}
    if unknown:
        raise GuideError("playstyle: unknown fields %s" % ", ".join(sorted(unknown)))
    out = {"about": fill(ps["about"], cd, "playstyle.about")}
    phases, last = [], 0
    for entry in ps.get("phases", []):
        level, title, text = entry[:3]
        if not (1 <= level <= 60) or level < last:
            raise GuideError("playstyle.phases: level %s out of order (1-60, ascending)" % level)
        last = level
        where = "phase %d" % level
        item = {"level": level, "title": fill(title, cd, where), "text": fill(text, cd, where)}
        # icons: from the {Name} placeholders in the English text, or listed as a 4th element (English names)
        ids = [cd.first_id(en) for en in entry[3]] if len(entry) > 3 else spell_ids_in(text, cd)
        if ids:
            item["spells"] = ids
        phases.append(item)
    out["phases"] = phases
    stats = []
    for entry in ps.get("stats", []):
        level, order = entry[0], entry[1]
        note = entry[2] if len(entry) > 2 else None
        title = entry[3] if len(entry) > 3 else None
        bad = [k for k in order if k not in STAT_KEYS]
        if bad or not order or len(set(order)) != len(order):
            raise GuideError("playstyle.stats %d: unknown or repeated stat keys %s" % (level, bad or order))
        item = {"level": level, "order": list(order)}
        if note:
            item["note"] = fill(note, cd, "stats %d" % level)
        if title:
            item["title"] = fill(title, cd, "stats %d" % level)
        stats.append(item)
    out["stats"] = stats
    gear = []
    for gi, grp in enumerate(ps.get("gear", [])):
        where = "playstyle.gear[%d]" % (gi + 1)
        items = []
        for it in grp["items"]:
            w = "%s %s" % (where, it.get("item"))
            if it["slot"] not in GEAR_SLOTS:
                raise GuideError("%s: unknown slot %s" % (w, it["slot"]))
            if it.get("how") and it["how"] not in GEAR_HOW:
                raise GuideError("%s: unknown source kind %s" % (w, it["how"]))
            for iid in [it["item"]] + list(it.get("alt", [])):
                cd.item_exists(str(iid))  # must exist in the Forever client (items.json)
            item = {"slot": it["slot"], "item": it["item"]}
            if it.get("alt"):
                item["alt"] = list(it["alt"])
            if it.get("place"):
                item["place"] = dict(cd.place(it["place"]))
            if it.get("how"):
                item["how"] = it["how"]
            if it.get("note"):
                item["note"] = fill(it["note"], cd, w)
            if it.get("derived"):
                item["derived"] = True
            items.append(item)
        gear.append({"level": grp["level"], "title": fill(grp["title"], cd, where), "items": items})
    out["gear"] = gear
    sources = list(ps.get("sources", []))
    for name in sources:
        if not SOURCE_NAME.match(name):
            raise GuideError("playstyle.sources: \"%s\" is not a plain source name (no links)" % name)
    out["sources"] = sources
    return out


def spell_name_by_id(cd, sid, code):
    for lst in cd.spell_by_en.values():
        for s in lst:
            if s["id"] == sid:
                return s["name"].get(code) or s["name"]["en"]
    for t in cd.talents:
        if t.get("spell") == sid:
            return t["name"].get(code) or t["name"]["en"]
    for r in cd.races.values():
        for a in r["abilities"]:
            if a.get("id") == sid:
                return a["name"].get(code) or a["name"]["en"]
    return "?" * 20


DEFAULT_SOURCE_TEXT = {
    "PORTAL": T(de="%s gibt es nicht beim Klassenlehrer, sondern beim Portallehrer in der Hauptstadt.",
                en="%s is not sold by the class trainer but by the portal trainer in your capital.",
                fr="%s n’est pas vendu par le maître de classe, mais par le maître des portails de votre capitale.",
                es="%s no lo enseña el instructor de clase, sino el instructor de portales de tu capital.",
                pt="%s não é ensinado pelo instrutor de classe, e sim pelo instrutor de portais da sua capital.",
                ru="%s преподает не учитель класса, а учитель порталов в вашей столице."),
    "TOME": T(de="%s gibt es nicht beim Lehrer: es kommt aus einem Buch, einer Quest oder als Beute.",
              en="%s is not sold by the trainer: it comes from a book, a quest or a drop.",
              fr="%s n’est pas vendu par le maître : il s’obtient par un livre, une quête ou un butin.",
              es="%s no lo enseña el instructor: se obtiene de un libro, una misión o un botín.",
              pt="%s não é ensinado pelo instrutor: vem de um livro, uma missão ou um saque.",
              ru="%s не продается у учителя: его дает книга, задание или добыча."),
    "QUEST": T(de="%s lernst du über eine Klassenquest, nicht beim Lehrer.",
               en="%s is learned from a class quest, not from the trainer.",
               fr="%s s’apprend par une quête de classe, pas auprès du maître.",
               es="%s se aprende con una misión de clase, no con el instructor.",
               pt="%s é aprendido em uma missão de classe, não com o instrutor.",
               ru="%s изучается в классовом задании, а не у учителя."),
    "UNKNOWN": T(de="%s gibt es nicht beim Klassenlehrer; wo man es lernt, ist noch zu prüfen.",
                 en="%s is not sold by the class trainer; where to learn it is still to be checked.",
                 fr="%s n’est pas vendu par le maître de classe ; où l’apprendre reste à vérifier.",
                 es="%s no lo enseña el instructor de clase; dónde se aprende está por comprobar.",
                 pt="%s não é ensinado pelo instrutor de classe; onde aprender ainda precisa ser verificado.",
                 ru="%s не продается у учителя класса; где его изучить, еще нужно проверить."),
}


def guide_body(value):
    """The RegisterGuide call of a Guide.lua as the generator writes it (the tests compare against this)."""
    text = "MentorForever.RegisterGuide(" + to_lua(value) + ")\n"
    # The stamp names the game version the guide was written for; it is data, not a version check (rule W2).
    return re.sub(r'^(  game = "[^"]+",)$', r"\1 -- rule W2: game version this guide is based on", text,
                  count=1, flags=re.M)


def write_lua(path, header, value):
    with open(path, "w", encoding="utf-8", newline="\n") as f:
        f.write(header)
        f.write(guide_body(value))


def write_module(g, cd, src):
    folder = "MentorForever_" + MODULE[g["class"]]
    path = os.path.join(ADDON, folder)
    os.makedirs(path, exist_ok=True)
    header = ("-- Mentor Forever: %s\n"
              "-- Generated by tools/guides/build_guides.py from tools/guides/classes/%s.py; do not edit by hand.\n"
              "-- Talents and trainer spells: talentsforever.com (CC BY 4.0); names from the WoW Forever client.\n"
              % (g["title"]["de"], os.path.basename(src.__file__)[:-3]))
    write_lua(os.path.join(path, "Guide.lua"), header, g)
    if getattr(src, "KEEP_TOC", False):
        return folder  # the module has more files than the guide and keeps its own TOC and license
    names = cd.c["name"]
    toc = ["## Interface: 16001",
           "## Title: Mentor Forever – %s" % names["en"]]
    for code, loc in (("de", "deDE"), ("fr", "frFR"), ("es", "esES"), ("es", "esMX"), ("pt", "ptBR"), ("ru", "ruRU")):
        toc.append("## Title-%s: Mentor Forever – %s" % (loc, names[code]))
    toc += ["## Notes: %s guide for Mentor Forever. Loaded when needed." % names["en"],
            "## Notes-deDE: %s-Guide für Mentor Forever. Wird bei Bedarf geladen." % names["de"],
            "## Author: DocCr0c",
            "## X-License: GPL-3.0-only",
            "## Version: " + VERSION,
            "## IconTexture: " + ICON_TEXTURE,
            "## Dependencies: MentorForever",
            "## LoadOnDemand: 1",
            "",
            "Guide.lua",
            ""]
    with open(os.path.join(path, folder + ".toc"), "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(toc))
    shutil.copyfile(os.path.join(ADDON, "MentorForever_Hunter", "LICENSE.txt"), os.path.join(path, "LICENSE.txt"))
    return folder


def write_talent_table(game):
    """MentorForever_Data/Talents.lua: all talents per class in talentsforever's order."""
    lines = ["-- Mentor Forever – talent trees of all classes for the talent link import.",
             "-- Generated by tools/guides/build_guides.py; do not edit by hand.",
             "-- Source: talentsforever.com data.json (CC BY 4.0), same order as there (= digits in the link).",
             "-- spell = spell ID of the talent definition in the client (WoW Forever %s); nil if server hotfix only."
             % game["build"],
             "",
             "MentorForever_Data = MentorForever_Data or {}",
             "MentorForever_Data.Talents = {"]
    for token in MODULE:
        c = game["classes"][token]
        lines.append("  %s = {" % token)
        for ti in range(1, 4):
            lines.append("    { -- %s" % c["trees"][ti - 1])
            for t in c["talents"]:
                if t["tree"] != ti:
                    continue
                spell = (", spell = %d" % t["spell"]) if t.get("spell") else ""
                lines.append("      { name = %s, row = %d, col = %d, max = %d%s },"
                             % (lua_str(t["en"]), t["row"], t["col"], t["max"], spell))
            lines.append("    },")
        lines.append("  },")
    lines.append("}")
    path = os.path.join(ADDON, "MentorForever_Data", "Talents.lua")
    with open(path, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(lines) + "\n")


def load_source(name):
    path = os.path.join(HERE, "classes", name + ".py")
    spec = importlib.util.spec_from_file_location("guide_" + name, path)
    mod = importlib.util.module_from_spec(spec)
    sys.modules["guide_" + name] = mod
    spec.loader.exec_module(mod)
    return mod


def main():
    with open(os.path.join(HERE, "gamedata.json"), encoding="utf-8") as f:
        game = json.load(f)
    want = [w.lower() for w in sys.argv[1:]]
    names = sorted(n[:-3] for n in os.listdir(os.path.join(HERE, "classes"))
                   if n.endswith(".py") and not n.startswith("_"))
    unknown = [w for w in want if w not in names]
    if unknown:
        # e.g. "hunter": its Guide.lua is maintained by hand, there is no source to build from
        print("ERROR: no guide source for %s (known: %s)" % (", ".join(unknown), ", ".join(names)))
        return 1
    if want:
        names = [n for n in names if n in want]
    failed = 0
    for n in names:
        src = load_source(n)
        try:
            g, cd = build(src, game)
        except GuideError as e:
            print("ERROR %s: %s" % (n, e))
            failed += 1
            continue
        folder = write_module(g, cd, src)
        n_items = sum(len(lv["items"]) for lv in g["trainer"])
        print("%s: %d trainer levels, %d entries, %d macros, %d tips, %d notes -> addon/%s"
              % (n, len(g["trainer"]), n_items, len(g["macros"]), len(g["tips"]), len(g["notes"]), folder))
    write_talent_table(game)
    print("addon/MentorForever_Data/Talents.lua written")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
