#!/usr/bin/env python3
"""Holt die Spielbegriffe aus Blizzards GlobalStrings für WoW Forever.

Quelle: wago.tools (DB2-Tabelle GlobalStrings, Produkt wowf = WoW Forever).
Gespeichert wird nur ein Auszug: die Schlüssel, die tools/locales/texts.py
benutzt (gs= und uses=), in allen sieben Sprachen. So bleibt nachvollziehbar,
woher jeder Begriff stammt, ohne die ganze Datei ins Repo zu legen.

Aufruf (Mac und Windows gleich, Python 3.9+, Internet nötig):
    python3 tools/locales/fetch_globalstrings.py            # Build aus texts.py
    python3 tools/locales/fetch_globalstrings.py 1.60.2.xxxxx  # neuer Build
Danach BUILD in texts.py anpassen und build_locales.py laufen lassen.
Den aktuellen Forever-Build zeigt https://wago.tools/api/builds unter "wowf".
"""
import csv
import io
import json
import os
import sys
import urllib.request

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import texts  # noqa: E402

URL = "https://wago.tools/db2/GlobalStrings/csv?build={build}&locale={locale}"
OUT = os.path.join(HERE, "globalstrings.json")


def used_keys():
    keys = set()
    for _, entries in texts.SECTIONS:
        for e in entries:
            if e["gs"]:
                keys.add(e["gs"])
            keys.update(e["uses"])
    return sorted(keys)


def fetch(build, locale):
    req = urllib.request.Request(URL.format(build=build, locale=locale),
                                 headers={"User-Agent": "mentor-forever-locales"})
    with urllib.request.urlopen(req, timeout=120) as r:
        data = r.read().decode("utf-8")
    return {row["BaseTag"]: row["TagText_lang"] for row in csv.DictReader(io.StringIO(data))}


def main():
    build = sys.argv[1] if len(sys.argv) > 1 else texts.BUILD
    keys = used_keys()
    out = {"source": "Blizzard GlobalStrings, WoW Forever (wowf) " + build + ", via wago.tools",
           "build": build, "strings": {k: {} for k in keys}}
    missing = []
    for locale in texts.LANGS:
        table = fetch(build, locale)
        for k in keys:
            if k in table:
                out["strings"][k][locale] = table[k]
            else:
                missing.append((k, locale))
    with open(OUT, "w", encoding="utf-8", newline="\n") as f:
        json.dump(out, f, ensure_ascii=False, indent=1, sort_keys=True)
        f.write("\n")
    print("%d Schlüssel gespeichert in %s" % (len(keys), OUT))
    for k, l in missing:
        print("FEHLT im Client: %s (%s)" % (k, l))
    return 1 if missing else 0


if __name__ == "__main__":
    sys.exit(main())
