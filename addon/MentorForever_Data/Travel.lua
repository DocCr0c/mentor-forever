-- Mentor Forever – travel links for "Find trainer" (as of 2026-12-01). Maintained by hand,
-- format: docs/mentor/schnittstellen.md.
-- Documented links only: every link is in at least two sources (src). The docks (coordinates) come from
-- one source (loc = "fwmap"); where only that source names the spot, check = true (to check in the game).
-- a, b = { map, x, y } departure and arrival (x, y from 0 to 1). oneway = true: only from a to b.
-- kind: boat, zeppelin, skycutter, tram, portal. faction: "Alliance", "Horde" or nil (both).

MentorForever_Data = MentorForever_Data or {}
local D = MentorForever_Data
D.Sources = D.Sources or {}
D.Sources.fwmap = { name = "Forever WoW Map: Transport", url = "https://foreverwowmap.com/transport/", date = "2026-12-01", note = "Docks and zeppelin towers with coordinates" }
D.Sources.cwf = { name = "Classic WoW Forever: Boats and Zeppelins", url = "https://classicwowforever.com/boats-and-zeppelins/", date = "2026-12-01", note = "Boat and zeppelin links" }
D.Sources.fwow = { name = "Forever WoW: Boats and Zeppelins", url = "https://foreverwow.com/boats-and-zeppelins/", date = "2026-12-01", note = "Boat and zeppelin links" }
D.Sources.gryphon = { name = "Gryphon Atlas (Forever)", url = "https://gryphonatlas.com/forever/map", date = "2026-12-01", note = "Map with links, Zephras zeppelin" }
D.Sources.wcmaps = { name = "Warcraft Maps: Travel", url = "https://warcraftmaps.com/travel", date = "2026-12-01", note = "Travel routes from the game data" }
D.Sources.wfbe = { name = "wowforever.be: Capital City Travel", url = "https://wowforever.be/guides/capital-city-travel/", date = "2026-12-01", note = "Portal in Rut'theran, Deeprun Tram" }
D.Sources.wikiruttheran = { name = "warcraft.wiki.gg: Rut'theran Village", url = "https://warcraft.wiki.gg/wiki/Rut%27theran_Village", date = "2026-12-01", note = "Portal in the tree to Darnassus" }
D.Sources.icyzones = { name = "Icy Veins: every WoW Forever zone from 1 to 60", url = "https://www.icy-veins.com/wow-forever/news/not-sure-where-to-level-in-wow-forever-heres-every-zone-from-1-to-60/", date = "2026-12-01", note = "Zone level ranges (single source, to check)" }

D.Travel = {}

-- Landmasses you cannot leave on foot although they are on the same continent.
-- Number or text: the whole map. Table: the map is split at y = at (south of it, y >= at = low; north = high).
-- Rut'theran lies on the southern edge of the Teldrassil map; the 0.85 boundary is our own estimate (to check).
D.Travel.Landmass = {
  [1457] = "teldrassil",
  [1438] = { at = 0.85, high = "teldrassil", low = "ruttheran" },
  [2521] = "zephras",
}

