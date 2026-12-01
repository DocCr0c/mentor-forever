-- Mentor Forever – Reisewege für „Lehrer finden“ (Stand 2026-12-01). Von Hand gepflegt, Format: docs/mentor/schnittstellen.md.
-- Nur belegte Verbindungen: jede Verbindung steht in mindestens zwei Quellen (src). Die Anlegestellen (Koordinaten)
-- stammen aus einer Quelle (loc = "fwmap"); wo nur sie den Ort nennt, steht check = true (im Spiel zu prüfen).
-- a, b = { map, x, y } Abfahrt und Ankunft (x, y von 0 bis 1). oneway = true: nur von a nach b.
-- kind: boat, zeppelin, skycutter, tram, portal. faction: "Alliance", "Horde" oder nil (beide).

MentorForever_Data = MentorForever_Data or {}
local D = MentorForever_Data
D.Sources = D.Sources or {}
D.Sources.fwmap = { name = "Forever WoW Map: Transport", url = "https://foreverwowmap.com/transport/", date = "2026-12-01", note = "Anlegestellen und Zeppelintürme mit Koordinaten" }
D.Sources.cwf = { name = "Classic WoW Forever: Boats and Zeppelins", url = "https://classicwowforever.com/boats-and-zeppelins/", date = "2026-12-01", note = "Schiffs- und Zeppelinverbindungen" }
D.Sources.fwow = { name = "Forever WoW: Boats and Zeppelins", url = "https://foreverwow.com/boats-and-zeppelins/", date = "2026-12-01", note = "Schiffs- und Zeppelinverbindungen" }
D.Sources.gryphon = { name = "Gryphon Atlas (Forever)", url = "https://gryphonatlas.com/forever/map", date = "2026-12-01", note = "Karte mit Verbindungen, Zephras-Zeppelin" }
D.Sources.wcmaps = { name = "Warcraft Maps: Travel", url = "https://warcraftmaps.com/travel", date = "2026-12-01", note = "Reiserouten aus den Spieldaten" }
D.Sources.wfbe = { name = "wowforever.be: Capital City Travel", url = "https://wowforever.be/guides/capital-city-travel/", date = "2026-12-01", note = "Portal in Rut'theran, Tiefenbahn" }
D.Sources.wikiruttheran = { name = "warcraft.wiki.gg: Rut'theran Village", url = "https://warcraft.wiki.gg/wiki/Rut%27theran_Village", date = "2026-12-01", note = "Portal im Baum nach Darnassus" }
D.Sources.icyzones = { name = "Icy Veins: every WoW Forever zone from 1 to 60", url = "https://www.icy-veins.com/wow-forever/news/not-sure-where-to-level-in-wow-forever-heres-every-zone-from-1-to-60/", date = "2026-12-01", note = "Stufenbereiche der Zonen (eine Quelle, zu prüfen)" }

D.Travel = {}

-- Landmassen, die man nicht zu Fuß verlassen kann, obwohl sie auf demselben Kontinent liegen.
-- Zahl oder Text: ganze Karte. Tabelle: Karte wird bei y = at geteilt (unterhalb = low, darüber = high).
-- Rut'theran liegt am Südrand der Karte Teldrassil; die Grenze 0.85 ist eine eigene Schätzung (zu prüfen).
D.Travel.Landmass = {
  [1457] = "teldrassil",
  [1438] = { at = 0.85, high = "teldrassil", low = "ruttheran" },
  [2521] = "zephras",
}

