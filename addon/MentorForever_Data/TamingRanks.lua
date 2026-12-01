-- Mentor Forever – Zähm-Tiere für Begleiter-Ränge, die in Taming.lua (erzeugt) noch kein Tier hatten.
-- Von Hand gepflegt, nur Fakten mit Quelle (src = Quelle des gelehrten Rangs, loc = Quelle der Koordinaten).
-- Wowhead-Einträge: Tier, Stufe, gelehrter Rang und Fundorte von der Forever-NPC-Seite (bis zu 3 Häufungen als spots).
-- Gleiches Format wie Taming (docs/mentor/schnittstellen.md); die Einträge werden an MentorForever_Data.Taming
-- angehängt, damit Karte, Fenster und Guide sie wie alle anderen Zähm-Orte nutzen.
-- check = true: noch nicht im Spiel bestätigt.

MentorForever_Data = MentorForever_Data or {}
local D = MentorForever_Data
D.Taming = D.Taming or {}
D.Sources = D.Sources or {}
D.Sources.wowhead = { name = "Wowhead (WoW Forever)", url = "https://www.wowhead.com/forever/", date = "2026-12-01", note = "welches Tier einen Rang lehrt und Fundorte neuer Forever-Tiere (nur Fakten)" }
for _, e in ipairs({
  { npc = 4724, family = "Tallstrider", minLevel = 30, maxLevel = 31, map = 1443, x = 0.376, y = 0.318, abilities = { { spell = 1265901 }, { spell = 23099 } }, name = { enUS = "Sandstrider" }, src = "petopia", loc = "wiki", check = true }, -- nur ein Punkt (Wiki, Forever-Karte); Desolace in Forever stark verändert
  { npc = 4725, family = "Tallstrider", minLevel = 39, maxLevel = 40, map = 1443, x = 0.31, y = 0.748, abilities = { { spell = 1265902 }, { spell = 1755 }, { spell = 23099 } }, name = { enUS = "Crazed Sandstrider" }, src = "petopia", loc = "wiki", check = true }, -- Stufe: Petopia 39–40, Wiki 37–39; nur ein Punkt (Wiki, Forever-Karte)
  { npc = 4342, family = "Crocolisk", minLevel = 36, maxLevel = 37, map = 1445, x = 0.292, y = 0.484, abilities = { { spell = 1264929 } }, name = { enUS = "Drywallow Vicejaw" }, src = "petopia", loc = "wiki", check = true }, -- Punkt von der Classic-Karte (Wiki); in Forever nur durch Petopia belegt
  { npc = 258331, family = "Boar", minLevel = 36, maxLevel = 37, map = 2548, spots = { { map = 2548, x = 0.742, y = 0.41 }, { map = 2548, x = 0.702, y = 0.374 }, { map = 2548, x = 0.257, y = 0.62 } }, abilities = { { spell = 26179 } }, name = { enUS = "Young Paletusk" }, src = "wowhead", check = true }, -- Riverglades, Forever-Tier
  { npc = 262037, family = "Bat", minLevel = 37, maxLevel = 38, map = 2548, x = 0.602, y = 0.845, abilities = { { spell = 1264480 } }, name = { enUS = "Roosting Duskbat" }, src = "wowhead", check = true }, -- nur 4 Punkte, alle an einer Stelle
  { npc = 256807, family = "Crab", minLevel = 39, maxLevel = 40, map = 2548, spots = { { map = 2548, x = 0.857, y = 0.276 }, { map = 2548, x = 0.879, y = 0.308 }, { map = 2548, x = 0.796, y = 0.492 } }, abilities = { { spell = 1264741 } }, name = { enUS = "Shore Crawler" }, src = "wowhead", check = true }, -- nicht der Shore Crawler 1216 aus Westfall
  { npc = 272389, family = "Bird of Prey", minLevel = 34, maxLevel = 36, map = 1416, spots = { { map = 1416, x = 0.257, y = 0.451 }, { map = 1416, x = 0.313, y = 0.347 }, { map = 1416, x = 0.292, y = 0.392 } }, abilities = { { spell = 1265056 } }, name = { enUS = "Marsh Owl" }, src = "wowhead", check = true }, -- Alteracgebirge
  { npc = 211965, family = "Bird of Prey", minLevel = 25, maxLevel = 25, map = 1437, x = 0.472, y = 0.648, abilities = { { spell = 1265055 } }, name = { enUS = "Carrodin" }, src = "wowhead", check = true }, -- Selten (Rare)
  { npc = 272384, family = "Crocolisk", minLevel = 48, maxLevel = 49, map = 1445, x = 0.504, y = 0.611, abilities = { { spell = 1264930 } }, name = { enUS = "Elder Daggermaw" }, src = "wowhead", check = true }, -- 4 Punkte, alle an einer Stelle
  { npc = 5985, family = "Hyena", minLevel = 49, maxLevel = 50, map = 1419, spots = { { map = 1419, x = 0.598, y = 0.386 }, { map = 1419, x = 0.582, y = 0.436 }, { map = 1419, x = 0.608, y = 0.44 } }, abilities = { { spell = 1265041 } }, name = { enUS = "Snickerfang Hyena" }, src = "wowhead", check = true }, -- Classic-Tier, Rang laut Wowhead Forever
  { npc = 272391, family = "Tallstrider", minLevel = 56, maxLevel = 57, map = 1450, spots = { { map = 1450, x = 0.402, y = 0.558 }, { map = 1450, x = 0.356, y = 0.584 }, { map = 1450, x = 0.59, y = 0.734 } }, abilities = { { spell = 1265903 } }, name = { enUS = "Moonstrider" }, src = "wowhead", check = true }, -- Mondlichtung
  { npc = 272386, family = "Hyena", minLevel = 60, maxLevel = 60, map = 1419, spots = { { map = 1419, x = 0.576, y = 0.344 }, { map = 1419, x = 0.583, y = 0.431 }, { map = 1419, x = 0.589, y = 0.398 } }, abilities = { { spell = 1265042 } }, name = { enUS = "Snickerfang Matriarch" }, src = "wowhead", check = true }, -- Verwüstete Lande
}) do
  table.insert(D.Taming, e)
end
