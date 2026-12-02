-- Mentor Forever – data: class quests by level for the "Class quests" tab (Core/ClassQuests.lua).
-- Maintained by hand (rule D3). Quest IDs, order, givers and places from the client data at ForeverChanges
-- (build 1.60.1.71139), NPC IDs from the trainer list or a second source. check = true: still to check.
-- Names (enUS) are only a fallback; the addon shows quest, NPC and item names from the game.

MentorForever_Data = MentorForever_Data or {}
local D = MentorForever_Data
D.Sources = D.Sources or {}
D.Sources.fc = { name = "ForeverChanges: Hunter quests", url = "https://foreverchanges.pro/quests/hunter", date = "2026-12-02", note = "Quest IDs, chains, givers, places and objectives read from the Forever client 1.60.1.71139; facts only" }
D.Sources.cc = { name = "Conquest Capped: WoW Forever Hunter Class Quests", url = "https://www.conquestcapped.com/guides/wow-forever/hunter-class-quests/", date = "2026-12-02", note = "NPC IDs of quest givers and beasts to tame" }
D.Sources.roadmap = { name = "ForeverChanges: road to launch (Blizzard's 2026-2027 roadmap)", url = "https://foreverchanges.pro/beta", date = "2026-12-02", note = "Raids open on 2026-12-09: Barrow Deeps, Hyjal Summit, Onyxia's Lair; no Molten Core" }

D.Sources.fcwl = { name = "ForeverChanges: Warlock quests", url = "https://foreverchanges.pro/quests/warlock", date = "2026-12-02", note = "Quest IDs, chains, givers, places and objectives read from the Forever client 1.60.1.71139; facts only" }
D.Sources.ccwl = { name = "Conquest Capped: WoW Forever Warlock Quests", url = "https://conquestcapped.com/guides/wow-forever/wow-forever-warlock-quests/", date = "2026-11-27", note = "NPC, quest and item IDs of the warlock chains; playable in the beta up to level 30" }

D.Sources.fcmage = { name = "ForeverChanges: Mage quests", url = "https://foreverchanges.pro/quests/mage", date = "2026-12-02", note = "Quest IDs, chains, givers, positions and objectives read from the Forever client 1.60.1.71139; facts only" }
D.Sources.ccmage = { name = "Conquest Capped: WoW Forever Mage Class Quests", url = "https://conquestcapped.com/guides/wow-forever/mage-class-quests/", date = "2026-11-26", note = "Quest, NPC and item IDs; only source for A Lesson in Literacy (82084) and Scalebeard (90789)" }
D.Sources.ivmage = { name = "Icy Veins: WoW Forever Mage Class Quests", url = "https://www.icy-veins.com/wow-forever/mage-class-quests", date = "2026-10-27", note = "Order of the chains, places of quest items, rewards" }

D.Sources.fcdruid = { name = "ForeverChanges: Druid quests", url = "https://foreverchanges.pro/quests/druid", date = "2026-12-02", note = "Quest IDs, chains, givers, positions and objectives read from the Forever client 1.60.1.71139; facts only" }
D.Sources.ccdruid = { name = "Conquest Capped: WoW Forever Druid Forms", url = "https://conquestcapped.com/guides/wow-forever/wow-forever-druid-forms/", date = "2026-11-26", note = "NPC, quest and item IDs of the Bear, Aquatic and Cat Form chains" }
D.Sources.wtdruid = { name = "Warcraft Tavern: Druid Aquatic Form & Cure Poison Quests / Skyborne Druid Quests", url = "https://www.warcrafttavern.com/forever/guides/druid-aquatic-form-cure-poison-quests/", date = "2026-12-02", note = "Positions of Tajarri, Alanndarian Nightsong, Tonga Runetotem, Lotheluum Starbreeze and Urs'endris; spells each chain teaches" }
D.Sources.ivdruid = { name = "Icy Veins: WoW Forever Druid Class Quests", url = "https://www.icy-veins.com/wow-forever/druid-class-quests", date = "2026-10-31", note = "Order of the Bear, Aquatic and Cat Form chains; places of quest items" }

D.Sources.fcsham = { name = "ForeverChanges: Shaman quests", url = "https://foreverchanges.pro/quests/shaman", date = "2026-12-02", note = "Quest IDs, chains, givers, positions, objectives and rewards read from the Forever client 1.60.1.71139; facts only" }
D.Sources.ccsham = { name = "Conquest Capped: WoW Forever Shaman Totem Quests", url = "https://conquestcapped.com/guides/wow-forever/wow-forever-shaman-totem-quests/", date = "2026-11-25", note = "NPC and item IDs of the totem quests; Teo Hammerstorm as 257446 (Trainers.lua: 37115)" }
D.Sources.ivsham = { name = "Icy Veins: WoW Forever Shaman Class Quests", url = "https://www.icy-veins.com/wow-forever/shaman-class-quests", date = "2026-10-31", note = "Order of the chains; Skyborne take the Horde water chain; Horde chain of The Tempest's Weapons without quest IDs" }

