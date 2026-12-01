#!/usr/bin/env python3
"""Erzeugt addon/MentorForever_Data/Families.lua: Namen und Symbole der Tierfamilien.

Quelle: Blizzards Client-Tabelle CreatureFamily aus WoW Forever (Produkt wowf),
abgerufen über wago.tools, in allen sieben Sprachen von Mentor Forever.
Die Namen stehen bewusst nicht in den Sprachdateien: Spielnamen kommen aus dem
Spiel selbst, nicht aus eigener Übersetzung. Übernommen werden nur zähmbare
Familien (Futterarten gesetzt) und nur ID, Symbol und Name.

Aufruf (Mac und Windows gleich, Python 3.9+, Internet nötig):
    python3 tools/data/build_families.py            # Build wie in tools/locales/texts.py
    python3 tools/data/build_families.py 1.60.2.xxxxx
"""
import csv
import io
import os
import sys
import urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
sys.path.insert(0, os.path.join(ROOT, "tools", "locales"))
import texts  # noqa: E402

URL = "https://wago.tools/db2/CreatureFamily/csv?build={build}&locale={locale}"
OUT = os.path.join(ROOT, "addon", "MentorForever_Data", "Families.lua")


def fetch(build, locale):
    req = urllib.request.Request(URL.format(build=build, locale=locale), headers={"User-Agent": "mentor-forever-tools"})
    with urllib.request.urlopen(req, timeout=60) as r:
        return list(csv.DictReader(io.StringIO(r.read().decode("utf-8"))))


def lua_str(s):
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'


def main():
    build = sys.argv[1] if len(sys.argv) > 1 else texts.BUILD
    rows = {lang: {r["ID"]: r for r in fetch(build, lang)} for lang in texts.LANGS}
    base = rows["enUS"]
    out = [
        "-- Mentor Forever – Tierfamilien. Erzeugt von tools/data/build_families.py, nicht von Hand ändern.",
        "-- Quelle: Client-Tabelle CreatureFamily, WoW Forever %s, via wago.tools." % build,
        "-- Schlüssel = englischer Name wie in Taming.lua (family = ...).",
        "",
        "MentorForever_Data = MentorForever_Data or {}",
        "MentorForever_Data.Families = {",
    ]
    for fid in sorted(base, key=int):
        r = base[fid]
        if int(r.get("PetFoodMask") or 0) == 0 or not r["Name_lang"]:
            continue
        names = ", ".join("%s = %s" % (lang, lua_str(rows[lang][fid]["Name_lang"]))
                          for lang in texts.LANGS if rows[lang].get(fid) and rows[lang][fid]["Name_lang"])
        out.append("  [%s] = { id = %s, icon = %s, name = { %s } }," % (lua_str(r["Name_lang"]), fid, r["IconFileID"] or 0, names))
    out.append("}")
    with open(OUT, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(out) + "\n")
    print("%d Familien nach %s geschrieben" % (len(out) - 7, os.path.relpath(OUT, ROOT)))


if __name__ == "__main__":
    main()
