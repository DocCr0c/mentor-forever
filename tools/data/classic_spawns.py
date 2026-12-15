#!/usr/bin/env python3
"""Adds all Classic spawn points of special beasts to tools/data/taming_special.json.

Many rare beasts can appear at several places, but classicdb.ch often shows only one of them. The open
CMaNGOS Classic-DB (world data of patch 1.12, GPL v3) lists every spawn point of a creature: own spawns,
random spawn slots (creature_spawn_entry), spawn groups and patrol paths (creature_movement,
creature_movement_template). The script
- reads those tables for every beast whose coordinates come from Classic data (loc "cdb" or "cmangos"),
- converts the world positions to the Forever map of the beast (client table UiMapAssignment via wago.tools),
- also converts the coordinates already in the file to the Forever map and keeps them,
- merges points closer than MERGE map percent (the first one stays), so the map does not fill up with pins,
- sets coords_game to "forever" and loc to "cmangos" and records the source.
Positions from Classic stay check = true: they can differ in Forever.

Run build_taming_special.py afterwards. Usage (same on Mac and Windows, Python 3.10+, needs internet):
    python3 tools/data/classic_spawns.py
"""
import gzip
import json
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from build_taming_special import (  # noqa: E402
    ERA_BUILD,
    SRC,
    bounds,
    era_to_forever,
    fetch,
    region,
    texts,
    ui_map_assignment,
)

DB_FILE = "ClassicDB_1_12_1_z2815.sql.gz"
DB_URL = "https://raw.githubusercontent.com/cmangos/classic-db/master/Full_DB/" + DB_FILE
SOURCE = "https://github.com/cmangos/classic-db/blob/master/Full_DB/" + DB_FILE
MERGE = 2.0  # map percent
NOTE = ("All spawn points and patrol paths from CMaNGOS Classic-DB (1.12 world data), converted to the Forever map;"
        " points closer than 2 map percent merged.")
TABLES = ("creature", "creature_spawn_entry", "spawn_group_entry", "spawn_group_spawn", "creature_movement",
          "creature_movement_template")


def rows(sql, table):
    """All rows of one table from the INSERT statements of the dump, as lists of strings."""
    out = []
    for m in re.finditer(r"INSERT INTO `%s` VALUES (.*?);\n" % table, sql, re.S):
        body, row, cur, quote, i = m.group(1), [], "", False, 0
        while i < len(body):
            c = body[i]
            if quote:
                if c == "\\":
                    cur += body[i + 1]
                    i += 1
                elif c == "'":
                    quote = False
                else:
                    cur += c
            elif c == "'":
                quote = True
            elif c == "(":
                row, cur = [], ""
            elif c == ",":
                row.append(cur)
                cur = ""
            elif c == ")":
                row.append(cur)
                out.append(row)
                cur = ""
            else:
                cur += c
            i += 1
    return out


def world_points(t, npc):
    """World positions (continent, x, y) of all spawns and patrol points of one creature."""
    guids = {int(r[0]) for r in t["creature"] if int(r[1]) == npc}
    guids |= {int(r[0]) for r in t["creature_spawn_entry"] if int(r[1]) == npc}
    groups = {int(r[0]) for r in t["spawn_group_entry"] if int(r[1]) == npc}
    guids |= {int(r[1]) for r in t["spawn_group_spawn"] if int(r[0]) in groups}
    spawns = [r for r in t["creature"] if int(r[0]) in guids]
    cont = {int(r[0]): int(r[2]) for r in spawns}
    pts = [(int(r[2]), float(r[4]), float(r[5])) for r in spawns]
    pts += [(cont[int(r[0])], float(r[2]), float(r[3])) for r in t["creature_movement"] if int(r[0]) in cont]
    if cont:
        c = next(iter(cont.values()))
        pts += [(c, float(r[3]), float(r[4])) for r in t["creature_movement_template"] if int(r[0]) == npc]
    return pts


def map_pos(assign, ui_map, continent, wx, wy):
    """World position → x, y in map percent on one map, or None if the point is not on it."""
    a = assign.get(ui_map)
    if not a or a[0] != continent:
        return None
    _, min_x, min_y, max_x, max_y = a
    x, y = (max_y - wy) / (max_y - min_y) * 100, (max_x - wx) / (max_x - min_x) * 100
    return (round(x, 1), round(y, 1)) if 0 <= x <= 100 and 0 <= y <= 100 else None


def assignments(build):
    """UiMapID → (continent, min x, min y, max x, max y) in world coordinates."""
    return {m: (int(x["MapID"]),) + region(x) for m, x in ui_map_assignment(build).items()}


def merge(points):
    out = []
    for p in points:
        if all((p[0] - q[0]) ** 2 + (p[1] - q[1]) ** 2 >= MERGE ** 2 for q in out):
            out.append(p)
    return out


def main():
    entries = json.load(open(SRC, encoding="utf-8"))
    sql = gzip.decompress(fetch(DB_URL, timeout=300)).decode("utf-8", "replace")
    t = {name: rows(sql, name) for name in TABLES}
    assign = assignments(texts.BUILD)
    era, forever = bounds(ERA_BUILD), {m: a[1:] for m, a in assign.items()}
    for e in entries:
        if e.get("loc") not in ("cdb", "cmangos"):
            continue
        old = [tuple(p) for p in e["coords"]]
        if e["coords_game"] == "classic":
            old = [tuple(round(v * 100, 1) for v in era_to_forever(era, forever, e["map"], x / 100, y / 100))
                   for x, y in old]
        found = [p for p in (map_pos(assign, e["map"], *w) for w in world_points(t, e["npc"])) if p]
        coords = merge(old + found)
        added = len(coords) - len(merge(old))
        e["coords"], e["coords_game"] = [list(p) for p in coords], "forever"
        if added or e["loc"] == "cmangos":
            e["loc"] = "cmangos"
            if SOURCE not in e["sources"]:
                e["sources"].append(SOURCE)
            if NOTE not in e["check_reason"]:
                e["check_reason"] = (e["check_reason"] + " " + NOTE).strip()
        print("%-26s %d spawn points (%d new)" % (e["name"], len(coords), added))
    with open(SRC, "w", encoding="utf-8", newline="\n") as f:
        json.dump(entries, f, ensure_ascii=False, indent=1)
        f.write("\n")


if __name__ == "__main__":
    main()
