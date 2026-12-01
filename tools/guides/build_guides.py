#!/usr/bin/env python3
"""Erzeugt die eingebauten Klassen-Guides aus ihren Quellen in tools/guides/classes/<klasse>.py.

Je Klasse entsteht addon/MentorForever_<Klasse>/ mit Guide.lua, TOC und Lizenz. Grundlage sind die
Spieldaten aus tools/guides/gamedata.json (fetch_gamedata.py): Talentbäume, Lehrerzauber mit Rang-ID
und Stufe und die offiziellen Namen aus dem Client in allen Sprachen.

Was der Generator selbst erledigt und prüft:
- Talente: Lage, Ränge, spell-ID und Namen aus den Spieldaten; die Reihenfolge wird wie im Spiel geprüft
  (Stufe 10 bis 60, 5 Punkte je Reihe im selben Baum, Voraussetzung voll ausgebaut, nie über dem Höchstrang).
- Lehrer: jede Stufe mit allen Rängen, die der Klassenlehrer anbietet. Standard ist "learn", die Quelle legt
  Ausnahmen fest (skip, optional, note). Ränge von Talentzaubern nur, wenn das Talent im Guide gewählt ist.
  Ränge, die es nicht beim Klassenlehrer gibt (Portal-Lehrer, Buch, Quest), werden Hinweise.
- Texte: {Name} wird je Sprache durch den offiziellen Namen ersetzt (Zauber, Talent, Volksfähigkeit, Volk);
  in Makros wird {spell:Name} zu {spell:ID}.
- Makros: nur ab der Stufe, auf der alle Zauber gelernt sind; Name höchstens 16, Text höchstens 255 Zeichen
  in jeder Sprache.
Außerdem schreibt er addon/MentorForever_Data/Talents.lua (alle Klassen, Reihenfolge wie talentsforever,
für den Talent-Link-Import).

Aufruf (Mac und Windows gleich, Python 3.9+):
    python3 tools/guides/build_guides.py            # alle Klassen mit Quelle
    python3 tools/guides/build_guides.py warrior    # nur eine
Danach: python3 tests/run.py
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
SOURCES = ("quest", "tome", "portal")  # Regel-Entscheidungen für Ränge, die nicht der Klassenlehrer verkauft
MODULE = {"WARRIOR": "Warrior", "PALADIN": "Paladin", "HUNTER": "Hunter", "ROGUE": "Rogue", "PRIEST": "Priest",
          "SHAMAN": "Shaman", "MAGE": "Mage", "WARLOCK": "Warlock", "DRUID": "Druid"}
VERSION = "0.3.0"


class GuideError(Exception):
    pass


ICON_TEXTURE = "Interface\\AddOns\\MentorForever\\Media\\Icons\\mentor.tga"


def T(**kw):
    """Text in mehreren Sprachen. Pflicht: de und en; ein Standard-Guide hat alle sechs."""
    return kw


def RACE_TITLE(token):
    """Titel einer Volk-Notiz: „Volk: <offizieller Name>“ in allen Sprachen."""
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
        return "{\n" + ",\n".join(pad + key(k) + " = " + to_lua(x, ind + 1) for k, x in v.items()) + "\n" + "  " * (ind - 1) + "}"
    raise TypeError(type(v))


# Daten -------------------------------------------------------------------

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
            lst.sort(key=lambda s: s["rank"])
        self.talent_spells = set(c.get("talentSpells", []))
        self.races = game["races"]
        self.places = game.get("places", {})
        self.icons = {}
        for x in c["spells"] + c["talents"] + [a for r in game["races"].values() for a in r["abilities"]]:
            sid = x.get("id") or x.get("spell")
            if sid and x.get("icon"):
                self.icons.setdefault(sid, x["icon"])
        self.items = game.get("items")
        if self.items is None:
            path = os.path.join(HERE, "items.json")
            self.items = {}
            if os.path.exists(path):
                with open(path, encoding="utf-8") as f:
                    self.items = json.load(f)["items"]

    def place(self, en):
        if en not in self.places:
            raise GuideError("Unbekannter Ort {place:%s} (englischer Name aus Map/AreaTable, siehe gamedata.json places)" % en)
        return self.places[en]["name"]

    def item(self, iid):
        if iid not in self.items:
            raise GuideError("Gegenstand {item:%s} fehlt in items.json: python3 tools/guides/fetch_gamedata.py --items" % iid)
        return self.items[iid]

    def names(self, en):
        """Offizielle Namen je Sprache für einen englischen Namen (Zauber, Talent, Volk, Volksfähigkeit)."""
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
        raise GuideError("Unbekannter Name {%s}" % en)

    def first_id(self, en):
        if en in self.spell_by_en:
            return self.spell_by_en[en][0]["id"]
        if en in self.talent_by_en and self.talent_by_en[en].get("spell"):
            return self.talent_by_en[en]["spell"]
        for r in self.races.values():
            for a in r["abilities"]:
                if a["en"] == en and a.get("id"):
                    return a["id"]
        raise GuideError("Keine Zauber-ID für {spell:%s}" % en)


def fill(text, cd, where):
    """Ersetzt {Name} je Sprache durch den offiziellen Namen."""
    if text is None:
        return None
    if not isinstance(text, dict) or "de" not in text or "en" not in text:
        raise GuideError("%s: Text braucht mindestens de und en" % where)
    out = {}
    for code in CODES:
        if code not in text:
            continue
        def rep(m):
            names = cd.names(m.group(1))
            return names.get(code) or names.get("en")

        def rep_typed(m):
            names = cd.place(m.group(2)) if m.group(1) == "place" else cd.item(m.group(2))
            return names.get(code) or names.get("en")
        t = re.sub(r"\{(place|item):([^{}]+)\}", rep_typed, text[code])
        out[code] = re.sub(r"\{([^{}:]+)\}", rep, t)
    return out


def check_races(races, cd, where):
    if races is None:
        return None
    for r in races:
        if r not in RACES:
            raise GuideError("%s: unbekanntes Volk %s" % (where, r))
        if r not in cd.c["races"]:
            raise GuideError("%s: %s kann in Forever kein %s sein" % (where, r, cd.token))
    return list(races)


# Bauen -------------------------------------------------------------------

def build(src, game):
    g = src.GUIDE
    cd = ClassData(game, g["class"])
    out = {"format": "mentor-guide", "version": 1, "id": g["id"], "class": g["class"],
           "title": fill(g["title"], cd, "title"), "author": g.get("author", "Mentor Forever"),
           "updated": g["updated"]}
    if g.get("wowhead"):
        out["wowhead"] = g["wowhead"]

    # Talente
    keys = g["talents"]  # key -> (englischer Name, note)
    talents = []
    by_key = {}
    for key, (en, note) in keys.items():
        t = cd.talent_by_en.get(en)
        if not t:
            raise GuideError("Talent %s gibt es nicht im Baum der Klasse" % en)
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
        raise GuideError("talentOrder hat %d statt 51 Punkte" % len(order))
    spent, per_tree, rank = {}, {}, {}
    talent_level = {}
    for i, k in enumerate(order):
        level = 10 + i
        if k not in by_key:
            raise GuideError("Stufe %d: unbekannter Talent-key %s" % (level, k))
        item, t = by_key[k]
        need = (t["row"] - 1) * 5
        if per_tree.get(t["tree"], 0) < need:
            raise GuideError("Stufe %d: %s (Reihe %d) braucht %d Punkte im Baum, erst %d"
                             % (level, t["en"], t["row"], need, per_tree.get(t["tree"], 0)))
        if t.get("req"):
            req = cd.talent_by_en[t["req"]]
            have = sum(1 for kk in order[:i] if by_key[kk][1]["en"] == t["req"])
            if have < req["max"]:
                raise GuideError("Stufe %d: %s braucht %s %d/%d, hat %d" % (level, t["en"], t["req"], req["max"], req["max"], have))
        rank[k] = rank.get(k, 0) + 1
        if rank[k] > t["max"]:
            raise GuideError("Stufe %d: %s über Höchstrang" % (level, t["en"]))
        per_tree[t["tree"]] = per_tree.get(t["tree"], 0) + 1
        talent_level.setdefault(t["en"], level)
    unused = [k for k in by_key if k not in rank]
    if unused:
        raise GuideError("Talente ohne Punkt: %s" % ", ".join(unused))
    out["talents"] = talents
    out["talentOrder"] = order

    # Lehrer
    tr = g.get("trainer", {})
    rules = tr.get("spells", {})  # englischer Name oder (Name, Rang) -> (do, note) | do
    for name in rules:
        en = name[0] if isinstance(name, tuple) else name
        if en not in cd.spell_by_en:
            raise GuideError("Lehrer-Regel für unbekannten Zauber %s" % en)
    levels = {}
    for s in cd.spells:
        if s.get("book") is False:
            continue
        if s["en"] in cd.talent_spells:
            if s["en"] not in talent_level or s.get("nt") == 3:
                continue  # Talentzauber: Rang 1 kommt mit dem Talent, weitere nur mit Talent
        rule = rules.get((s["en"], s["rank"]), rules.get(s["en"], "learn"))
        if isinstance(rule, str):
            rule = (rule, None)
        do, note = rule
        level = s["level"]
        if do in SOURCES or s.get("nt") in (1, 2, 4) or s.get("ns") == "quest":
            # nicht beim Klassenlehrer: als Hinweis, mit dem Zaubernamen. Die Regel "quest"/"tome"/"portal"
            # setzt die Quelle, wenn die Spieldaten sie nicht kennen (Beleg in die note).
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
                raise GuideError("%s: unbekannte Entscheidung %s" % (s["en"], do))
            item = {"do": do, "spells": [s["id"]]}
            if do != "learn" and not note:
                raise GuideError("%s Rang %d: %s braucht eine Begründung (note)" % (s["en"], s["rank"], do))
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
            raise GuideError("Stufe %d: %d Lehrer-Einträge (höchstens 30)" % (level, len(items)))
        out["trainer"].append({"level": level, "items": items})

    # wann ist ein Zauber da? Lehrer (learn) oder Talent
    known_at = {}
    for s in cd.spells:
        known_at.setdefault(s["en"], s["level"])
    for en, lv in talent_level.items():
        known_at[en] = lv

    # Makros
    macros = []
    keys_seen = set()
    for m in g.get("macros", []):
        where = "Makro " + m["key"]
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
            raise GuideError("%s ab Stufe %d, braucht aber Stufe %d" % (where, m["level"], needs))
        name = fill(m["name"], cd, where)
        for code, n in name.items():
            if len(n.encode("utf-8")) > 16:
                raise GuideError("%s: Name „%s“ (%s) länger als 16 Zeichen" % (where, n, code))
        for code in CODES:
            final = re.sub(r"\{spell:(\d+)\}", lambda mm: spell_name_by_id(cd, int(mm.group(1)), code), body_ids)
            if len(final.encode("utf-8")) > 255:
                raise GuideError("%s: Text in %s länger als 255 Bytes (%d)" % (where, code, len(final.encode("utf-8"))))
        item = {"key": m["key"], "level": m["level"], "name": name, "body": body_ids}
        if m.get("icon"):
            item["icon"] = m["icon"]
        else:
            # Standard: Symbol des ersten Zaubers im Makro (FileDataID aus dem Client)
            first = re.search(r"\{spell:(\d+)\}", body_ids)
            if first and cd.icons.get(int(first.group(1))):
                item["icon"] = cd.icons[int(first.group(1))]
        if m.get("replaces"):
            if m["replaces"] not in keys_seen:
                raise GuideError("%s ersetzt unbekanntes %s" % (where, m["replaces"]))
            item["replaces"] = m["replaces"]
        item["note"] = fill(m["note"], cd, where)
        if m.get("races"):
            item["races"] = check_races(m["races"], cd, where)
        keys_seen.add(m["key"])
        macros.append(item)
    out["macros"] = macros

    tips = []
    for entry in g.get("tips", []):
        item = {"level": entry[0], "text": fill(entry[1], cd, "Tipp %d" % entry[0])}
        if len(entry) > 2 and entry[2]:
            item["races"] = check_races(entry[2], cd, "Tipp %d" % entry[0])
        tips.append(item)
    tips.sort(key=lambda t: t["level"])
    out["tips"] = tips
    notes = []
    for entry in g.get("notes", []):
        item = {"title": fill(entry[0], cd, "Notiz"), "text": fill(entry[1], cd, "Notiz")}
        if len(entry) > 2 and entry[2]:
            item["races"] = check_races(entry[2], cd, "Notiz")
        notes.append(item)
    out["notes"] = notes
    return out, cd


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


def write_lua(path, header, value):
    with open(path, "w", encoding="utf-8", newline="\n") as f:
        f.write(header)
        f.write("MentorForever.RegisterGuide(" + to_lua(value) + ")\n")


def write_module(g, cd, src):
    folder = "MentorForever_" + MODULE[g["class"]]
    path = os.path.join(ADDON, folder)
    os.makedirs(path, exist_ok=True)
    header = ("-- Mentor Forever: %s\n"
              "-- Erzeugt von tools/guides/build_guides.py aus tools/guides/classes/%s.py, nicht von Hand ändern.\n"
              "-- Talente und Lehrerzauber: talentsforever.com (CC BY 4.0); Namen aus dem Client von WoW Forever.\n"
              % (g["title"]["de"], os.path.basename(src.__file__)[:-3]))
    write_lua(os.path.join(path, "Guide.lua"), header, g)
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
    """MentorForever_Data/Talents.lua: alle Talente je Klasse in der Reihenfolge von talentsforever."""
    lines = ["-- Mentor Forever – Talentbäume aller Klassen für den Talent-Link-Import.",
             "-- Erzeugt von tools/guides/build_guides.py, nicht von Hand ändern.",
             "-- Quelle: talentsforever.com data.json (CC BY 4.0), Reihenfolge wie dort (= Ziffern im Link).",
             "-- spell = Zauber-ID der Talent-Definition im Client (WoW Forever %s); nil, wenn nur per Server-Hotfix." % game["build"],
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
                lines.append("      { name = %s, row = %d, col = %d, max = %d%s }," % (lua_str(t["en"]), t["row"], t["col"], t["max"], spell))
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
    want = sys.argv[1:]
    names = sorted(n[:-3] for n in os.listdir(os.path.join(HERE, "classes")) if n.endswith(".py") and not n.startswith("_"))
    if want:
        names = [n for n in names if n in want]
    failed = 0
    for n in names:
        src = load_source(n)
        try:
            g, cd = build(src, game)
        except GuideError as e:
            print("FEHLER %s: %s" % (n, e))
            failed += 1
            continue
        folder = write_module(g, cd, src)
        n_items = sum(len(l["items"]) for l in g["trainer"])
        print("%s: %d Lehrerstufen, %d Einträge, %d Makros, %d Tipps, %d Notizen -> addon/%s"
              % (n, len(g["trainer"]), n_items, len(g["macros"]), len(g["tips"]), len(g["notes"]), folder))
    write_talent_table(game)
    print("addon/MentorForever_Data/Talents.lua geschrieben")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
