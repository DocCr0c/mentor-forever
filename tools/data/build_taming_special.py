#!/usr/bin/env python3
"""Erzeugt addon/MentorForever_Data/TamingSpecial.lua: besondere Zähm-Tiere für den Reiter „Zähmen“.

Quelle: tools/data/taming_special.json (von Hand gepflegt, je Tier mit Quell-URLs und eigenem Satz in
sechs Textsprachen). Das Skript
- setzt für Fähigkeiten wie "Bite 6" die Zauber-ID aus addon/MentorForever_Data/PetAbilities.lua ein,
- ersetzt in den Sätzen {ab:Bite 6} durch {spell:ID} (der Kern setzt den Namen in der Spielsprache ein),
- rechnet Classic-Koordinaten in Zonen mit geänderten Kartengrenzen (Mulgore, Östliche Pestländer,
  Rotkammgebirge, Sturmwind) über die Weltkoordinaten auf die Forever-Karte um
  (Client-Tabelle UiMapAssignment von Classic Era und Forever, via wago.tools),
- schreibt für Tiere, die schon in Taming.lua oder TamingRanks.lua stehen, nur npc, tags und note.

Aufruf (Mac und Windows gleich, Python 3.9+, Internet nötig):
    python3 tools/data/build_taming_special.py
"""
import csv
import io
import json
import os
import re
import sys
import urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
sys.path.insert(0, os.path.join(ROOT, "tools", "locales"))
import texts  # noqa: E402

DATA = os.path.join(ROOT, "addon", "MentorForever_Data")
SRC = os.path.join(ROOT, "tools", "data", "taming_special.json")
OUT = os.path.join(DATA, "TamingSpecial.lua")
ERA_BUILD = "1.15.9.70576"  # Classic Era, Bezug der classicdb-Koordinaten
URL = "https://wago.tools/db2/UiMapAssignment/csv?build={build}"
CODES = ["de", "en", "fr", "es", "pt", "ru"]


def bounds(build):
    req = urllib.request.Request(URL.format(build=build), headers={"User-Agent": "mentor-forever-tools"})
    with urllib.request.urlopen(req, timeout=60) as r:
        rows = csv.DictReader(io.StringIO(r.read().decode("utf-8")))
        return {int(x["UiMapID"]): tuple(float(x[k]) for k in ("Region_0", "Region_1", "Region_3", "Region_4"))
                for x in rows if x["OrderIndex"] == "0"}


def era_to_forever(era, forever, m, x, y):
    """x, y (0 bis 1) auf der Classic-Karte → derselbe Weltpunkt auf der Forever-Karte."""
    if m not in era or m not in forever or all(abs(a - b) <= 0.5 for a, b in zip(era[m], forever[m])):
        return x, y
    min_x, min_y, max_x, max_y = era[m]
    wy, wx = max_y - x * (max_y - min_y), max_x - y * (max_x - min_x)
    f_min_x, f_min_y, f_max_x, f_max_y = forever[m]
    return (f_max_y - wy) / (f_max_y - f_min_y), (f_max_x - wx) / (f_max_x - f_min_x)


def pet_spells():
    text = open(os.path.join(DATA, "PetAbilities.lua"), encoding="utf-8").read()
    out = {}
    for name, rank, spell, source in re.findall(r'name = "([^"]+)", rank = (\d+), spell = (\d+).*?source = "(\w+)"', text):
        out["%s %s" % (name, rank)] = (int(spell), source)
    return out


def known_npcs():
    npcs = set()
    for f in ("Taming.lua", "TamingRanks.lua"):
        p = os.path.join(DATA, f)
        if os.path.exists(p):
            npcs.update(int(n) for n in re.findall(r"\{ npc = (\d+),", open(p, encoding="utf-8").read()))
    return npcs


def lua_str(s):
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'


def num(v):
    return ("%.3f" % v).rstrip("0").rstrip(".")


