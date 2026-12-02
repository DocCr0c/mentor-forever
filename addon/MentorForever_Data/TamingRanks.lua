-- Mentor Forever – taming beasts for pet ability ranks that had no beast in Taming.lua (generated) yet.
-- Maintained by hand, facts with a source only (src = source of the rank taught, loc = source of the coordinates).
-- Wowhead entries: beast, level, rank taught and spawn points from the Forever NPC page (up to 3 clusters as spots).
-- Same format as Taming (docs/mentor/schnittstellen.md). The entries are appended to MentorForever_Data.Taming
-- so that the map, window and guide use them like every other taming spot.
-- check = true: not yet confirmed in the game.

MentorForever_Data = MentorForever_Data or {}
local D = MentorForever_Data
D.Taming = D.Taming or {}
D.Sources = D.Sources or {}
D.Sources.wowhead = { name = "Wowhead (WoW Forever)", url = "https://www.wowhead.com/forever/", date = "2026-12-01", note = "which beast teaches a rank, and spawn points of new Forever beasts (facts only)" }
for _, e in ipairs({
  { npc = 4724, family = "Tallstrider", minLevel = 30, maxLevel = 31, map = 1443, x = 0.376, y = 0.318, abilities = { { spell = 1265901 }, { spell = 23099 } }, name = { enUS = "Sandstrider" }, src = "petopia", loc = "wiki", check = true }, -- Only one point (wiki, Forever map); Desolace heavily changed in Forever
  { npc = 4725, family = "Tallstrider", minLevel = 39, maxLevel = 40, map = 1443, x = 0.31, y = 0.748, abilities = { { spell = 1265902 }, { spell = 1755 }, { spell = 23099 } }, name = { enUS = "Crazed Sandstrider" }, src = "petopia", loc = "wiki", check = true }, -- Level: Petopia 39–40, wiki 37–39; only one point (wiki, Forever map)
  { npc = 4342, family = "Crocolisk", minLevel = 36, maxLevel = 37, map = 1445, x = 0.292, y = 0.484, abilities = { { spell = 1264929 } }, name = { enUS = "Drywallow Vicejaw" }, src = "petopia", loc = "wiki", check = true }, -- Point from the Classic map (wiki); in Forever only Petopia confirms it
  { npc = 258331, family = "Boar", minLevel = 36, maxLevel = 37, map = 2548, spots = { { map = 2548, x = 0.742, y = 0.41 }, { map = 2548, x = 0.702, y = 0.374 }, { map = 2548, x = 0.257, y = 0.62 } }, abilities = { { spell = 26179 } }, name = { enUS = "Young Paletusk" }, src = "wowhead", check = true }, -- Riverglades, Forever beast
  { npc = 262037, family = "Bat", minLevel = 37, maxLevel = 38, map = 2548, x = 0.602, y = 0.845, abilities = { { spell = 1264480 } }, name = { enUS = "Roosting Duskbat" }, src = "wowhead", check = true }, -- Only 4 points, all in one place
  { npc = 256807, family = "Crab", minLevel = 39, maxLevel = 40, map = 2548, spots = { { map = 2548, x = 0.857, y = 0.276 }, { map = 2548, x = 0.879, y = 0.308 }, { map = 2548, x = 0.796, y = 0.492 } }, abilities = { { spell = 1264741 } }, name = { enUS = "Shore Crawler" }, src = "wowhead", check = true }, -- Not the Shore Crawler 1216 from Westfall
  { npc = 272389, family = "Bird of Prey", minLevel = 34, maxLevel = 36, map = 1416, spots = { { map = 1416, x = 0.257, y = 0.451 }, { map = 1416, x = 0.313, y = 0.347 }, { map = 1416, x = 0.292, y = 0.392 } }, abilities = { { spell = 1265056 } }, name = { enUS = "Marsh Owl" }, src = "wowhead", check = true }, -- Alterac Mountains
  { npc = 211965, family = "Bird of Prey", minLevel = 25, maxLevel = 25, map = 1437, x = 0.472, y = 0.648, abilities = { { spell = 1265055 } }, name = { enUS = "Carrodin" }, src = "wowhead", check = true }, -- Rare
  { npc = 272384, family = "Crocolisk", minLevel = 48, maxLevel = 49, map = 1445, x = 0.504, y = 0.611, abilities = { { spell = 1264930 } }, name = { enUS = "Elder Daggermaw" }, src = "wowhead", check = true }, -- 4 points, all in one place
  { npc = 5985, family = "Hyena", minLevel = 49, maxLevel = 50, map = 1419, spots = { { map = 1419, x = 0.598, y = 0.386 }, { map = 1419, x = 0.582, y = 0.436 }, { map = 1419, x = 0.608, y = 0.44 } }, abilities = { { spell = 1265041 } }, name = { enUS = "Snickerfang Hyena" }, src = "wowhead", check = true }, -- Classic beast, rank per Wowhead Forever
  { npc = 272391, family = "Tallstrider", minLevel = 56, maxLevel = 57, map = 1450, spots = { { map = 1450, x = 0.402, y = 0.558 }, { map = 1450, x = 0.356, y = 0.584 }, { map = 1450, x = 0.59, y = 0.734 } }, abilities = { { spell = 1265903 } }, name = { enUS = "Moonstrider" }, src = "wowhead", check = true }, -- Moonglade
  { npc = 272386, family = "Hyena", minLevel = 60, maxLevel = 60, map = 1419, spots = { { map = 1419, x = 0.576, y = 0.344 }, { map = 1419, x = 0.583, y = 0.431 }, { map = 1419, x = 0.589, y = 0.398 } }, abilities = { { spell = 1265042 } }, name = { enUS = "Snickerfang Matriarch" }, src = "wowhead", check = true }, -- Blasted Lands
}) do
  table.insert(D.Taming, e)
end