D.ClassQuests = {
  -- NPCs that are not in Trainers.lua: quest givers and beasts to tame. A step refers to them by key.
  -- Without map, x, y there is no waypoint; with map alone the zone is shown.
  Npcs = {
    gornek = { map = 1411, x = 0.421, y = 0.683, name = { enUS = "Gornek" }, src = "fc" },
    grull = { map = 1412, x = 0.445, y = 0.775, name = { enUS = "Grull Hawkwind" }, src = "fc" },
    sten = { map = 1426, x = 0.299, y = 0.712, name = { enUS = "Sten Stoutarm" }, src = "fc" },
    ilthalaine = { map = 1438, x = 0.587, y = 0.443, name = { enUS = "Conservator Ilthalaine" }, src = "fc" },
    rorian = { map = 2521, x = 0.421, y = 0.235, name = { enUS = "Rorian the Dayseeker" }, src = "fc" },
    elayaa = { npc = 254084, map = 2521, x = 0.452, y = 0.444, name = { enUS = "Elayaa Easewind" }, src = "cc", loc = "fc", check = true },
    queldora = { npc = 254411, map = 2521, x = 0.596, y = 0.726, name = { enUS = "Quel'dora Quickgale" }, src = "cc", loc = "fc", check = true },
    isaac = { npc = 258930, map = 1429, x = 0.417, y = 0.665, name = { enUS = "Isaac Chan" }, src = "cc", loc = "fc", check = true },
    ogtinc = { npc = 8405, map = 1447, x = 0.424, y = 0.426, name = { enUS = "Ogtinc" }, src = "cc", loc = "fc", check = true },
    vartrus = { map = 1448, name = { enUS = "Vartrus the Ancient" }, src = "fc", check = true }, -- zone from the objective of 7636, no position
    hastat = { map = 1448, name = { enUS = "Hastat the Ancient" }, src = "fc", check = true }, -- zone from the objective of 7634
    stoma = { map = 1448, name = { enUS = "Stoma the Ancient" }, src = "fc", check = true }, -- zone from the objective of 7635
    -- Beasts for the taming quests (no positions in the sources; 822 and 1196 have spots in Taming.lua)
    largeCragBoar = { npc = 1126, name = { enUS = "Large Crag Boar" }, src = "cc", check = true },
    snowLeopard = { npc = 1201, name = { enUS = "Snow Leopard" }, src = "cc", check = true },
    iceClawBear = { npc = 1196, name = { enUS = "Ice Claw Bear" }, src = "cc", check = true },
    webwoodLurker = { npc = 1998, name = { enUS = "Webwood Lurker" }, src = "cc", check = true },
    nightsaberStalker = { npc = 2043, name = { enUS = "Nightsaber Stalker" }, src = "cc", check = true },
    strigidScreecher = { npc = 1996, name = { enUS = "Strigid Screecher" }, src = "cc", check = true },
    direMottledBoar = { npc = 3099, name = { enUS = "Dire Mottled Boar" }, src = "cc", check = true },
    surfCrawler = { npc = 3107, name = { enUS = "Surf Crawler" }, src = "cc", check = true },
    armoredScorpid = { npc = 3126, name = { enUS = "Armored Scorpid" }, src = "cc", check = true },
    adultPlainstrider = { npc = 2956, name = { enUS = "Adult Plainstrider" }, src = "cc", check = true },
    prairieStalker = { npc = 2959, name = { enUS = "Prairie Stalker" }, src = "cc", check = true },
    swoop = { npc = 2970, name = { enUS = "Swoop" }, src = "cc", check = true },
    rockhideBoar = { npc = 524, name = { enUS = "Rockhide Boar" }, src = "cc", check = true },
    grayForestWolf = { npc = 1922, name = { enUS = "Gray Forest Wolf" }, src = "cc", check = true },
    youngForestBear = { npc = 822, name = { enUS = "Young Forest Bear" }, src = "cc", check = true },
    windsongCrawler = { npc = 254588, name = { enUS = "Windsong Crawler" }, src = "cc", check = true },
    orneryGalestrider = { npc = 251707, name = { enUS = "Ornery Galestrider" }, src = "cc", check = true },
    vuldrenAlpha = { npc = 250874, name = { enUS = "Vuldren Alpha" }, src = "cc", check = true },
    -- Warlock quest givers (NPC IDs: Conquest Capped, positions: ForeverChanges). No position where the sources
    -- disagree (Gakin: Classic 39.2/85.2 against 25.4/78.4 seen in Forever) or name none (Lago, Krom).
    mcbride = { npc = 197, map = 1429, x = 0.489, y = 0.416, name = { enUS = "Marshal McBride" }, src = "ccwl", loc = "fcwl" },
    sarvis = { npc = 1569, map = 1420, x = 0.308, y = 0.662, name = { enUS = "Shadow Priest Sarvis" }, src = "ccwl", loc = "fcwl" },
    venya = { npc = 5667, map = 1420, x = 0.310, y = 0.664, name = { enUS = "Venya Marthand" }, src = "ccwl", loc = "fcwl" },
    ruzan = { npc = 5765, map = 1411, x = 0.426, y = 0.690, name = { enUS = "Ruzan" }, src = "ccwl", loc = "fcwl" },
    zureetha = { map = 1411, x = 0.428, y = 0.691, name = { enUS = "Zureetha Fargaze" }, src = "fcwl" },
    remen = { npc = 6121, map = 1429, x = 0.445, y = 0.663, name = { enUS = "Remen Marcot" }, src = "ccwl", loc = "fcwl" },
    lago = { npc = 6120, map = 1455, name = { enUS = "Lago Blackwrench" }, src = "ccwl", check = true },
    gakin = { npc = 6122, map = 1453, name = { enUS = "Gakin the Darkbinder" }, src = "ccwl", check = true },
    ophek = { npc = 3294, map = 1411, x = 0.544, y = 0.413, name = { enUS = "Ophek" }, src = "ccwl", loc = "fcwl" },
    ganrul = { npc = 5875, map = 1454, x = 0.482, y = 0.453, name = { enUS = "Gan'rul Bloodeye" }, src = "ccwl", loc = "fcwl" },
    ageron = { npc = 5724, map = 1420, x = 0.616, y = 0.527, name = { enUS = "Ageron Kargal" }, src = "ccwl", loc = "fcwl" },
    carendin = { npc = 5675, map = 1458, x = 0.851, y = 0.260, name = { enUS = "Carendin Halgar" }, src = "ccwl", loc = "fcwl" },
    takar = { npc = 6244, map = 1413, x = 0.493, y = 0.571, name = { enUS = "Takar the Seer" }, src = "ccwl", loc = "fcwl" },
    cazul = { npc = 5909, map = 1454, x = 0.471, y = 0.464, name = { enUS = "Cazul" }, src = "ccwl", loc = "fcwl" },
    zankaja = { npc = 5910, map = 1454, x = 0.370, y = 0.594, name = { enUS = "Zankaja" }, src = "ccwl", loc = "fcwl" },
    gazrog = { npc = 3464, map = 1413, x = 0.519, y = 0.303, name = { enUS = "Gazrog" }, src = "ccwl", loc = "fcwl" },
    kenzigla = { npc = 4197, map = 1442, x = 0.732, y = 0.951, name = { enUS = "Ken'zigla" }, src = "ccwl", loc = "fcwl" },
    logmar = { npc = 5911, map = 1413, x = 0.446, y = 0.593, name = { enUS = "Grunt Logmar" }, src = "ccwl", loc = "fcwl" },
    dogran = { npc = 5908, map = 1413, x = 0.433, y = 0.479, name = { enUS = "Grunt Dogran" }, src = "ccwl", loc = "fcwl" },
    godrick = { npc = 5693, map = 1458, x = 0.848, y = 0.148, name = { enUS = "Godrick Farsan" }, src = "ccwl", loc = "fcwl" },
    magar = { npc = 3363, map = 1454, x = 0.634, y = 0.502, name = { enUS = "Magar" }, src = "ccwl", loc = "fcwl" },
    doan = { npc = 6247, map = 1413, x = 0.493, y = 0.572, name = { enUS = "Doan Karhan" }, src = "ccwl", loc = "fcwl" },
    strahad = { npc = 6251, map = 1413, x = 0.626, y = 0.355, name = { enUS = "Strahad Farsan" }, src = "ccwl", loc = "fcwl" },
    krom = { npc = 6294, map = 1455, name = { enUS = "Krom Stoutarm" }, src = "ccwl", check = true },
    jorah = { npc = 6293, map = 1458, x = 0.759, y = 0.379, name = { enUS = "Jorah Annison" }, src = "ccwl", loc = "fcwl" },
    impsy = { npc = 14470, map = 1448, x = 0.415, y = 0.450, name = { enUS = "Impsy" }, src = "fcwl" },
    niby = { npc = 14469, map = 1448, x = 0.416, y = 0.451, name = { enUS = "Niby the Almighty" }, src = "fcwl" },
    daio = { npc = 14463, map = 1419, x = 0.341, y = 0.501, name = { enUS = "Daio the Decrepit" }, src = "fcwl" },
    morzul = { npc = 14436, map = 1428, x = 0.127, y = 0.316, name = { enUS = "Mor'zul Bloodbringer" }, src = "fcwl" },
    gorzeeki = { npc = 14437, map = 1428, x = 0.124, y = 0.316, name = { enUS = "Gorzeeki Wildeyes" }, src = "fcwl" },
    banehollow = { npc = 9516, map = 1448, x = 0.359, y = 0.444, name = { enUS = "Lord Banehollow" }, src = "fcwl" },
    -- Mage (1.8.0)
    -- Mage quest givers that are not mage trainers
    -- mcbride = { npc = 197, map = 1429, x = 0.489, y = 0.416, name = { enUS = "Marshal McBride" }, src = "fcmage" },
    -- sarvis = { npc = 1569, map = 1420, x = 0.308, y = 0.662, name = { enUS = "Shadow Priest Sarvis" }, src = "fcmage" },
    belann = { npc = 256507, map = 2521, x = 0.629, y = 0.774, name = { enUS = "Belann Windwood" }, src = "ccmage", loc = "fcmage" },
    wynne = { npc = 1309, map = 1453, x = 0.518, y = 0.835, name = { enUS = "Wynne Larson" }, src = "ccmage", loc = "fcmage" },
    josef = { npc = 4576, map = 1458, x = 0.708, y = 0.307, name = { enUS = "Josef Gregorian" }, src = "ccmage", loc = "fcmage" },
    garion = { npc = 211033, map = 1453, x = 0.378, y = 0.802, name = { enUS = "Garion Wendell" }, src = "ccmage", loc = "fcmage" },
    owen = { npc = 211022, map = 1458, name = { enUS = "Owen Thadd" }, src = "ccmage", check = true }, -- no position in the sources
    andromath = { npc = 5694, map = 1453, x = 0.487, y = 0.876, name = { enUS = "High Sorcerer Andromath" }, src = "ccmage", loc = "fcmage" },
    kilhala = { npc = 3484, map = 1413, x = 0.522, y = 0.317, name = { enUS = "Kil'hala" }, src = "ccmage", loc = "fcmage" },
    tabetha = { npc = 6546, name = { enUS = "Tabetha" }, src = "ccmage", check = true }, -- Dustwallow Marsh 46.1, 57.1 (fcmage); uiMapID to check
    tirth = { npc = 6548, name = { enUS = "Magus Tirth" }, src = "ccmage", check = true }, -- Thousand Needles 78.3, 75.7 (fcmage); uiMapID to check
    sanath = { npc = 8395, map = 1447, x = 0.281, y = 0.501, name = { enUS = "Sanath Lim-yo" }, src = "ccmage", loc = "fcmage" },
    xylem = { npc = 8379, map = 1447, x = 0.292, y = 0.402, name = { enUS = "Archmage Xylem" }, src = "ccmage", loc = "fcmage" },
    -- Druid (1.9.0)
    druidDendrite = { npc = 11802, map = 1450, x = 0.562, y = 0.305, name = { enUS = "Dendrite Starblaze" }, src = "ccdruid", loc = "fcdruid" },
    druidBearSpirit = { npc = 11956, map = 1450, name = { enUS = "Great Bear Spirit" }, src = "ccdruid", check = true }, -- "northwestern Moonglade" (fcdruid), no position
    druidLunaclaw = { npc = 12138, name = { enUS = "Lunaclaw" }, src = "ccdruid", check = true }, -- summoned at the Moonkin Stone (Darkshore 42, 45 or The Barrens 42, 60 per Icy Veins)
    druidLotheluum = { npc = 252359, map = 2521, x = 0.640, y = 0.751, name = { enUS = "Lotheluum Starbreeze" }, src = "ccdruid", loc = "wtdruid" }, -- trains druids since the hotfix of 2026-11-05
    druidUrsendris = { npc = 255853, map = 2521, x = 0.698, y = 0.617, name = { enUS = "Urs'endris" }, src = "ccdruid", loc = "wtdruid" },
    druidUrendra = { npc = 258443, map = 2521, x = 0.539, y = 0.654, name = { enUS = "Ur'endra" }, src = "ccdruid", loc = "wtdruid" },
    druidMuln = { map = 1412, x = 0.335, y = 0.225, name = { enUS = "Muln Earthfury" }, src = "fcdruid", check = true }, -- giver of Child of Nature (Horde); NPC ID in no source
    druidTajarri = { npc = 11799, map = 1450, x = 0.366, y = 0.402, name = { enUS = "Tajarri" }, src = "ccdruid", loc = "wtdruid" },
    druidAlanndarian = { map = 1439, x = 0.377, y = 0.407, name = { enUS = "Alanndarian Nightsong" }, src = "fcdruid", loc = "wtdruid", check = true }, -- NPC ID in no Forever source
    druidTonga = { map = 1413, x = 0.522, y = 0.319, name = { enUS = "Tonga Runetotem" }, src = "fcdruid", loc = "wtdruid", check = true }, -- NPC ID in no Forever source
    druidCatSpirit = { npc = 11957, map = 1450, name = { enUS = "Great Cat Spirit" }, src = "ccdruid", check = true }, -- "hill in southern Moonglade above the bridge" (ccdruid), Icy Veins 44, 73; no confirmed position
    druidAvatar = { npc = 272054, map = 1450, x = 0.440, y = 0.735, name = { enUS = "Avatar of Saeyleenan" }, src = "ccdruid", loc = "fcdruid" },
    druidTorwa = { map = 1449, x = 0.716, y = 0.760, name = { enUS = "Torwa Pathfinder" }, src = "fcdruid", check = true }, -- NPC ID in no Forever source
    -- Shaman (1.9.0)
    -- Classic manifestations have no NPC ID in the sources.
    shamCanaga = { npc = 5887, map = 1411, x = 0.424, y = 0.692, name = { enUS = "Canaga Earthcaller" }, src = "ccsham", loc = "fcsham" },
    shamEarthDurotar = { map = 1411, x = 0.440, y = 0.762, name = { enUS = "Minor Manifestation of Earth" }, src = "fcsham" },
    shamRavenfeather = { npc = 5888, map = 1412, x = 0.443, y = 0.768, name = { enUS = "Seer Ravenfeather" }, src = "ccsham", loc = "fcsham" },
    shamEarthMulgore = { map = 1412, x = 0.520, y = 0.804, name = { enUS = "Minor Manifestation of Earth" }, src = "fcsham", check = true }, -- 1520 ends here, 1521 starts at Durotar 44/76.2 (data error at fcsham)
    shamEarthDunMorogh = { map = 1426, x = 0.250, y = 0.619, name = { enUS = "Minor Manifestation of Earth" }, src = "fcsham" },
    shamEarthZephras = { npc = 251166, map = 2521, x = 0.497, y = 0.239, name = { enUS = "Minor Manifestation of Earth" }, src = "ccsham", loc = "fcsham" },
    shamIngrid = { npc = 258113, map = 1426, x = 0.476, y = 0.519, name = { enUS = "Ingrid Dunwald" }, src = "ccsham", loc = "fcsham" }, -- 47.4/52.0 for 96243
    shamBruegs = { npc = 257597, map = 1426, x = 0.876, y = 0.437, name = { enUS = "Bruegs Kindleborn" }, src = "ccsham", loc = "fcsham" },
    shamBraldir = { npc = 257808, map = 1432, x = 0.321, y = 0.661, name = { enUS = "Braldir Ashmantle" }, src = "ccsham", loc = "fcsham" },
    shamBrazierLoch = { map = 1432, x = 0.319, y = 0.645, name = { enUS = "Brazier of the Dormant Flame" }, src = "fcsham" },
    shamKranal = { npc = 5907, map = 1413, x = 0.560, y = 0.199, name = { enUS = "Kranal Fiss" }, src = "ccsham", loc = "fcsham" },
    shamTelf = { npc = 5900, map = 1411, x = 0.386, y = 0.590, name = { enUS = "Telf Joolam" }, src = "ccsham", loc = "fcsham" },
    shamBrazierDurotar = { map = 1411, x = 0.390, y = 0.582, name = { enUS = "Brazier of the Dormant Flame" }, src = "fcsham" },
    shamSessaria = { npc = 252382, map = 2521, x = 0.583, y = 0.785, name = { enUS = "Sessaria Skystride" }, src = "ccsham", loc = "fcsham" },
    shamOlariaan = { npc = 268592, map = 2521, x = 0.512, y = 0.862, name = { enUS = "Olariaan Swiftburn" }, src = "ccsham", loc = "fcsham" },
    shamEldrun = { npc = 258098, map = 1455, x = 0.476, y = 0.135, name = { enUS = "Eldrun Stormbreaker" }, src = "ccsham", loc = "fcsham" },
    shamNorric = { npc = 258043, map = 1432, x = 0.419, y = 0.190, name = { enUS = "Norric Lochthane" }, src = "ccsham", loc = "fcsham" },
    shamHervdana = { npc = 258203, map = 1437, x = 0.657, y = 0.764, name = { enUS = "Hervdana Saegrund" }, src = "ccsham", loc = "fcsham" },
    shamShrineWestfall = { map = 1436, x = 0.455, y = 0.597, name = { enUS = "Forgotten Shrine" }, src = "fcsham" },
    shamWaterWestfall = { map = 1436, x = 0.464, y = 0.593, name = { enUS = "Minor Manifestation of Water" }, src = "fcsham" },
    shamIslen = { npc = 5901, map = 1413, x = 0.658, y = 0.438, name = { enUS = "Islen Waterseer" }, src = "ccsham", loc = "fcsham" },
    shamBrine = { npc = 5899, map = 1413, x = 0.434, y = 0.774, name = { enUS = "Brine" }, src = "ccsham", loc = "fcsham" },
    shamBrazierSilverpine = { map = 1421, x = 0.383, y = 0.446, name = { enUS = "Brazier of Everfount" }, src = "fcsham" },
    shamWaterSilverpine = { map = 1421, name = { enUS = "Minor Manifestation of Water" }, src = "fcsham", check = true }, -- no position in the source
    shamPrate = { npc = 5905, map = 1441, x = 0.535, y = 0.426, name = { enUS = "Prate Cloudseer" }, src = "ccsham", loc = "fcsham" },
    shamVeyric = { npc = 259023, map = 1417, x = 0.598, y = 0.276, name = { enUS = "Veyric Thunderhame" }, src = "ccsham", loc = "fcsham" },
    shamBathrah = { npc = 6176, map = 1416, x = 0.804, y = 0.669, name = { enUS = "Bath'rah the Windwatcher" }, src = "ccsham", loc = "fcsham" },
    shamOddTotemStart = { map = 1446, x = 0.430, y = 0.413, name = { enUS = "Odd Totem" }, src = "fcsham" },
    shamOddTotemEnd = { map = 1446, x = 0.457, y = 0.378, name = { enUS = "Odd Totem" }, src = "fcsham" },
  },

  -- One chain per quest line. races: only these races (nil = all). title: quest whose name heads the chain.
  -- Step fields: quest (ID) or quests (alternatives, e.g. one breadcrumb per trainer), giver and turnin (NPC ID
  -- from Trainers.lua or key in Npcs), tame (key in Npcs), items ({ id, count }), startItem (the quest starts with
  -- this item), fromTrainer (the class trainers give the quest), kill (number of targets; the objectives come from
  -- the game), dungeon = true, rewards (item IDs to choose from), name (enUS fallback for the quest name).
  -- closed: the chain cannot be done in Forever yet, with the date of that statement and its source.
  Chains = {
    -- Level 1: first class quest after the first quests of the starting area
    { key = "hunter-intro-orc", class = "HUNTER", races = { "ORC" }, level = 1, title = 3087, src = "fc", steps = {
      { quest = 3087, giver = "gornek", turnin = 3154, name = { enUS = "Etched Parchment" } },
    } },
    { key = "hunter-intro-troll", class = "HUNTER", races = { "TROLL" }, level = 1, title = 3082, src = "fc", steps = {
      { quest = 3082, giver = "gornek", turnin = 3154, name = { enUS = "Etched Tablet" } },
    } },
    { key = "hunter-intro-tauren", class = "HUNTER", races = { "TAUREN" }, level = 1, title = 3092, src = "fc", steps = {
      { quest = 3092, giver = "grull", turnin = 3061, name = { enUS = "Etched Note" } },
    } },
    { key = "hunter-intro-dwarf", class = "HUNTER", races = { "DWARF" }, level = 1, title = 3108, src = "fc", steps = {
      { quest = 3108, giver = "sten", turnin = 895, name = { enUS = "Etched Rune" } },
    } },
    { key = "hunter-intro-nightelf", class = "HUNTER", races = { "NIGHTELF" }, level = 1, title = 3117, src = "fc", steps = {
      { quest = 3117, giver = "ilthalaine", turnin = 3596, name = { enUS = "Etched Sigil" } },
    } },
    { key = "hunter-intro-skyborne", class = "HUNTER", races = { "SKYBORNE" }, level = 2, title = 92482, src = "fc", steps = {
      { quest = 92482, giver = "rorian", turnin = 251376, name = { enUS = "The Way of the Hunter" } },
    } },

    -- Level 10: taming quests. Three beasts with the Taming Rod, then to the trainer who teaches the pet skills.
    { key = "hunter-taming-human", class = "HUNTER", races = { "HUMAN" }, level = 10, title = 94792, src = "fc", steps = {
      { quest = 94792, giver = 251507, tame = "rockhideBoar", name = { enUS = "Taming the Beast" } },
      { quest = 94863, giver = 251507, tame = "grayForestWolf", name = { enUS = "Taming the Beast" } },
      { quest = 94864, giver = 251507, tame = "youngForestBear", name = { enUS = "Taming the Beast" } },
      { quest = 94793, giver = 251507, turnin = "isaac", name = { enUS = "Training the Beast" } },
    } },
    { key = "hunter-taming-dwarf", class = "HUNTER", races = { "DWARF" }, level = 10, title = 6064, src = "fc", steps = {
      { quests = { 6074, 6075, 6076 }, turnin = 1231, fromTrainer = true, name = { enUS = "The Hunter's Path" } },
      { quest = 6064, giver = 1231, tame = "largeCragBoar", name = { enUS = "Taming the Beast" } },
      { quest = 6084, giver = 1231, tame = "snowLeopard", name = { enUS = "Taming the Beast" } },
      { quest = 6085, giver = 1231, tame = "iceClawBear", name = { enUS = "Taming the Beast" } },
      { quest = 6086, giver = 1231, turnin = 10090, name = { enUS = "Training the Beast" } },
    } },
    { key = "hunter-taming-nightelf", class = "HUNTER", races = { "NIGHTELF" }, level = 10, title = 6063, src = "fc", steps = {
      { quests = { 6071, 6072, 6073, 6721, 6722 }, turnin = 3601, fromTrainer = true, name = { enUS = "The Hunter's Path" } },
      { quest = 6063, giver = 3601, tame = "webwoodLurker", name = { enUS = "Taming the Beast" } },
      { quest = 6101, giver = 3601, tame = "nightsaberStalker", name = { enUS = "Taming the Beast" } },
      { quest = 6102, giver = 3601, tame = "strigidScreecher", name = { enUS = "Taming the Beast" } },
      { quest = 6103, giver = 3601, turnin = 4146, name = { enUS = "Training the Beast" } },
    } },
    { key = "hunter-taming-orc-troll", class = "HUNTER", races = { "ORC", "TROLL" }, level = 10, title = 6062, src = "fc", steps = {
      { quests = { 6068, 6069, 6070 }, turnin = 3171, fromTrainer = true, name = { enUS = "The Hunter's Path" } },
      { quest = 6062, giver = 3171, tame = "direMottledBoar", name = { enUS = "Taming the Beast" } },
      { quest = 6083, giver = 3171, tame = "surfCrawler", name = { enUS = "Taming the Beast" } },
      { quest = 6082, giver = 3171, tame = "armoredScorpid", name = { enUS = "Taming the Beast" } },
      { quest = 6081, giver = 3171, turnin = 3352, name = { enUS = "Training the Beast" } },
    } },
    { key = "hunter-taming-tauren", class = "HUNTER", races = { "TAUREN" }, level = 10, title = 6061, src = "fc", steps = {
      { quests = { 6065, 6066, 6067 }, turnin = 3065, fromTrainer = true, name = { enUS = "The Hunter's Path" } },
      { quest = 6061, giver = 3065, tame = "adultPlainstrider", name = { enUS = "Taming the Beast" } },
      { quest = 6087, giver = 3065, tame = "prairieStalker", name = { enUS = "Taming the Beast" } },
      { quest = 6088, giver = 3065, tame = "swoop", name = { enUS = "Taming the Beast" } },
      { quest = 6089, giver = 3065, turnin = 3039, name = { enUS = "Training the Beast" } },
    } },
    { key = "hunter-taming-skyborne", class = "HUNTER", races = { "SKYBORNE" }, level = 10, title = 94013, src = "fc", steps = {
      { quest = 94007, giver = "elayaa", turnin = 252389, name = { enUS = "Taming the Beast" } },
      { quest = 94978, giver = 252389, tame = "windsongCrawler", name = { enUS = "Taming the Beast" } },
      { quest = 94979, giver = 252389, tame = "orneryGalestrider", name = { enUS = "Taming the Beast" } },
      { quest = 94013, giver = 252389, tame = "vuldrenAlpha", name = { enUS = "Taming the Beast" } },
      { quest = 94050, giver = 252389, turnin = "queldora", name = { enUS = "Training the Beast" } },
    } },

    -- Level 50 (quest level 52): Ogtinc's tasks; the breadcrumb comes from several hunter trainers.
    { key = "hunter-charm", class = "HUNTER", level = 50, title = 8151, src = "fc", steps = {
      { quest = 8151, turnin = "ogtinc", fromTrainer = true, name = { enUS = "The Hunter's Charm" } },
      { quest = 8153, giver = "ogtinc", items = { { id = 20017, count = 2 } }, name = { enUS = "Courser Antlers" } },
      { quest = 8231, giver = "ogtinc", items = { { id = 20087, count = 6 } }, name = { enUS = "Wavethrashing" } },
      { quest = 8232, giver = "ogtinc", items = { { id = 20019, count = 1 } }, dungeon = true,
        rewards = { 20083, 19991, 19992 }, name = { enUS = "The Green Drake" } },
    } },

    -- Level 60: the epic bow. Starts with an item from a raid that Forever does not have yet.
    { key = "hunter-epic-bow", class = "HUNTER", level = 60, title = 7632, src = "fc", check = true,
      closed = { date = "2026-12-02", src = "roadmap" }, steps = {
      { quest = 7632, startItem = 18703, turnin = "vartrus", name = { enUS = "The Ancient Leaf" } },
      { quest = 7633, giver = "vartrus", name = { enUS = "An Introduction" } },
      { quest = 7634, giver = "hastat", items = { { id = 18704, count = 1 } }, name = { enUS = "Ancient Sinew Wrapped Lamina" } },
      { quest = 7635, giver = "stoma", items = { { id = 18705, count = 1 } }, name = { enUS = "A Proper String" } },
      { quest = 7636, giver = "vartrus", kill = 4, name = { enUS = "Stave of the Ancients" } },
    } },
    -- Warlock (sources: ForeverChanges client data, Conquest Capped IDs). Demons from quests at 1, 10, 20 and 30.
    -- A quest ID may appear only once: shared steps of two races are one chain with alternatives in "quests".
    { key = "warlock-imp-human", class = "WARLOCK", races = { "HUMAN" }, level = 1, title = 1598, src = "fcwl", steps = {
      { quest = 3105, giver = "mcbride", turnin = 459, name = { enUS = "Tainted Letter" } },
      { quest = 1598, giver = 459, items = { { id = 6785, count = 1 } }, name = { enUS = "The Stolen Tome" } },
    } },
    { key = "warlock-imp-gnome", class = "WARLOCK", races = { "GNOME" }, level = 1, title = 1599, src = "fcwl", steps = {
      { quest = 3115, giver = "sten", turnin = 460, name = { enUS = "Tainted Memorandum" } },
      { quest = 1599, giver = 460, items = { { id = 6753, count = 3 } }, name = { enUS = "Beginnings" } },
    } },
    -- Trolls start with the new Tainted Tablet (98575), orcs with Tainted Parchment; the rest is shared.
    { key = "warlock-imp-orc-troll", class = "WARLOCK", races = { "ORC", "TROLL" }, level = 1, title = 1485, src = "fcwl", steps = {
      { quests = { 3090, 98575 }, giver = "gornek", turnin = 3156, name = { enUS = "Tainted Parchment" } },
      { quest = 1485, giver = "ruzan", items = { { id = 6487, count = 6 } }, name = { enUS = "Vile Familiars" } },
      { quest = 1499, giver = "zureetha", rewards = { 4925, 5778 }, name = { enUS = "Vile Familiars" } },
    } },
    { key = "warlock-imp-undead", class = "WARLOCK", races = { "UNDEAD" }, level = 1, title = 1470, src = "fcwl", steps = {
      { quest = 3099, giver = "sarvis", turnin = 2126, name = { enUS = "Tainted Scroll" } },
      { quest = 1470, giver = "venya", items = { { id = 6281, count = 3 } }, name = { enUS = "Piercing the Veil" } },
    } },

    -- Level 10: Voidwalker. Humans get the summons from Remen Marcot, gnomes from Lago Blackwrench.
    { key = "warlock-voidwalker-human-gnome", class = "WARLOCK", races = { "HUMAN", "GNOME" }, level = 10, title = 1689, src = "fcwl", steps = {
      { quests = { 1685, 1715 }, turnin = "gakin", name = { enUS = "Gakin's Summons" } },
      { quest = 1688, giver = "gakin", items = { { id = 6810, count = 1 } }, name = { enUS = "Surena Caledon" } },
      { quest = 1689, giver = "gakin", kill = 1, name = { enUS = "The Binding" } },
    } },
    { key = "warlock-voidwalker-orc-troll", class = "WARLOCK", races = { "ORC", "TROLL" }, level = 10, title = 1504, src = "fcwl", steps = {
      { quest = 1506, giver = "ophek", turnin = "ganrul", name = { enUS = "Gan'rul's Summons" } },
      { quest = 1501, giver = "ganrul", items = { { id = 6535, count = 1 } }, name = { enUS = "Creature of the Void" } },
      { quest = 1504, giver = "ganrul", kill = 1, name = { enUS = "The Binding" } },
    } },
    -- The guides send all Horde warlocks here; the quest data lists only undead (to check for orcs and trolls).
    { key = "warlock-voidwalker-undead", class = "WARLOCK", races = { "UNDEAD" }, level = 10, title = 1471, src = "fcwl", steps = {
      { quest = 1478, giver = "ageron", turnin = "carendin", name = { enUS = "Halgar's Summons" } },
      { quest = 1473, giver = "carendin", items = { { id = 6285, count = 1 } }, name = { enUS = "Creature of the Void" } },
      { quest = 1471, giver = "carendin", kill = 1, name = { enUS = "The Binding" } },
    } },

    -- Level 20: Succubus. Gnomes first get a breadcrumb from Lago Blackwrench (own chain, quest IDs are unique).
    { key = "warlock-succubus-gnome-summons", class = "WARLOCK", races = { "GNOME" }, level = 20, title = 1717, src = "fcwl", steps = {
      { quest = 1717, giver = "lago", turnin = "gakin", name = { enUS = "Gakin's Summons" } },
    } },
    { key = "warlock-succubus-human-gnome", class = "WARLOCK", races = { "HUMAN", "GNOME" }, level = 20, title = 1739, src = "fcwl", steps = {
      { quest = 1716, giver = "gakin", turnin = "takar", name = { enUS = "Devourer of Souls" } },
      { quest = 1738, giver = "takar", items = { { id = 6912, count = 1 } }, name = { enUS = "Heartswood" } },
      { quest = 1739, giver = "gakin", kill = 1, name = { enUS = "The Binding" } },
    } },
    -- Eight quests; the source lists the stations in order, which NPC gives and which takes each quest is checked.
    { key = "warlock-succubus-orc-troll", class = "WARLOCK", races = { "ORC", "TROLL" }, level = 20, title = 1513, src = "fcwl", steps = {
      { quest = 1507, giver = "ganrul", name = { enUS = "Devourer of Souls" } },
      { quest = 1508, giver = "cazul", check = true, name = { enUS = "Blind Cazul" } },
      { quest = 1509, giver = "zankaja", check = true, name = { enUS = "News of Dogran" } },
      { quest = 1510, giver = "gazrog", check = true, name = { enUS = "News of Dogran" } },
      { quest = 1511, giver = "kenzigla", check = true, name = { enUS = "Ken'zigla's Draught" } },
      { quest = 1515, giver = "logmar", check = true, name = { enUS = "Dogran's Captivity" } },
      { quest = 1512, giver = "dogran", check = true, name = { enUS = "Love's Gift" } },
      { quest = 1513, giver = "ganrul", kill = 1, name = { enUS = "The Binding" } },
    } },
    { key = "warlock-succubus-undead", class = "WARLOCK", races = { "UNDEAD" }, level = 20, title = 1474, src = "fcwl", steps = {
      { quest = 1472, giver = "carendin", turnin = "godrick", name = { enUS = "Devourer of Souls" } },
      { quest = 1476, giver = "godrick", items = { { id = 6312, count = 1 }, { id = 6313, count = 1 } }, name = { enUS = "Hearts of the Pure" } },
      { quest = 1474, giver = "carendin", kill = 1, name = { enUS = "The Binding" } },
    } },

    -- Level 20: Incubus, new against 1.12. Humans, gnomes and undead first take Devourer of Souls from the Succubus
    -- chain. Whether both Sayaad can be learned or only one is still to check.
    { key = "warlock-incubus-human-gnome", class = "WARLOCK", races = { "HUMAN", "GNOME" }, level = 20, title = 65603, src = "fcwl", check = true, steps = {
      { quest = 65602, giver = "takar", items = { { id = 190309, count = 1 } }, name = { enUS = "What Is Love?" } },
      { quest = 65603, giver = "gakin", kill = 1, name = { enUS = "The Binding" } },
    } },
    { key = "warlock-incubus-orc-troll", class = "WARLOCK", races = { "ORC", "TROLL" }, level = 20, title = 65604, src = "fcwl", check = true, steps = {
      { quest = 65601, giver = "cazul", turnin = "magar", name = { enUS = "Love Hurts" } },
      { quest = 65610, giver = "magar", items = { { id = 190232, count = 1 } }, name = { enUS = "Wish You Were Here" } },
      { quest = 65604, giver = "ganrul", kill = 1, name = { enUS = "The Binding" } },
    } },
    { key = "warlock-incubus-undead", class = "WARLOCK", races = { "UNDEAD" }, level = 20, title = 65597, src = "fcwl", check = true, steps = {
      { quest = 65593, giver = "godrick", items = { { id = 190179, count = 1 }, { id = 190180, count = 1 } }, name = { enUS = "Hearts of the Lovers" } },
      { quest = 65597, giver = "carendin", kill = 1, name = { enUS = "The Binding" } },
    } },

    -- Level 20 (quest level 25), both factions: fragments from Blackfathom Deeps and Shadowfang Keep.
    { key = "warlock-soranruk", class = "WARLOCK", level = 20, title = 1740, src = "fcwl", steps = {
      { quest = 1740, giver = "doan", items = { { id = 6914, count = 3 }, { id = 6915, count = 1 } }, dungeon = true,
        rewards = { 6898, 15109 }, name = { enUS = "The Orb of Soran'ruk" } },
    } },

    -- Level 30: Felhunter. The middle steps differ by faction (Krom Stoutarm / Jorah Annison), so the chain is split;
    -- the shared last quest is a chain of its own. Playable in Forever and open to trolls: still to check.
    { key = "warlock-felhunter-alliance", class = "WARLOCK", races = { "HUMAN", "GNOME" }, level = 30, title = 1802, src = "fcwl", check = true, steps = {
      { quest = 1798, giver = "gakin", turnin = "strahad", name = { enUS = "Seeking Strahad" } },
      { quest = 1758, giver = "strahad", turnin = "krom", name = { enUS = "Tome of the Cabal" } },
      { quest = 1802, giver = "krom", items = { { id = 6931, count = 1 }, { id = 6997, count = 1 } }, name = { enUS = "Tome of the Cabal" } },
      { quest = 1804, giver = "krom", turnin = "strahad", items = { { id = 6930, count = 3 } }, name = { enUS = "Tome of the Cabal" } },
    } },
    { key = "warlock-felhunter-horde", class = "WARLOCK", races = { "ORC", "TROLL", "UNDEAD" }, level = 30, title = 1803, src = "fcwl", check = true, steps = {
      { quests = { 2996, 3001 }, turnin = "strahad", name = { enUS = "Seeking Strahad" } },
      { quest = 1801, giver = "strahad", turnin = "jorah", name = { enUS = "Tome of the Cabal" } },
      { quest = 1803, giver = "jorah", items = { { id = 6931, count = 1 }, { id = 6997, count = 1 } }, name = { enUS = "Tome of the Cabal" } },
      { quest = 1805, giver = "jorah", turnin = "strahad", items = { { id = 6930, count = 3 } }, name = { enUS = "Tome of the Cabal" } },
    } },
    { key = "warlock-felhunter-the-binding", class = "WARLOCK", level = 30, title = 1795, src = "fcwl", check = true, steps = {
      { quest = 1795, giver = "strahad", items = { { id = 6999, count = 1 } }, kill = 1, name = { enUS = "The Binding" } },
    } },

    -- Level 40: Felsteed, playable since the hotfix of 2026-11-09 (also grants the riding skill).
    { key = "warlock-felsteed", class = "WARLOCK", level = 40, title = 4490, src = "fcwl", steps = {
      { quests = { 3631, 4487, 4488, 4489 }, turnin = "strahad", fromTrainer = true, name = { enUS = "Summon Felsteed" } },
      { quest = 4490, giver = "strahad", name = { enUS = "Summon Felsteed" } },
    } },

    -- Level 50 (quest level 52): Impsy, the last step in the Sunken Temple.
    { key = "warlock-impsy", class = "WARLOCK", level = 50, title = 8422, src = "fcwl", steps = {
      -- Two ways in: An Imp's Request from the warlock trainers or Hot and Itchy from Impsy (Felcloth to Impsy).
      { quests = { 8419, 8420 }, turnin = "impsy", check = true, name = { enUS = "An Imp's Request" } },
      { quest = 8421, giver = "impsy", items = { { id = 20613, count = 10 }, { id = 20614, count = 4 } }, name = { enUS = "The Wrong Stuff" } },
      { quest = 8422, giver = "impsy", items = { { id = 20606, count = 2 }, { id = 20607, count = 2 }, { id = 20608, count = 2 } },
        dungeon = true, rewards = { 20536, 20534, 20530 }, name = { enUS = "Trolls of a Feather" } },
    } },
    -- Level 50: Inferno. The game data lists Inferno as a trainer spell; quest data names this chain (to check).
    { key = "warlock-inferno", class = "WARLOCK", level = 50, title = 7603, src = "fcwl", check = true, steps = {
      { quest = 7601, giver = "niby", turnin = "impsy", name = { enUS = "What Niby Commands" } },
      { quest = 7602, giver = "impsy", name = { enUS = "Flawless Fel Essence" } },
      { quest = 7603, turnin = "niby", items = { { id = 18625, count = 1 } }, name = { enUS = "Kroshius' Infernal Core" } },
    } },

    -- Level 60: Ritual of Doom. Trainer spell in the game data, this chain in the quest data (to check).
    { key = "warlock-ritual-of-doom", class = "WARLOCK", level = 60, title = 7583, src = "fcwl", check = true, steps = {
      { quest = 7581, giver = "daio", items = { { id = 18603, count = 15 } }, dungeon = true, name = { enUS = "The Prison's Bindings" } },
      { quest = 7582, giver = "daio", items = { { id = 18604, count = 5 } }, name = { enUS = "The Prison's Casing" } },
      { quest = 7583, giver = "daio", name = { enUS = "Suppression" } },
    } },
    -- Level 60 (quest level 58): Dreadsteed, playable since the hotfix of 2026-11-25. The first quest comes from
    -- demon trainers; steps without a named NPC in the source carry check.
    { key = "warlock-dreadsteed", class = "WARLOCK", level = 60, title = 7631, src = "fcwl", steps = {
      { quest = 7562, turnin = "morzul", name = { enUS = "Mor'zul Bloodbringer" } },
      { quest = 7563, giver = "morzul", items = { { id = 18590, count = 30 } }, name = { enUS = "Rage of Blood" } },
      { quest = 7564, giver = "morzul", turnin = "gorzeeki", items = { { id = 18591, count = 1 } }, name = { enUS = "Wildeyes" } },
      { quest = 7623, giver = "gorzeeki", turnin = "banehollow", name = { enUS = "Lord Banehollow" } },
      { quest = 7624, giver = "banehollow", items = { { id = 18719, count = 1 } }, check = true, name = { enUS = "Ulathek the Traitor" } },
      { quest = 7625, giver = "banehollow", items = { { id = 18687, count = 1 } }, check = true, name = { enUS = "Xorothian Stardust" } },
      { quest = 7629, turnin = "gorzeeki", items = { { id = 18688, count = 1 } }, dungeon = true, check = true, name = { enUS = "Imp Delivery" } },
      { quest = 7626, giver = "gorzeeki", items = { { id = 9264, count = 10 } }, name = { enUS = "Bell of Dethmoora" } },
      { quest = 7627, giver = "gorzeeki", items = { { id = 14344, count = 6 }, { id = 11370, count = 25 } }, name = { enUS = "Wheel of the Black March" } },
      { quest = 7628, giver = "gorzeeki", items = { { id = 15416, count = 35 } }, name = { enUS = "Doomsday Candle" } },
      { quest = 7630, giver = "gorzeeki", items = { { id = 12360, count = 3 } }, name = { enUS = "Arcanite" } },
      { quest = 7631, giver = "morzul", dungeon = true, check = true, name = { enUS = "Dreadsteed of Xoroth" } },
    } },
    -- Mage (1.8.0)
    -- Mage, level 1: class letter in the starting area (no dungeon)
    { key = "mage-intro-human", class = "MAGE", races = { "HUMAN" }, level = 1, title = 3104, src = "fcmage", steps = {
      { quest = 3104, giver = "mcbride", turnin = 198, name = { enUS = "Glyphic Letter" } },
    } },
    { key = "mage-intro-gnome", class = "MAGE", races = { "GNOME" }, level = 1, title = 3114, src = "fcmage", steps = {
      { quest = 3114, giver = "sten", turnin = 944, name = { enUS = "Glyphic Memorandum" } },
    } },
    { key = "mage-intro-undead", class = "MAGE", races = { "UNDEAD" }, level = 1, title = 3098, src = "fcmage", steps = {
      { quest = 3098, giver = "sarvis", turnin = 2124, name = { enUS = "Glyphic Scroll" } },
    } },
    { key = "mage-intro-troll", class = "MAGE", races = { "TROLL" }, level = 1, title = 3086, src = "fcmage", steps = {
      { quest = 3086, giver = "gornek", turnin = 5884, name = { enUS = "Glyphic Tablet" } },
    } },
    -- new in Forever; the source only says "Horde", the race is probably Orc (dossier 14.4)
    { key = "mage-intro-orc", class = "MAGE", races = { "ORC" }, level = 1, title = 98576, src = "fcmage", check = true, steps = {
      { quest = 98576, giver = "gornek", turnin = 5884, name = { enUS = "Glyphic Parchment" } },
    } },
    -- new in Forever, level 2; the Glowing Recall Crystal (282416) is handed to you
    { key = "mage-intro-skyborne", class = "MAGE", races = { "SKYBORNE" }, level = 2, title = 92481, src = "fcmage", steps = {
      { quest = 92481, giver = "rorian", turnin = 251379, name = { enUS = "A Student of the Arcane" } },
    } },

    -- Mage, level 10: staff or orb (Skyborne: wand); no dungeon
    { key = "mage-10-human", class = "MAGE", races = { "HUMAN" }, level = 10, title = 1861, src = "fcmage", steps = {
      { quest = 1860, giver = 328, turnin = 5497, name = { enUS = "Speak with Jennea" } },
      { quest = 1861, giver = 5497, items = { { id = 7206, count = 1 } }, rewards = { 7508, 9513 }, name = { enUS = "Mirror Lake" } },
    } },
    { key = "mage-10-gnome", class = "MAGE", races = { "GNOME" }, level = 10, title = 1880, src = "fcmage", steps = {
      { quest = 1879, giver = 1228, turnin = 5144, name = { enUS = "Speak with Bink" } },
      { quest = 1880, giver = 5144, items = { { id = 7226, count = 1 } }, rewards = { 7507, 9514 }, name = { enUS = "Mage-tastic Gizmonitor" } },
    } },
    { key = "mage-10-undead", class = "MAGE", races = { "UNDEAD" }, level = 10, title = 1882, src = "fcmage", steps = {
      { quest = 1881, giver = 2128, turnin = 4568, name = { enUS = "Speak with Anastasia" } },
      { quest = 1882, giver = 4568, items = { { id = 7227, count = 1 } }, rewards = { 7507, 9514 }, name = { enUS = "The Balnir Farmstead" } },
    } },
    { key = "mage-10-orc-troll", class = "MAGE", races = { "ORC", "TROLL" }, level = 10, title = 1884, src = "fcmage", steps = {
      { quest = 1883, giver = 7311, turnin = 5880, name = { enUS = "Speak with Un'thuwa" } },
      { quest = 1884, giver = 5880, kill = 4, rewards = { 7508, 9513 }, name = { enUS = "Ju-Ju Heaps" } },
    } },
    { key = "mage-10-skyborne", class = "MAGE", races = { "SKYBORNE" }, level = 10, title = 93797, src = "fcmage", steps = {
      { quest = 93791, giver = 252373, turnin = "belann", name = { enUS = "Speak with Belann" } },
      { quest = 93797, giver = "belann", items = { { id = 262668, count = 1 } }, rewards = { 263430 }, name = { enUS = "Boughs in the Wind" } },
    } },

    -- Mage, level 15: robe (Skyborne take the Alliance chain, Orcs the Horde chain); no dungeon
    { key = "mage-15-alliance", class = "MAGE", races = { "HUMAN", "GNOME", "SKYBORNE" }, faction = "Alliance", level = 15, title = 1941, src = "fcmage", steps = {
      { quest = 1919, turnin = 5497, fromTrainer = true, name = { enUS = "Report to Jennea" } }, -- optional breadcrumb
      { quest = 1920, giver = 5497, items = { { id = 7292, count = 3 } }, name = { enUS = "Investigate the Blue Recluse" } },
      { quest = 1921, giver = 5497, items = { { id = 2589, count = 10 }, { id = 7249, count = 6 } }, name = { enUS = "Gathering Materials" } },
      { quest = 1941, turnin = "wynne", rewards = { 7509 }, name = { enUS = "Manaweave Robe" } },
    } },
    { key = "mage-15-horde", class = "MAGE", races = { "ORC", "TROLL", "UNDEAD" }, level = 15, title = 1962, src = "fcmage", steps = {
      { quest = 1959, giver = 7311, turnin = 4568, name = { enUS = "Report to Anastasia" } },
      { quest = 1960, giver = 4568, items = { { id = 7292, count = 3 } }, name = { enUS = "Investigate the Alchemist Shop" } },
      { quest = 1961, giver = 4568, items = { { id = 2589, count = 10 }, { id = 7293, count = 6 } }, name = { enUS = "Gathering Materials" } },
      { quest = 1962, turnin = "josef", rewards = { 7510 }, name = { enUS = "Spellfire Robes" } },
    } },

    -- Mage, level 20 (available from 1): Research Access, new in Forever; reward is the ability Study (1302508).
    -- A quest ID may appear in one chain only, so only the Alliance giver is listed; the Horde giver is Owen Thadd
    -- (211022, Undercity, no position in the sources, NPC entry "owen" above).
    { key = "mage-research", class = "MAGE", races = { "HUMAN", "GNOME", "SKYBORNE" }, faction = "Alliance", level = 20, title = 97286, src = "ccmage", steps = {
      { quest = 97286, giver = "garion", name = { enUS = "Research Access" } }, -- hand-in at Stormwind 49.0, 86.5 (fcmage), NPC not named
    } },

    -- Mage, level 26: second robe; no dungeon
    { key = "mage-26-alliance", class = "MAGE", races = { "HUMAN", "GNOME", "SKYBORNE" }, faction = "Alliance", level = 26, title = 1942, src = "fcmage", steps = {
      { quest = 1939, giver = 5497, turnin = "andromath", name = { enUS = "High Sorcerer Andromath" } },
      { quest = 1938, giver = "andromath", items = { { id = 7266, count = 1 } }, name = { enUS = "Ur's Treatise on Shadow Magic" } },
      { quest = 1940, giver = "andromath", items = { { id = 7267, count = 8 } }, name = { enUS = "Pristine Spider Silk" } },
      { quest = 1942, turnin = "wynne", rewards = { 7511, 9516 }, name = { enUS = "Astral Knot Garment" } },
    } },
    { key = "mage-26-horde", class = "MAGE", races = { "ORC", "TROLL", "UNDEAD" }, level = 26, title = 1946, src = "fcmage", steps = {
      { quest = 1943, giver = 4568, turnin = 5885, name = { enUS = "Speak with Deino" } },
      { quest = 1944, giver = 5885, items = { { id = 7268, count = 1 } }, name = { enUS = "Waters of Xavian" } }, -- Deino's Flask 7269 is handed to you
      { quest = 1945, giver = 5885, items = { { id = 7270, count = 12 } }, name = { enUS = "Laughing Sisters" } },
      { quest = 1946, turnin = "kilhala", rewards = { 7512, 9515 }, name = { enUS = "Nether-lace Garment" } },
    } },

    -- Mage, level 30 (quest level 38-40): Mage's Wand; with the dungeon Scarlet Monastery
    -- Givers from step 3 on are not named by the sources; they follow from the chain order (the previous hand-in,
    -- and Tabetha hands out her instructions in 1948), hence check = true.
    { key = "mage-wand", class = "MAGE", level = 30, title = 1952, src = "fcmage", check = true, steps = {
      { quest = 1947, turnin = "tabetha", fromTrainer = true, name = { enUS = "Journey to the Marsh" } }, -- from Jennea Cannon or Deino
      { quest = 1949, giver = "tabetha", turnin = "tirth", name = { enUS = "Hidden Secrets" } },
      { quest = 1950, giver = "tirth", name = { enUS = "Get the Scoop" } },
      { quest = 1951, giver = "tirth", turnin = "tabetha", items = { { id = 7274, count = 1 } }, dungeon = true, name = { enUS = "Rituals of Power" } },
      { quest = 1948, giver = "tabetha", items = { { id = 1529, count = 1 }, { id = 7272, count = 1 } }, name = { enUS = "Items of Power" } }, -- 7272 from 10x 7273
      { quest = 1952, giver = "tabetha", rewards = { 7514, 11263, 7513 }, name = { enUS = "Mage's Wand" } },
    } },

    -- Mage, level 35 (quest level 40): Celestial; elite demon and the dungeon Uldaman
    -- Givers from step 2 on are not named by the sources; the chain continues at Tabetha, hence check = true.
    { key = "mage-celestial", class = "MAGE", level = 35, title = 1958, src = "fcmage", check = true, steps = {
      { quest = 1953, turnin = "tabetha", fromTrainer = true, name = { enUS = "Return to the Marsh" } }, -- from Anastasia, Bink, Jennea or Uthel'nay
      { quest = 1954, giver = "tabetha", items = { { id = 7291, count = 1 } }, name = { enUS = "The Infernal Orb" } },
      { quest = 1955, giver = "tabetha", kill = 1, name = { enUS = "The Exorcism" } }, -- elite Demon of the Orb, 3 min
      { quest = 1956, giver = "tabetha", items = { { id = 8053, count = 1 } }, dungeon = true, name = { enUS = "Power in Uldaman" } },
      { quest = 1957, giver = "tabetha", kill = 12, name = { enUS = "Mana Surges" } }, -- 12 mana surges within 10 min
      { quest = 1958, giver = "tabetha", rewards = { 7515, 9517 }, name = { enUS = "Celestial Power" } },
    } },

    -- NOT ACTIVE: no source names a giver or a hand-in NPC, and every step needs one (tests/test_data.py).
    -- Insert once giver/turnin are confirmed.
    -- Mage, level 42: reworked in Forever according to Conquest Capped only; not listed at ForeverChanges
    -- { key = "mage-literacy", class = "MAGE", level = 42, title = 82084, src = "ccmage", check = true, steps = {
    --   { quest = 82084, items = { { id = 221359, count = 1 }, { id = 221361, count = 5 }, { id = 221360, count = 8 } },
    --     rewards = { 221344 }, name = { enUS = "A Lesson in Literacy" } },
    -- } },

    -- Mage, level 50 (quest level 52): Destroy Morphaz; Magecraft teaches the teleport to the Azshara tower;
    -- the breadcrumb comes from Thurston Xane, Pierce Shackleton, Juli Stormkettle, Elsharin or Enyo
    -- givers of steps 3 and 4 follow from step 2 (Archmage Xylem), not named by the sources, hence check = true
    { key = "mage-morphaz", class = "MAGE", level = 50, title = 8253, src = "fcmage", check = true, steps = {
      { quest = 8250, turnin = "sanath", fromTrainer = true, name = { enUS = "Magecraft" } },
      { quest = 8251, giver = "xylem", items = { { id = 20028, count = 10 } }, name = { enUS = "Magic Dust" } },
      { quest = 8252, giver = "xylem", items = { { id = 20029, count = 6 } }, name = { enUS = "The Siren's Coral" } },
      { quest = 8253, giver = "xylem", items = { { id = 20085, count = 1 } }, dungeon = true, rewards = { 20035, 20037, 20036 }, name = { enUS = "Destroy Morphaz" } },
    } },

    -- NOT ACTIVE: no source names a giver or a hand-in NPC, and every step needs one (tests/test_data.py).
    -- Insert once giver/turnin are confirmed.
    -- Mage, level 60: cosmetic Polymorph variant (which animal is to check, dossier 14.3); start either with
    -- Warlord Krellian (9362, ForeverChanges) or with Scalebeard (90789, only Conquest Capped); no dungeon
    -- { key = "mage-polymorph", class = "MAGE", level = 60, title = 9364, src = "fcmage", check = true, steps = {
      -- 9362 needs the Prismatic Shell (23250) from Warlord Krellian; the objective of 90789 is to check
    --   { quests = { 9362, 90789 }, name = { enUS = "Warlord Krellian" } },
    --   { quest = 9364, kill = 50, name = { enUS = "Fragmented Magic" } },
    -- } },
    -- Druid (1.9.0)
    -- Druid (1.9.0)
    -- Druid, level 1: class letter in the starting area (Skyborne: level 2); no dungeon
    { key = "druid-intro-nightelf", class = "DRUID", races = { "NIGHTELF" }, level = 1, title = 3120, src = "fcdruid", steps = {
      { quest = 3120, giver = "ilthalaine", turnin = 3597, name = { enUS = "Verdant Sigil" } },
    } },
    { key = "druid-intro-tauren", class = "DRUID", races = { "TAUREN" }, level = 1, title = 3094, src = "fcdruid", steps = {
      { quest = 3094, giver = "grull", turnin = 3060, name = { enUS = "Verdant Note" } },
    } },
    -- new in Forever; the Folded Parchment (282420) is handed to you
    { key = "druid-intro-skyborne", class = "DRUID", races = { "SKYBORNE" }, level = 2, title = 92485, src = "fcdruid", steps = {
      { quest = 92485, giver = "rorian", turnin = 251373, name = { enUS = "A Student of Nature" } },
    } },
    -- Druid, level 10: Bear Form (the last hand-in teaches it); Night Elves and Tauren also learn the way to Moonglade
    -- Heeding the Call comes from Kal, Fylerian Nightwing or Denatharion (Alliance); Gennia Runetotem, Gart Mistrunner or Innkeeper Pala (Horde, 5928)
    { key = "druid-bear-nightelf", class = "DRUID", races = { "NIGHTELF" }, level = 10, title = 6001, src = "fcdruid", steps = {
      { quests = { 5923, 5924, 5925 }, turnin = 4217, fromTrainer = true, name = { enUS = "Heeding the Call" } },
      { quest = 5921, giver = 4217, turnin = "druidDendrite", name = { enUS = "Moonglade" } },
      { quest = 5929, giver = "druidDendrite", turnin = "druidBearSpirit", name = { enUS = "Great Bear Spirit" } },
      { quest = 5931, turnin = 4217, check = true, name = { enUS = "Back to Darnassus" } }, -- giver: Dendrite per ForeverChanges, the spirit in Classic
      { quest = 6001, giver = 4217, turnin = 4217, items = { { id = 15208, count = 1 } }, check = true, name = { enUS = "Body and Heart" } }, -- Cenarion Moondust at the Moonkin Stone east of Auberdine, Lunaclaw; hand-in from ccdruid
    } },
    { key = "druid-bear-tauren", class = "DRUID", races = { "TAUREN" }, level = 10, title = 6002, src = "fcdruid", steps = {
      { quests = { 5926, 5927, 5928 }, turnin = 3033, fromTrainer = true, name = { enUS = "Heeding the Call" } },
      { quest = 5922, giver = 3033, turnin = "druidDendrite", name = { enUS = "Moonglade" } },
      { quest = 5930, giver = "druidDendrite", turnin = "druidBearSpirit", name = { enUS = "Great Bear Spirit" } },
      { quest = 5932, turnin = 3033, check = true, name = { enUS = "Back to Thunder Bluff" } },
      { quest = 6002, giver = 3033, turnin = 3033, items = { { id = 15710, count = 1 } }, check = true, name = { enUS = "Body and Heart" } }, -- Cenarion Lunardust at the Moonkin Stone west of Camp Taurajo, Lunaclaw
    } },
    -- new in Forever: teaches Bear Form, Growl and Maul (Warcraft Tavern); Ur'endra in a cave in the Shen'dar Highlands
    { key = "druid-bear-skyborne", class = "DRUID", races = { "SKYBORNE" }, level = 10, title = 94638, src = "fcdruid", steps = {
      { quest = 94006, giver = "druidLotheluum", turnin = "druidUrsendris", name = { enUS = "The Great Ursera Spirit" } },
      { quest = 94638, giver = "druidUrsendris", turnin = "druidUrsendris", kill = 1, name = { enUS = "Strength and Mercy" } },
    } },
    -- new in Forever: the way to Moonglade for Skyborne; accepting Moonglade teaches Teleport: Moonglade (Warcraft Tavern)
    { key = "druid-moonglade-skyborne-alliance", class = "DRUID", races = { "SKYBORNE" }, faction = "Alliance", level = 10, title = 94914, src = "fcdruid", check = true, steps = {
      { quest = 94912, giver = 270459, turnin = 5504, name = { enUS = "Child of Nature" } },
      { quest = 94914, giver = 5504, turnin = "druidDendrite", name = { enUS = "Moonglade" } },
    } },
    { key = "druid-moonglade-skyborne-horde", class = "DRUID", races = { "SKYBORNE" }, faction = "Horde", level = 10, title = 94913, src = "fcdruid", check = true, steps = {
      { quest = 94911, giver = "druidMuln", turnin = 3033, name = { enUS = "Child of Nature" } },
      { quest = 94913, giver = 3033, turnin = "druidDendrite", name = { enUS = "Moonglade" } },
    } },
    -- Druid, level 14: Cure Poison (Alliance in Darkshore, Horde in The Barrens); no dungeon
    { key = "druid-poison-alliance", class = "DRUID", races = { "NIGHTELF", "SKYBORNE" }, faction = "Alliance", level = 14, title = 6125, src = "fcdruid", check = true, steps = {
      { quest = 6121, giver = 4217, turnin = "druidDendrite", name = { enUS = "Lessons Anew" } },
      { quest = 6122, giver = "druidDendrite", turnin = "druidAlanndarian", name = { enUS = "The Principal Source" } }, -- fill the sampler at the cave mouth by Cliffspring Falls
      { quest = 6123, giver = "druidAlanndarian", turnin = "druidAlanndarian", name = { enUS = "Gathering the Cure" } }, -- 5 Earthroot, 12 Lunar Fungus
      { quest = 6124, giver = "druidAlanndarian", turnin = "druidAlanndarian", name = { enUS = "Curing the Sick" } }, -- salve on 10 Sickly Deer
      { quest = 6125, turnin = 4217, name = { enUS = "Power over Poison" } }, -- giver: Dendrite per ForeverChanges
    } },
    { key = "druid-poison-horde", class = "DRUID", races = { "TAUREN", "SKYBORNE" }, faction = "Horde", level = 14, title = 6130, src = "fcdruid", check = true, steps = {
      { quest = 6126, giver = 3033, turnin = "druidDendrite", name = { enUS = "Lessons Anew" } },
      { quest = 6127, giver = "druidDendrite", turnin = "druidTonga", name = { enUS = "The Principal Source" } }, -- pool on top of Dreadmist Peak
      { quest = 6128, giver = "druidTonga", turnin = "druidTonga", name = { enUS = "Gathering the Cure" } }, -- 5 Earthroot, 5 Kodo Horn
      { quest = 6129, giver = "druidTonga", turnin = "druidTonga", name = { enUS = "Curing the Sick" } }, -- salve on 10 Sickly Gazelles
      { quest = 6130, giver = "druidDendrite", turnin = 3033, name = { enUS = "Power over Poison" } },
    } },
    -- Druid, level 16: Aquatic Form; reward Aquarius Belt or Idol of Shifting Tides (new in Forever); no dungeon
    { key = "druid-aquatic-alliance", class = "DRUID", races = { "NIGHTELF", "SKYBORNE" }, faction = "Alliance", level = 16, title = 5061, src = "fcdruid", check = true, steps = {
      { quest = 27, giver = 4217, turnin = "druidDendrite", name = { enUS = "A Lesson to Learn" } },
      { quest = 29, giver = "druidDendrite", turnin = "druidTajarri", items = { { id = 15877, count = 1 } }, name = { enUS = "Trial of the Lake" } }, -- Shrine Bauble from Lake Elune'ara, 5 min
      { quest = 272, giver = "druidTajarri", turnin = "druidDendrite", items = { { id = 15885, count = 1 } }, name = { enUS = "Trial of the Sea Lion" } }, -- halves 15882/15883: Darkshore 48.9, 11.3 and Westfall 18.0, 33.1
      { quest = 5061, giver = "druidDendrite", turnin = 4217, rewards = { 16608, 263411 }, name = { enUS = "Aquatic Form" } },
    } },
    { key = "druid-aquatic-horde", class = "DRUID", races = { "TAUREN", "SKYBORNE" }, faction = "Horde", level = 16, title = 31, src = "fcdruid", check = true, steps = {
      { quest = 26, giver = 3033, turnin = "druidDendrite", name = { enUS = "A Lesson to Learn" } },
      { quest = 28, giver = "druidDendrite", turnin = "druidTajarri", items = { { id = 15877, count = 1 } }, name = { enUS = "Trial of the Lake" } },
      { quest = 30, giver = "druidTajarri", turnin = "druidDendrite", items = { { id = 15885, count = 1 } }, name = { enUS = "Trial of the Sea Lion" } }, -- halves: Silverpine Forest 29.6, 29.5 and The Barrens 56.7, 8.3
      { quest = 31, giver = "druidDendrite", turnin = 3033, rewards = { 16608, 263411 }, name = { enUS = "Aquatic Form" } },
    } },
    -- Druid, level 20: Cat Form, new in Forever (the last hand-in teaches Cat Form, Claw, Prowl and Rip); relics in the Stormrage Barrow Den
    { key = "druid-cat-nightelf", class = "DRUID", races = { "NIGHTELF" }, level = 20, title = 98396, src = "fcdruid", steps = {
      { quest = 98393, giver = 4217, turnin = "druidDendrite", name = { enUS = "The Great Cat Spirit" } },
      { quest = 98394, giver = "druidDendrite", turnin = "druidCatSpirit", name = { enUS = "The Great Cat Spirit" } },
      { quest = 98396, giver = "druidCatSpirit", turnin = "druidCatSpirit", items = { { id = 280502, count = 1 }, { id = 280679, count = 1 }, { id = 280680, count = 1 } }, name = { enUS = "The Great Cat Spirit" } },
      { quest = 98731, giver = "druidCatSpirit", turnin = "druidDendrite", name = { enUS = "Blessings of the Great Cat Spirit" } },
      { quest = 98397, giver = "druidDendrite", turnin = 4217, name = { enUS = "To Darnassus" } },
    } },
    { key = "druid-cat-tauren", class = "DRUID", races = { "TAUREN" }, level = 20, title = 98342, src = "fcdruid", steps = {
      { quest = 98340, giver = 3033, turnin = "druidDendrite", name = { enUS = "The Great Cat Spirit" } },
      { quest = 98405, giver = "druidDendrite", turnin = "druidCatSpirit", name = { enUS = "The Great Cat Spirit" } },
      { quest = 98342, giver = "druidCatSpirit", turnin = "druidCatSpirit", items = { { id = 280502, count = 1 }, { id = 280679, count = 1 }, { id = 280680, count = 1 } }, name = { enUS = "The Great Cat Spirit" } },
      { quest = 98739, giver = "druidCatSpirit", turnin = "druidDendrite", name = { enUS = "Blessings of the Great Cat Spirit" } },
      { quest = 98362, giver = "druidDendrite", turnin = 3033, name = { enUS = "To Thunder Bluff" } },
    } },
    -- Skyborne take the middle part with the Avatar of Saeyleenan. Start (98393 Mathrengyl / 98340 Turak) and end
    -- (98397 To Darnassus / 98362 To Thunder Bluff) are the faction quests above; a quest ID may appear in one chain only.
    { key = "druid-cat-skyborne", class = "DRUID", races = { "SKYBORNE" }, level = 20, title = 98404, src = "fcdruid", steps = {
      { quest = 98341, giver = "druidDendrite", turnin = "druidAvatar", name = { enUS = "The Great Windborne Cat Spirit" } },
      { quest = 98404, giver = "druidAvatar", turnin = "druidAvatar", items = { { id = 280502, count = 1 }, { id = 280679, count = 1 }, { id = 280680, count = 1 } }, name = { enUS = "The Great Windborne Cat Spirit" } },
      { quest = 98738, giver = "druidAvatar", turnin = "druidDendrite", name = { enUS = "Blessings of the Great Windborne Cat Spirit" } },
    } },
    -- Druid, level 50 (quest level 52): A Better Ingredient; with the dungeon Sunken Temple. ForeverChanges names Turak
    -- and Sheal Runetotem as givers of 9063; the Alliance giver is not named, hence fromTrainer and check = true.
    { key = "druid-torwa", class = "DRUID", level = 50, title = 9053, src = "fcdruid", check = true, steps = {
      { quest = 9063, turnin = "druidTorwa", fromTrainer = true, name = { enUS = "Torwa Pathfinder" } },
      { quest = 9052, giver = "druidTorwa", turnin = "druidTorwa", name = { enUS = "Bloodpetal Poison" } }, -- 8 Bloodcap, 8 Gorishi Stings (item IDs to check)
      { quest = 9051, giver = "druidTorwa", turnin = "druidTorwa", name = { enUS = "Toxic Test" } }, -- elite; stab a Devilsaur with the Devilsaur Barb
      { quest = 9053, giver = "druidTorwa", turnin = "druidTorwa", dungeon = true, rewards = { 22274, 22272, 22458 }, name = { enUS = "A Better Ingredient" } },
    } },
    -- Shaman (1.9.0)
    -- Shaman (1.9.0)
    -- Shaman, level 1: class letter in the starting area (Skyborne: level 2)
    { key = "shaman-intro-orc", class = "SHAMAN", races = { "ORC" }, level = 1, title = 3089, src = "fcsham", steps = {
      { quest = 3089, giver = "gornek", turnin = 3157, name = { enUS = "Rune-Inscribed Parchment" } },
    } },
    { key = "shaman-intro-troll", class = "SHAMAN", races = { "TROLL" }, level = 1, title = 3084, src = "fcsham", steps = {
      { quest = 3084, giver = "gornek", turnin = 3157, name = { enUS = "Rune-Inscribed Tablet" } },
    } },
    { key = "shaman-intro-tauren", class = "SHAMAN", races = { "TAUREN" }, level = 1, title = 3093, src = "fcsham", steps = {
      { quest = 3093, giver = "grull", turnin = 3062, name = { enUS = "Rune-Inscribed Note" } },
    } },
    -- new in Forever; Teo Hammerstorm: 37115 in Trainers.lua, 257446 at Conquest Capped
    { key = "shaman-intro-dwarf", class = "SHAMAN", races = { "DWARF" }, level = 1, title = 98581, src = "fcsham", steps = {
      { quest = 98581, giver = "sten", turnin = 37115, name = { enUS = "Archaic Rune" }, check = true },
    } },
    -- new in Forever, level 2; the Humming Recall Crystal is handed to you
    { key = "shaman-intro-skyborne", class = "SHAMAN", races = { "SKYBORNE" }, level = 2, title = 92484, src = "fcsham", steps = {
      { quest = 92484, giver = "rorian", turnin = 251374, name = { enUS = "Embracing the Elements" } },
    } },
    -- Shaman, level 4: Call of Earth, reward Earth Totem (5175); the Classic quests also teach Stoneskin Totem.
    -- A lost Earth Sapta comes again from the quest giver (1463, 1462, 94472; left out here).
    { key = "shaman-4-durotar", class = "SHAMAN", races = { "ORC", "TROLL" }, level = 4, title = 1516, src = "fcsham", steps = {
      { quest = 1516, giver = "shamCanaga", turnin = "shamCanaga", items = { { id = 6640, count = 2 } }, name = { enUS = "Call of Earth" } },
      { quest = 1517, giver = "shamCanaga", turnin = "shamEarthDurotar", name = { enUS = "Call of Earth" } },
      { quest = 1518, giver = "shamEarthDurotar", turnin = "shamCanaga", name = { enUS = "Call of Earth" } },
    } },
    { key = "shaman-4-tauren", class = "SHAMAN", races = { "TAUREN" }, level = 4, title = 1519, src = "fcsham", steps = {
      { quest = 1519, giver = "shamRavenfeather", turnin = "shamRavenfeather", name = { enUS = "Call of Earth" } },
      { quest = 1520, giver = "shamRavenfeather", turnin = "shamEarthMulgore", name = { enUS = "Call of Earth" } },
      { quest = 1521, giver = "shamEarthMulgore", turnin = "shamRavenfeather", name = { enUS = "Call of Earth" } },
    } },
    { key = "shaman-4-dwarf", class = "SHAMAN", races = { "DWARF" }, level = 4, title = 94373, src = "fcsham", steps = {
      { quest = 94373, giver = 37115, turnin = 37115, items = { { id = 264356, count = 2 } }, name = { enUS = "Call of Earth" } },
      { quest = 94374, giver = 37115, turnin = "shamEarthDunMorogh", name = { enUS = "Call of Earth" } },
      { quest = 94375, giver = "shamEarthDunMorogh", turnin = 37115, name = { enUS = "Call of Earth" } },
    } },
    -- new in Forever, level 4 from level 3; the Signet of Akir drops from Al'Aketh Converts (ccsham)
    { key = "shaman-4-skyborne", class = "SHAMAN", races = { "SKYBORNE" }, level = 3, title = 92466, src = "fcsham", steps = {
      { quest = 92466, giver = 251374, turnin = 251374, items = { { id = 251924, count = 1 } }, name = { enUS = "Call of Earth" } },
      { quest = 92467, giver = 251374, turnin = "shamEarthZephras", name = { enUS = "Call of Earth" } },
      { quest = 92468, giver = "shamEarthZephras", turnin = 251374, name = { enUS = "Call of Earth" } },
    } },
    -- level 10 fallback for Dwarves who missed the earth quest at Teo Hammerstorm
    { key = "shaman-10-dwarf-earth", class = "SHAMAN", races = { "DWARF" }, level = 10, title = 96243, src = "fcsham", check = true, steps = {
      { quest = 96243, giver = "shamIngrid", turnin = 37115, name = { enUS = "Call of Earth" } },
    } },
    -- Shaman, level 10: Call of Fire, reward Fire Totem (5176) and Totem of Charged Flames (263412)
    { key = "shaman-10-horde", class = "SHAMAN", races = { "ORC", "TAUREN", "TROLL" }, level = 10, title = 1527, src = "fcsham", steps = {
      { quests = { 1522, 1523, 2983, 2984 }, turnin = "shamKranal", fromTrainer = true, name = { enUS = "Call of Fire" } },
      { quest = 1524, giver = "shamKranal", turnin = "shamTelf", name = { enUS = "Call of Fire" } },
      { quest = 1525, giver = "shamTelf", turnin = "shamTelf", items = { { id = 5026, count = 1 }, { id = 6652, count = 1 } }, name = { enUS = "Call of Fire" } },
      { quest = 1526, giver = "shamTelf", turnin = "shamBrazierDurotar", name = { enUS = "Call of Fire" } },
      { quest = 1527, giver = "shamBrazierDurotar", turnin = "shamKranal", name = { enUS = "Call of Fire" } },
    } },
    { key = "shaman-10-dwarf", class = "SHAMAN", races = { "DWARF" }, level = 10, title = 94468, src = "fcsham", steps = {
      { quest = 94449, giver = "shamIngrid", turnin = "shamBruegs", name = { enUS = "Call of Fire" } },
      { quest = 94465, giver = "shamBruegs", turnin = "shamBraldir", name = { enUS = "Call of Fire" } },
      { quest = 94466, giver = "shamBraldir", turnin = "shamBraldir", name = { enUS = "Call of Fire" } },
      { quest = 94467, giver = "shamBraldir", turnin = "shamBrazierLoch", name = { enUS = "Call of Fire" } },
      { quest = 94468, giver = "shamBrazierLoch", turnin = "shamBruegs", name = { enUS = "Call of Fire" } },
    } },
    -- new in Forever: back to Zephras Isle by skycutter from the Skywatcher Plateau in Mulgore (98517);
    -- Aarnor Galestrike (Shen'dar) is a second contact. Kuramaa only takes Fire damage (ccsham).
    { key = "shaman-10-skyborne", class = "SHAMAN", races = { "SKYBORNE" }, level = 10, title = 97257, src = "fcsham", steps = {
      { quest = 98517, turnin = "shamSessaria", name = { enUS = "Call of Fire" }, check = true },
      { quest = 97243, giver = "shamSessaria", turnin = "shamOlariaan", name = { enUS = "Call of Fire" } },
      { quest = 97244, giver = "shamOlariaan", turnin = "shamOlariaan", items = { { id = 277267, count = 1 } }, name = { enUS = "Call of Fire" } },
      { quest = 97245, giver = "shamOlariaan", turnin = "shamOlariaan", items = { { id = 277269, count = 1 } }, name = { enUS = "Call of Fire" } },
      { quest = 97257, giver = "shamOlariaan", turnin = "shamSessaria", name = { enUS = "Call of Fire" } },
    } },
    -- Shaman, level 20: Call of Water, reward Water Totem (5177); the Classic quest 96 also teaches Healing Stream Totem.
    -- Skyborne per ivsham only (not in the quest data); a lost Water Sapta: 972, 1103, 94616 (left out here).
    { key = "shaman-20-horde", class = "SHAMAN", races = { "ORC", "TAUREN", "TROLL", "SKYBORNE" }, faction = "Horde", level = 20, title = 96, src = "fcsham", steps = {
      { quests = { 1528, 1529, 2985, 2986 }, turnin = "shamIslen", fromTrainer = true, name = { enUS = "Call of Water" }, check = true },
      { quest = 1530, giver = "shamIslen", turnin = "shamBrine", name = { enUS = "Call of Water" } },
      { quest = 1535, giver = "shamBrine", turnin = "shamBrine", name = { enUS = "Call of Water" } },
      { quest = 1536, giver = "shamBrine", turnin = "shamBrine", name = { enUS = "Call of Water" } },
      { quest = 1534, giver = "shamBrine", turnin = "shamBrine", name = { enUS = "Call of Water" } },
      { quest = 220, giver = "shamBrine", turnin = "shamIslen", name = { enUS = "Call of Water" } },
      { quest = 63, giver = "shamIslen", turnin = "shamBrazierSilverpine", name = { enUS = "Call of Water" } },
      { quest = 100, giver = "shamBrazierSilverpine", turnin = "shamWaterSilverpine", name = { enUS = "Call of Water" } },
      { quest = 96, giver = "shamWaterSilverpine", turnin = "shamIslen", name = { enUS = "Call of Water" } },
    } },
    { key = "shaman-20-dwarf", class = "SHAMAN", races = { "DWARF" }, level = 20, title = 94505, src = "fcsham", steps = {
      { quest = 94494, giver = "shamEldrun", turnin = "shamNorric", name = { enUS = "Call of Water" } },
      { quest = 94495, giver = "shamNorric", turnin = "shamHervdana", name = { enUS = "Call of Water" } },
      { quest = 94497, giver = "shamHervdana", turnin = "shamHervdana", name = { enUS = "Call of Water" } },
      { quest = 94499, giver = "shamHervdana", turnin = "shamHervdana", name = { enUS = "Call of Water" } },
      { quest = 94500, giver = "shamHervdana", turnin = "shamHervdana", name = { enUS = "Call of Water" } },
      { quest = 94501, giver = "shamHervdana", turnin = "shamNorric", name = { enUS = "Call of Water" } },
      { quest = 94502, giver = "shamNorric", turnin = "shamShrineWestfall", name = { enUS = "Call of Water" } },
      { quest = 94503, giver = "shamShrineWestfall", turnin = "shamWaterWestfall", name = { enUS = "Call of Water" } },
      { quest = 94505, giver = "shamWaterWestfall", turnin = "shamNorric", name = { enUS = "Call of Water" } },
    } },
    -- Shaman, level 30: Call of Air, reward Air Totem (5178). The Horde chain of The Tempest's Weapons
    -- (Prate Cloudseer, Rau Cliffrunner, Bath'rah; ivsham) has no quest IDs in the sources yet.
    { key = "shaman-30-horde", class = "SHAMAN", races = { "ORC", "TAUREN", "TROLL" }, level = 30, title = 1531, src = "fcsham", steps = {
      { quests = { 1531, 1532 }, turnin = "shamPrate", name = { enUS = "Call of Air" } },
    } },
    -- new in Forever, level 35 from 30; no giver in the source
    { key = "shaman-30-skyborne", class = "SHAMAN", races = { "SKYBORNE" }, level = 30, title = 96136, src = "fcsham", check = true, steps = {
      { quest = 96136, turnin = "shamPrate", name = { enUS = "Call of Air" } },
    } },
    -- new in Forever: Call of Air leads into The Tempest's Weapons (dungeon, twisted totems from four zones, elite ritual)
    { key = "shaman-30-dwarf", class = "SHAMAN", races = { "DWARF" }, level = 30, title = 96016, src = "fcsham", steps = {
      { quest = 94789, giver = "shamEldrun", turnin = "shamVeyric", name = { enUS = "Call of Air" } },
      { quest = 96264, giver = "shamVeyric", turnin = "shamVeyric", dungeon = true, name = { enUS = "Elemental Aid" } },
      { quest = 79358, giver = "shamVeyric", turnin = "shamVeyric", name = { enUS = "Storm, Earth, and Fire" } },
      { quest = 96135, giver = "shamVeyric", turnin = "shamVeyric", name = { enUS = "Heed My Call" } },
      { quest = 96016, giver = "shamVeyric", turnin = "shamBathrah", rewards = { 280604, 280607, 280605 }, name = { enUS = "The Tempest's Weapons" } },
    } },
    -- Shaman, level 37 (quest level 45): both factions, timed run in Tanaris
    { key = "shaman-37-desertwolf", class = "SHAMAN", level = 37, title = 95753, src = "fcsham", steps = {
      { quest = 95753, giver = "shamOddTotemStart", turnin = "shamOddTotemEnd", name = { enUS = "Challenge of the Desert Wolf" } },
    } },
    -- Shaman, level 50: Horde only in the quest data
    { key = "shaman-50-horde", class = "SHAMAN", races = { "ORC", "TAUREN", "TROLL", "SKYBORNE" }, faction = "Horde", level = 50, title = 8413, src = "fcsham", steps = {
      { quests = { 8410, 8411 }, turnin = "shamBathrah", fromTrainer = true, name = { enUS = "Elemental Mastery" } },
      { quest = 8412, giver = "shamBathrah", turnin = "shamBathrah", name = { enUS = "Spirit Totem" } },
      { quest = 8413, giver = "shamBathrah", turnin = "shamBathrah", dungeon = true, rewards = { 20369, 20503, 20556 }, name = { enUS = "Da Voodoo" } },
    } },
    -- Shaman, level 58: Darkreaver in Scholomance (Horde); the Alliance version starts at Eldrun Stormbreaker
    { key = "shaman-58-horde", class = "SHAMAN", races = { "ORC", "TAUREN", "TROLL", "SKYBORNE" }, faction = "Horde", level = 58, title = 7668, src = "fcsham", steps = {
      { quest = 7667, giver = 13417, turnin = 13417, name = { enUS = "Material Assistance" } },
      { quests = { 7668, 8258 }, giver = 13417, turnin = 13417, dungeon = true, rewards = { 18807, 20134 }, name = { enUS = "The Darkreaver Menace" } },
      { quest = 8259, giver = 13417, turnin = 13417, rewards = { 20134 }, name = { enUS = "A More Fitting Reward" }, check = true },
      { quest = 7669, giver = 13417, turnin = 13417, name = { enUS = "Again Into the Great Ossuary" } },
    } },
    { key = "shaman-58-dwarf", class = "SHAMAN", races = { "DWARF" }, level = 58, title = 97168, src = "fcsham", check = true, steps = {
      { quest = 97168, giver = "shamEldrun", turnin = "shamEldrun", name = { enUS = "Material Assistance" } },
    } },
  },
}