D.Travel.Links = {
  -- Allianz-Schiffe
  { kind = "boat", faction = "Alliance", a = { 1453, 0.218, 0.569 }, b = { 1439, 0.305, 0.409 }, src = { "cwf", "fwow", "wcmaps" }, loc = "fwmap", check = true }, -- Sturmwind Hafen <-> Auberdine
  { kind = "boat", faction = "Alliance", oneway = true, a = { 1437, 0.045, 0.567 }, b = { 1424, 0.507, 0.704 }, src = { "cwf", "fwow" }, loc = "fwmap", check = true }, -- Rundfahrt: Menethil -> Süderstade
  { kind = "boat", faction = "Alliance", oneway = true, a = { 1424, 0.507, 0.704 }, b = { 1439, 0.323, 0.441 }, src = { "cwf", "fwow" }, loc = "fwmap", check = true }, -- Rundfahrt: Süderstade -> Auberdine
  { kind = "boat", faction = "Alliance", oneway = true, a = { 1439, 0.323, 0.441 }, b = { 1437, 0.045, 0.567 }, src = { "cwf", "fwow" }, loc = "fwmap", check = true }, -- Rundfahrt: Auberdine -> Menethil
  { kind = "boat", faction = "Alliance", a = { 1437, 0.047, 0.638 }, b = { 1445, 0.717, 0.567 }, src = { "cwf", "fwow", "wcmaps" }, loc = "fwmap", check = true }, -- Menethil <-> Theramore
  { kind = "boat", faction = "Alliance", a = { 1439, 0.333, 0.398 }, b = { 1438, 0.548, 0.972 }, src = { "cwf", "fwow", "wcmaps" }, loc = "fwmap", check = true }, -- Auberdine <-> Rut'theran
  { kind = "boat", faction = "Alliance", a = { 1444, 0.431, 0.428 }, b = { 1444, 0.31, 0.395 }, src = { "cwf", "fwow" }, loc = "fwmap", check = true }, -- Fähre zur Mondfederfeste
  -- Portal im Baum von Rut'theran nach Darnassus. Der Ankunftsort ist nicht belegt; Mentor rechnet mit der Kartenmitte.
  { kind = "portal", faction = "Alliance", oneway = true, a = { 1438, 0.548, 0.972 }, b = { 1457 }, src = { "wfbe", "wikiruttheran" }, check = true },
  -- Tiefenbahn
  { kind = "tram", faction = "Alliance", a = { 1453, 0.666, 0.347 }, b = { 1455, 0.73, 0.502 }, src = { "wfbe", "wcmaps" }, loc = "fwmap", check = true }, -- Sturmwind <-> Eisenschmiede
  -- Neutrale Schiffe
  { kind = "boat", a = { 1413, 0.638, 0.388 }, b = { 1434, 0.257, 0.731 }, src = { "cwf", "fwow", "wcmaps" }, loc = "fwmap", check = true }, -- Ratschet <-> Beutebucht
  { kind = "boat", a = { 1446, 0.686, 0.23 }, b = { 2548, 0.806, 0.546 }, src = { "cwf", "fwow" }, loc = "fwmap", check = true }, -- Hafen Dampfdruck (Tanaris) <-> Hafen Pulverzünder (Riverglades); eine Quelle nennt nur Horde
  -- Zephras
  { kind = "skycutter", faction = "Alliance", a = { 2521, 0.658, 0.838 }, b = { 1416, 0.128, 0.512 }, src = { "cwf", "gryphon", "wcmaps" }, loc = "fwmap" }, -- Valanaar <-> Dalaran (Alteracgebirge)
  { kind = "zeppelin", faction = "Horde", a = { 2521, 0.577, 0.81 }, b = { 1412, 0.343, 0.261 }, src = { "cwf", "gryphon", "wcmaps" }, loc = "fwmap" }, -- Valanaar <-> Mulgore
  -- Horde-Zeppeline
  { kind = "zeppelin", faction = "Horde", a = { 1411, 0.505, 0.127 }, b = { 1434, 0.312, 0.304 }, src = { "cwf", "fwow", "wcmaps" }, loc = "fwmap", check = true }, -- Orgrimmar <-> Grom'gol
  { kind = "zeppelin", faction = "Horde", a = { 1411, 0.51, 0.139 }, b = { 1420, 0.606, 0.589 }, src = { "cwf", "fwow", "wcmaps" }, loc = "fwmap", check = true }, -- Orgrimmar <-> Unterstadt
  { kind = "zeppelin", faction = "Horde", a = { 1420, 0.619, 0.589 }, b = { 1434, 0.315, 0.291 }, src = { "cwf", "fwow", "wcmaps" }, loc = "fwmap", check = true }, -- Unterstadt <-> Grom'gol
}

-- Stufenbereich je Zone { min, max } (Quelle icyzones, eine Quelle, zu prüfen). Hauptstädte haben keinen Bereich;
-- Tausend Nadeln nennt die Quelle nur mit Stufe 25.
-- Mentor meidet Lehrer in Zonen, deren Mindeststufe weit über der eigenen liegt.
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
