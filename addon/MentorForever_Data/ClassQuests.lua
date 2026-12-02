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
  },
}
