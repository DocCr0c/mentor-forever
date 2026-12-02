#!/usr/bin/env python3
"""Fetches the game terms from Blizzard's GlobalStrings for WoW Forever.

Source: wago.tools (DB2 table GlobalStrings, product wowf = WoW Forever).
Only an extract is stored: the keys that tools/locales/texts.py uses
(gs= and uses=), in all seven languages. That keeps the origin of every
term traceable without putting the whole file into the repo.

Usage (same on Mac and Windows, Python 3.9+, needs internet):
    python3 tools/locales/fetch_globalstrings.py            # build from texts.py
    python3 tools/locales/fetch_globalstrings.py 1.60.2.xxxxx  # new build
Then update BUILD in texts.py and run build_locales.py.
https://wago.tools/api/builds lists the current Forever build under "wowf".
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
    print("%d keys saved to %s" % (len(keys), OUT))
    for k, loc in missing:
        print("MISSING in the client: %s (%s)" % (k, loc))
    return 1 if missing else 0


if __name__ == "__main__":
    sys.exit(main())
