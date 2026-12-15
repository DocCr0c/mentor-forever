#!/usr/bin/env python3
"""Writes the stable masters into addon/MentorForever_Data/Trainers.lua (kind "stable", 1.10.7).

Until 1.10.6 Mentor only knew the stable masters a hunter had visited. This script adds a fixed list so the
nearest one can be found before the first visit:
- every creature with the stable master flag (NpcFlags 0x2000) from the open CMaNGOS Classic-DB (world data of
  patch 1.12, GPL v3), with all its spawn points,
- each point converted to the Forever zone map that contains it (client tables UiMap and UiMapAssignment via
  wago.tools), the faction from the client table FactionTemplate.
Forever has no open NPC database, so these places come from Classic data: every entry has loc "cmangos" and
check = true, and the game shows "location from data sources". A visit replaces the place with the one seen in
the game. New Forever stable masters (e.g. in Forever-only zones) are not in Classic data; Mentor still remembers
them on the first visit.

The block between the two marker lines in Trainers.lua is rewritten; everything else stays. Usage (same on Mac
and Windows, Python 3.10+, needs internet):
    python3 tools/data/stable_masters.py
"""
import csv
import gzip
import io
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from build_taming_special import fetch, lua_str, texts  # noqa: E402
from classic_spawns import DB_URL, assignments, map_pos, rows  # noqa: E402

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
TRAINERS = os.path.join(ROOT, "addon", "MentorForever_Data", "Trainers.lua")
WAGO = "https://wago.tools/db2/{table}/csv?build={build}"
STABLEMASTER = 0x2000
ZONE = "3"  # UiMap type of a zone (cities are zones as well)
# The client knows one bounding box per zone, and boxes overlap. The zone is the one in which the point lies
# furthest from the edges; these four lie near an edge of their own zone (zone as on classicdb.ch).
# Greth: Badlands, Shelgrayn: Desolace, Ulbrek Firehand: Ironforge, Alassin: Darnassus
ZONE_OF = {10058: 1418, 11104: 1443, 9984: 1455, 10056: 1457}
BEGIN = "  -- stable masters (tools/data/stable_masters.py): begin"
END = "  -- stable masters: end"


def table(name):
    return list(csv.DictReader(io.StringIO(fetch(WAGO.format(table=name, build=texts.BUILD)).decode("utf-8"))))


def faction_of(template):
    """Alliance, Horde or Neutral from a FactionTemplate row (friend groups: 2 Alliance, 4 Horde)."""
    if not template:
        return "Neutral"
    g = int(template["FactionGroup"]) | int(template["FriendGroup"])
    a, h = bool(g & 2), bool(g & 4)
    return "Alliance" if a and not h else "Horde" if h and not a else "Neutral"


def main():
    sql = gzip.decompress(fetch(DB_URL, timeout=300)).decode("utf-8", "replace")
    masters = {int(r[0]): (r[1], int(r[9])) for r in rows(sql, "creature_template") if int(r[16]) & STABLEMASTER}
    spawns = [r for r in rows(sql, "creature") if int(r[1]) in masters]
    zones = {int(r["ID"]) for r in table("UiMap") if r["Type"] == ZONE}
    assign = {m: a for m, a in assignments(texts.BUILD).items() if m in zones}
    templates = {int(r["ID"]): r for r in table("FactionTemplate")}

    lines, seen = [], set()
    for r in sorted(spawns, key=lambda r: (int(r[1]), int(r[0]))):
        npc = int(r[1])
        if npc in seen:
            continue  # one place per stable master (the first spawn)
        hits = {m: p for m in assign if (p := map_pos(assign, m, int(r[2]), float(r[4]), float(r[5])))}
        if not hits:
            continue
        seen.add(npc)
        m = ZONE_OF.get(npc) if ZONE_OF.get(npc) in hits else max(hits, key=lambda k: min(*hits[k], 100 - hits[k][0],
                                                                                         100 - hits[k][1]))
        x, y = hits[m]
        name, fac = masters[npc]
        lines.append('  { npc = %d, kind = "stable", faction = "%s", map = %d, x = %s, y = %s, name = { enUS = %s },'
                     ' src = "cmangos", loc = "cmangos", check = true },'
                     % (npc, faction_of(templates.get(fac)), m, round(x / 100, 3), round(y / 100, 3), lua_str(name)))
    text = open(TRAINERS, encoding="utf-8").read()
    block = "\n".join([BEGIN] + lines + [END])
    if BEGIN in text:
        text = re.sub(re.escape(BEGIN) + r".*?" + re.escape(END), lambda _: block, text, flags=re.S)
    else:
        i = text.index("\n}", text.index("D.Trainers"))
        text = text[:i] + "\n" + block + text[i:]
    with open(TRAINERS, "w", encoding="utf-8", newline="\n") as f:
        f.write(text)
    print("%d stable masters written (%d in the Classic data)" % (len(lines), len(masters)))


if __name__ == "__main__":
    main()