D.Travel.Links = {
  -- Alliance boats
  { kind = "boat", faction = "Alliance", a = { 1453, 0.218, 0.569 }, b = { 1439, 0.305, 0.409 }, src = { "cwf", "fwow", "wcmaps" }, loc = "fwmap", check = true }, -- Stormwind Harbor <-> Auberdine
  { kind = "boat", faction = "Alliance", oneway = true, a = { 1437, 0.045, 0.567 }, b = { 1424, 0.507, 0.704 }, src = { "cwf", "fwow" }, loc = "fwmap", check = true }, -- Round trip: Menethil -> Southshore
  { kind = "boat", faction = "Alliance", oneway = true, a = { 1424, 0.507, 0.704 }, b = { 1439, 0.323, 0.441 }, src = { "cwf", "fwow" }, loc = "fwmap", check = true }, -- Round trip: Southshore -> Auberdine
  { kind = "boat", faction = "Alliance", oneway = true, a = { 1439, 0.323, 0.441 }, b = { 1437, 0.045, 0.567 }, src = { "cwf", "fwow" }, loc = "fwmap", check = true }, -- Round trip: Auberdine -> Menethil
  { kind = "boat", faction = "Alliance", a = { 1437, 0.047, 0.638 }, b = { 1445, 0.717, 0.567 }, src = { "cwf", "fwow", "wcmaps" }, loc = "fwmap", check = true }, -- Menethil <-> Theramore
  { kind = "boat", faction = "Alliance", a = { 1439, 0.333, 0.398 }, b = { 1438, 0.548, 0.972 }, src = { "cwf", "fwow", "wcmaps" }, loc = "fwmap", check = true }, -- Auberdine <-> Rut'theran
  { kind = "boat", faction = "Alliance", a = { 1444, 0.431, 0.428 }, b = { 1444, 0.31, 0.395 }, src = { "cwf", "fwow" }, loc = "fwmap", check = true }, -- Ferry to Feathermoon Stronghold
  -- Portal in the Rut'theran tree to Darnassus. The arrival spot is not documented, so Mentor assumes the
  -- middle of the map.
  { kind = "portal", faction = "Alliance", oneway = true, a = { 1438, 0.548, 0.972 }, b = { 1457 }, src = { "wfbe", "wikiruttheran" }, check = true },
  -- Deeprun Tram
  { kind = "tram", faction = "Alliance", a = { 1453, 0.666, 0.347 }, b = { 1455, 0.73, 0.502 }, src = { "wfbe", "wcmaps" }, loc = "fwmap", check = true }, -- Stormwind <-> Ironforge
  -- Neutral boats
  { kind = "boat", a = { 1413, 0.638, 0.388 }, b = { 1434, 0.257, 0.731 }, src = { "cwf", "fwow", "wcmaps" }, loc = "fwmap", check = true }, -- Ratchet <-> Booty Bay
  { kind = "boat", a = { 1446, 0.686, 0.23 }, b = { 2548, 0.806, 0.546 }, src = { "cwf", "fwow" }, loc = "fwmap", check = true }, -- Steamwheedle Port (Tanaris) <-> Riverglades port (deDE: Hafen Pulverzünder); one source lists it for Horde only
  -- Zephras
  { kind = "skycutter", faction = "Alliance", a = { 2521, 0.658, 0.838 }, b = { 1416, 0.128, 0.512 }, src = { "cwf", "gryphon", "wcmaps" }, loc = "fwmap" }, -- Valanaar <-> Dalaran (Alterac Mountains)
  { kind = "zeppelin", faction = "Horde", a = { 2521, 0.577, 0.81 }, b = { 1412, 0.343, 0.261 }, src = { "cwf", "gryphon", "wcmaps" }, loc = "fwmap" }, -- Valanaar <-> Mulgore
  -- Horde zeppelins
  { kind = "zeppelin", faction = "Horde", a = { 1411, 0.505, 0.127 }, b = { 1434, 0.312, 0.304 }, src = { "cwf", "fwow", "wcmaps" }, loc = "fwmap", check = true }, -- Orgrimmar <-> Grom'gol
  { kind = "zeppelin", faction = "Horde", a = { 1411, 0.51, 0.139 }, b = { 1420, 0.606, 0.589 }, src = { "cwf", "fwow", "wcmaps" }, loc = "fwmap", check = true }, -- Orgrimmar <-> Undercity
  { kind = "zeppelin", faction = "Horde", a = { 1420, 0.619, 0.589 }, b = { 1434, 0.315, 0.291 }, src = { "cwf", "fwow", "wcmaps" }, loc = "fwmap", check = true }, -- Undercity <-> Grom'gol
}

-- Level range per zone { min, max } (source icyzones, a single source, to check). Capital cities have no range;
-- the source gives Thousand Needles only as level 25.
-- Mentor avoids trainers in zones whose minimum level is far above the player's.
D.Travel.ZoneLevels = {
  [1438] = { 1, 10 }, [1411] = { 1, 10 }, [1412] = { 1, 10 }, [1420] = { 1, 10 }, [1429] = { 1, 10 }, [1426] = { 1, 10 },
  [2521] = { 1, 12 },
  [1439] = { 10, 20 }, [1436] = { 10, 20 }, [1432] = { 10, 20 }, [1421] = { 10, 20 }, [1413] = { 10, 25 },
  [1442] = { 15, 25 }, [1433] = { 15, 25 },
  [1440] = { 18, 30 }, [1431] = { 18, 30 }, [1424] = { 20, 30 }, [1437] = { 20, 30 }, [1441] = { 25 },
  [1443] = { 30, 40 }, [1417] = { 30, 40 }, [1416] = { 30, 40 }, [1434] = { 30, 45 },
  [1445] = { 35, 45 }, [1418] = { 35, 45 }, [1435] = { 35, 45 }, [2548] = { 35, 45 },
  [1444] = { 40, 50 }, [1446] = { 40, 50 }, [1425] = { 40, 50 },
  [1447] = { 45, 55 }, [1427] = { 45, 50 }, [1419] = { 45, 55 },
  [1448] = { 48, 55 }, [1449] = { 48, 55 }, [1428] = { 50, 58 }, [1430] = { 50, 60 },
  [1422] = { 51, 58 }, [1423] = { 53, 60 }, [1451] = { 55, 60 }, [1452] = { 55, 60 },
}
