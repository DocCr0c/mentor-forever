#!/usr/bin/env python3
"""Erzeugt addon/MentorForever_Data/PetAbilities.lua: alle Begleiter-Fähigkeiten mit Rängen.

Quellen (nur Fakten, nichts geschätzt):
- Zauber-ID, Rang und Lernstufe je Rang sowie die Tierfamilien, die eine Fähigkeit lernen können:
  talentsforever.com/data.json (CC BY 4.0), dort aus den Spieldaten von WoW Forever
  (Jäger-Zauberbuch, Reiter „Pets“).
- Benötigte Begleiterstufe, Ausbildungspunkte und Herkunft (Tierlehrer oder Zähmen):
  wow-petopia.com/forever/abilities.php.

Weichen die beiden Quellen bei der Stufe ab, bekommt der Rang check = true („zu prüfen“),
und die Datei nennt beide Werte. Welches Tier welchen Rang lehrt, steht in Taming.lua.

Aufruf (Mac und Windows gleich, Python 3.9+, Internet nötig):
    python3 tools/data/build_pet_abilities.py
"""
import html
import json
import os
import re
import urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
OUT = os.path.join(ROOT, "addon", "MentorForever_Data", "PetAbilities.lua")
FAMILIES = os.path.join(ROOT, "addon", "MentorForever_Data", "Families.lua")
TF_URL = "https://talentsforever.com/data.json"
PETOPIA_URL = "https://www.wow-petopia.com/forever/abilities.php"

# Schreibweise in data.json → Schlüssel in Families.lua
FAMILY_FIX = {"Crocilisk": "Crocolisk"}


def fetch(url):
    req = urllib.request.Request(url, headers={"User-Agent": "mentor-forever-tools"})
    with urllib.request.urlopen(req, timeout=60) as r:
        return r.read().decode("utf-8", errors="replace")


def plain_text(page):
    t = re.sub(r"<script.*?</script>|<style.*?</style>", " ", page, flags=re.S)
    t = re.sub(r"<[^>]+>", " ", t)
    return html.unescape(re.sub(r"\s+", " ", t))


def known_families():
    with open(FAMILIES, encoding="utf-8") as f:
        return set(re.findall(r'\["([^"]+)"\] = \{ id =', f.read()))


def parse_families(line, allowed):
    """'Pet: Bear, Cat' → ("only", [...]); 'Pet: every family but A, B and C' → ("except", [...])."""
    body = line[len("Pet:"):].strip()
    mode = "only"
    if body.startswith("every family but "):
        mode, body = "except", body[len("every family but "):]
    names = [FAMILY_FIX.get(n.strip(), n.strip()) for n in re.split(r",| and ", body) if n.strip()]
    unknown = [n for n in names if n not in allowed]
    if unknown:
        raise SystemExit("Unbekannte Tierfamilie in data.json: " + ", ".join(unknown))
    return mode, names


def lua_str(s):
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'


def main():
    tf = json.loads(fetch(TF_URL))
    text = plain_text(fetch(PETOPIA_URL))
    allowed = known_families()
    hunter = tf["spellbooks"]["Hunter"]
    tab = next(t for t in hunter["tabs"] if t["name"] == "Pets")
    rows, issues = [], []
    for name, rank in tab["spells"]:
        r = int(rank.split()[-1]) if rank else 1
        e = tf["spell_desc"].get("Hunter|%s|%s" % (name, rank)) or {}
        if not isinstance(e.get("id"), int):
            issues.append("%s %d: keine Zauber-ID in data.json" % (name, r))
            continue
        lv = re.sub(r"\D", "", e.get("lv", ""))
        row = {"name": name, "rank": r, "spell": e["id"], "level": int(lv) if lv else None}
        for line in e.get("l", []):
            if line and isinstance(line[0], str) and line[0].startswith("Pet:"):
                row["famMode"], row["families"] = parse_families(line[0], allowed)
        m = re.search(re.escape(name) + r" %d : Pet Level (\d+), Cost (\d+) TP\..*?Can be learned (from trainers|by taming)" % r, text)
        if m:
            row["petLevel"], row["tp"] = int(m.group(1)), int(m.group(2))
            row["source"] = "trainer" if m.group(3) == "from trainers" else "tame"
            # Petopia nennt die Begleiterstufe, data.json die Lernstufe. Ab Rang 2 sind beide gleich;
            # weicht ein Rang davon ab, ist eine der Quellen falsch.
            if r > 1 and row["level"] is not None and row["petLevel"] != row["level"]:
                row["check"] = "Petopia: Begleiterstufe %d, data.json: Stufe %d" % (row["petLevel"], row["level"])
        else:
            issues.append("%s %d: nicht bei Petopia gefunden" % (name, r))
        rows.append(row)

    out = [
        "-- Mentor Forever – Begleiter-Fähigkeiten. Erzeugt von tools/data/build_pet_abilities.py, nicht von Hand ändern.",
        "-- Quellen: Zauber-ID, Rang, Lernstufe (level) und Tierfamilien: talentsforever.com/data.json (CC BY 4.0, Spieldaten Forever).",
        "--          Begleiterstufe (petLevel), Ausbildungspunkte (tp) und Herkunft (source): wow-petopia.com/forever/abilities.php.",
        "-- source = \"trainer\": beim Tierlehrer; \"tame\": durch Zähmen (welches Tier welchen Rang lehrt: Taming.lua).",
        "-- families: nur diese Familien lernen die Fähigkeit; notFamilies: alle außer diesen. Ohne beides: alle Familien.",
        "-- check: die Quellen weichen ab, Wert im Spiel prüfen.",
        "",
        "MentorForever_Data = MentorForever_Data or {}",
        "MentorForever_Data.PetAbilities = {",
    ]
    for row in rows:
        parts = ["name = %s" % lua_str(row["name"]), "rank = %d" % row["rank"], "spell = %d" % row["spell"]]
        if row["level"] is not None:
            parts.append("level = %d" % row["level"])
        if "petLevel" in row:
            parts += ["petLevel = %d" % row["petLevel"], "tp = %d" % row["tp"], "source = %s" % lua_str(row["source"])]
        if "families" in row:
            key = "families" if row["famMode"] == "only" else "notFamilies"
            parts.append("%s = { %s }" % (key, ", ".join(lua_str(f) for f in row["families"])))
        if "check" in row:
            parts.append("check = %s" % lua_str(row["check"]))
        out.append("  { " + ", ".join(parts) + " },")
    out.append("}")
    with open(OUT, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(out) + "\n")
    print("%d Ränge geschrieben nach %s" % (len(rows), os.path.relpath(OUT, ROOT)))
    for i in issues:
        print("Hinweis:", i)
    for row in rows:
        if "check" in row:
            print("Zu prüfen: %s %d – %s" % (row["name"], row["rank"], row["check"]))


if __name__ == "__main__":
    main()