def main():
    entries = json.load(open(SRC, encoding="utf-8"))
    spells = pet_spells()
    known = known_npcs()
    era, forever = bounds(ERA_BUILD), bounds(texts.BUILD)

    def spell_of(label, where):
        if label not in spells:
            raise SystemExit("%s: Fähigkeit %r fehlt in PetAbilities.lua" % (where, label))
        spell, source = spells[label]
        if source != "tame":
            raise SystemExit("%s: %r gibt es nur beim Tierlehrer" % (where, label))
        return spell

    lines = [
        "-- Mentor Forever – besondere Zähm-Tiere. Erzeugt von tools/data/build_taming_special.py aus",
        "-- tools/data/taming_special.json (dort je Tier die Quell-URLs), nicht von Hand ändern.",
        "-- Nur Fakten mit Quelle (src/loc aus MentorForever_Data.Sources); note ist ein eigener Satz, keine übernommenen Texte.",
        "-- Steht ein Tier schon in Taming, stehen hier nur npc, tags und note. Format: docs/mentor/schnittstellen.md.",
        "-- check = true: noch nicht im Spiel bestätigt.",
        "",
        "MentorForever_Data = MentorForever_Data or {}",
        "local D = MentorForever_Data",
        "D.TamingSpecial = {",
    ]
    seen = set()
    for e in sorted(entries, key=lambda e: (e["minLevel"], e["npc"])):
        where = "%s (%d)" % (e["name"], e["npc"])
        if e["npc"] in seen:
            raise SystemExit("%s: doppelt" % where)
        seen.add(e["npc"])
        if set(e["note"]) != set(CODES):
            raise SystemExit("%s: note braucht %s" % (where, CODES))
        note = {}
        for c in CODES:
            note[c] = re.sub(r"\{ab:([^}]+)\}", lambda m: "{spell:%d}" % spell_of(m.group(1), where), e["note"][c])
        fields = ["npc = %d" % e["npc"], "tags = { %s }" % ", ".join(lua_str(t) for t in e["tags"])]
        if e["npc"] not in known:
            pts = []
            for x, y in e["coords"]:
                x, y = x / 100, y / 100
                if e["coords_game"] == "classic":
                    x, y = era_to_forever(era, forever, e["map"], x, y)
                pts.append((x, y))
            fields += ["family = %s" % lua_str(e["family"]), "minLevel = %d" % e["minLevel"], "maxLevel = %d" % e["maxLevel"]]
            if e.get("faction"):
                fields.append("faction = %s" % lua_str(e["faction"]))
            fields.append("map = %d" % e["map"])
            if len(pts) == 1:
                fields += ["x = %s" % num(pts[0][0]), "y = %s" % num(pts[0][1])]
            else:
                fields.append("spots = { %s }" % ", ".join("{ map = %d, x = %s, y = %s }" % (e["map"], num(x), num(y)) for x, y in pts))
            if e["abilities"]:
                fields.append("abilities = { %s }" % ", ".join("{ spell = %d }" % spell_of(a, where) for a in e["abilities"]))
            fields += ["name = { enUS = %s }" % lua_str(e["name"]), "src = %s" % lua_str(e["src"])]
            if e.get("loc") and e["loc"] != e["src"]:
                fields.append("loc = %s" % lua_str(e["loc"]))
            if e.get("check"):
                fields.append("check = true")
        fields.append("note = { %s }" % ", ".join("%s = %s" % (c, lua_str(note[c])) for c in CODES))
        comment = " -- " + e["name"] + (" (Ort aus Taming)" if e["npc"] in known else "")
        lines.append("  { %s },%s" % (", ".join(fields), comment))
    lines.append("}")
    with open(OUT, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(lines) + "\n")
    print("%d besondere Tiere nach %s geschrieben" % (len(entries), os.path.relpath(OUT, ROOT)))


if __name__ == "__main__":
    main()
