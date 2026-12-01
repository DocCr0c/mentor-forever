-- Mentor Forever: Jäger-Guide (Tierherrschaft, Stufe 1 bis 60).
-- Diese Datei ist die Quelle des Guides. Änderungen direkt hier; danach `python3 tests/run.py`.
-- Zauber-IDs: talentsforever.com (CC BY 4.0). Begleiter-Fähigkeiten: Ränge und Stufen aus MentorForever_Data/PetAbilities.lua
-- (talentsforever.com und Petopia Forever, siehe tools/data/build_pet_abilities.py).
MentorForever.RegisterGuide({
  format = "mentor-guide",
  version = 1,
  id = "hunter-bm-doccr0c",
  class = "HUNTER",
  title = { de = "Jäger: Tierherrschaft 1–60", en = "Hunter: Beast Mastery 1–60" },
  author = "DocCr0c",
  updated = "2026-12-01",
  talents = {
    {
      key = "da",
      tree = 1,
      row = 1,
      col = 2,
      max = 5,
      name = { de = "Tödliche Aspekte", en = "Deadly Aspects" },
      spell = 19552,
      note = { de = "Mit Aspekt des Falken: 2 % Chance pro Rang (5/5: 10 %), dass ein Automatischer Schuss 12 Sek. lang +30 % Distanz-Angriffstempo auslöst. Dein stärkster Kampfbuff." }
    },
    {
      key = "et",
      tree = 1,
      row = 1,
      col = 3,
      max = 5,
      name = { de = "Belastbarkeit-Ausbildung", en = "Endurance Training" },
      spell = 19583,
      note = { de = "+3 % Gesundheit und Rüstung des Begleiters pro Rang (5/5: +15 %)." }
    },
    {
      key = "ff",
      tree = 1,
      row = 2,
      col = 1,
      max = 2,
      name = { de = "Konzentriertes Feuer", en = "Focused Fire" },
      spell = 1223755,
      note = { de = "+1 % Schaden pro Rang für dich und deinen Begleiter, solange er aktiv ist (2/2: +2 %)." }
    },
    {
      key = "iam",
      tree = 1,
      row = 2,
      col = 2,
      max = 3,
      name = { de = "Verb. Aspekt des Affen", en = "Improved Aspect of the Monkey" },
      spell = 19549,
      note = { de = "Mehr Ausweichen mit Aspekt des Affen. Nicht im Pfad." }
    },
    {
      key = "irp",
      tree = 1,
      row = 2,
      col = 3,
      max = 2,
      name = { de = "Verb. Tier wiederbeleben", en = "Improved Revive Pet" },
      spell = 24443,
      note = { de = "2/2: Tier wiederbeleben 6 Sek. schneller, 40 % billiger, Begleiter kommt mit 30 % mehr Gesundheit zurück." }
    },
    {
      key = "pf",
      tree = 1,
      row = 3,
      col = 1,
      max = 2,
      name = { de = "Orientierung", en = "Pathfinding" },
      spell = 19559,
      note = { de = "+6 % Tempo mit Aspekt des Geparden und des Rudels (2/2). Im Raid unnötig." }
    },
    {
      key = "bs",
      tree = 1,
      row = 3,
      col = 2,
      max = 1,
      name = { de = "Erhöhte Tiergeschwindigkeit", en = "Bestial Swiftness" },
      spell = 19596,
      note = { de = "Begleiter läuft 30 % schneller – in Forever auch in Gebäuden. Voraussetzung für Einschüchterung." }
    },
    {
      key = "uf",
      tree = 1,
      row = 3,
      col = 3,
      max = 5,
      name = { de = "Entfesselter Zorn", en = "Unleashed Fury" },
      spell = 19616,
      note = { de = "+3 % Schaden pro Rang für Begleiter und Falken (5/5: +15 %)." }
    },
    {
      key = "imp",
      tree = 1,
      row = 4,
      col = 1,
      max = 2,
      name = { de = "Verb. Tier heilen", en = "Improved Mend Pet" },
      spell = 19572,
      note = { de = "Tier heilen billiger, Chance Debuffs zu entfernen. Nicht im Pfad." }
    },
    {
      key = "fer",
      tree = 1,
      row = 4,
      col = 3,
      max = 5,
      name = { de = "Wildheit", en = "Ferocity" },
      spell = 19598,
      note = { de = "+2 % kritische Trefferchance pro Rang für Begleiter und Falken (5/5: +10 %). Voraussetzung für Raserei." }
    },
    {
      key = "hawk",
      tree = 1,
      row = 4,
      col = 4,
      max = 1,
      name = { de = "Falke beschwören", en = "Summon Hawk" },
      spell = 1293241,
      note = { de = "Bis zu zwei Falken greifen 18 Sek. lang an. Teilt die Abklingzeit mit Arkaner Schuss. Seit dem 10.11. rund 80 % stärker. Ränge 2–4 beim Lehrer (36, 48, 60)." }
    },
    {
      key = "sb",
      tree = 1,
      row = 5,
      col = 1,
      max = 2,
      name = { de = "Geistbande", en = "Spirit Bond" },
      spell = 19578,
      note = { de = "Regeneration für dich und den Begleiter. Nicht im Pfad." }
    },
    {
      key = "int",
      tree = 1,
      row = 5,
      col = 2,
      max = 1,
      name = { de = "Einschüchterung", en = "Intimidation" },
      spell = 19577,
      note = { de = "Nächster Begleitertreffer betäubt 3 Sek. und hat +100 % Krit-Chance. Erzeugt viel Bedrohung. Voraussetzung für Zorn des Wildtiers." }
    },
    {
      key = "bd",
      tree = 1,
      row = 5,
      col = 4,
      max = 2,
      name = { de = "Wildtierdisziplin", en = "Bestial Discipline" },
      spell = 19590,
      note = { de = "2/2: 50 % deiner Manaregeneration läuft beim Zaubern weiter, Begleiter +20 % Fokus. Spürbar weniger Trinkpausen." }
    },
    {
      key = "fr",
      tree = 1,
      row = 6,
      col = 3,
      max = 5,
      name = { de = "Raserei", en = "Frenzy" },
      spell = 19621,
      note = { de = "Nach einem Begleiter-Krit 20 % Chance pro Rang auf +30 % Angriffstempo für 8 Sek. Rang 4 = 80 %, laut Icy Veins fast immer aktiv; 5/5 = 100 %." }
    },
    {
      key = "bw",
      tree = 1,
      row = 7,
      col = 2,
      max = 1,
      name = { de = "Zorn des Wildtiers", en = "Bestial Wrath" },
      spell = 19574,
      note = { de = "Begleiter macht 18 Sek. lang 50 % mehr Schaden. Mit Schnellfeuer und Elunes Licht zünden." }
    },
    {
      key = "he",
      tree = 2,
      row = 1,
      col = 1,
      max = 3,
      name = { de = "Falkenauge", en = "Hawk Eye" },
      spell = 19498,
      note = { de = "Mehr Reichweite. Nicht im Pfad." }
    },
    {
      key = "ics",
      tree = 2,
      row = 1,
      col = 2,
      max = 5,
      name = { de = "Verb. erschütternder Schuss", en = "Improved Concussive Shot" },
      spell = 19407,
      note = { de = "Betäubungschance. Nicht im Pfad." }
    },
    {
      key = "la",
      tree = 2,
      row = 1,
      col = 3,
      max = 5,
      name = { de = "Tödliche Angriffe", en = "Lethal Attacks" },
      spell = 19426,
      note = { de = "+1 % kritische Trefferchance pro Rang für alle Angriffe." }
    },
    {
      key = "ist",
      tree = 2,
      row = 2,
      col = 1,
      max = 3,
      name = { de = "Verb. Stiche und Bisse", en = "Improved Stings" },
      spell = 1310661,
      note = { de = "Stärkerer Schlangenbiss, kürzere Abklingzeit für Vipernbiss." }
    },
    {
      key = "eff",
      tree = 2,
      row = 2,
      col = 2,
      max = 5,
      name = { de = "Effizienz", en = "Efficiency" },
      spell = 19416,
      note = { de = "Schüsse, Stiche und Nahkampffähigkeiten bis 15 % billiger. Alternative für sehr lange Kämpfe." }
    },
    {
      key = "ca",
      tree = 2,
      row = 2,
      col = 3,
      max = 5,
      name = { de = "Sorgfältiges Zielen", en = "Careful Aim" },
      spell = 1223984,
      note = { de = "Wandelt bis 100 % deiner Intelligenz in Angriffskraft um. Ab jetzt Intelligenz mitnehmen." }
    },
    {
      key = "rk",
      tree = 2,
      row = 3,
      col = 1,
      max = 2,
      name = { de = "Schneller Tod", en = "Rapid Killing" },
      spell = 415405,
      note = { de = "Kürzere Abklingzeit für Schnellfeuer, Bonus auf den nächsten Schuss nach einem Kill." }
    },
    {
      key = "ias",
      tree = 2,
      row = 3,
      col = 2,
      max = 5,
      name = { de = "Verb. arkaner Schuss", en = "Improved Arcane Shot" },
      spell = 19454,
      note = { de = "Kürzere Abklingzeit für Arkaner Schuss. Nicht im Pfad." }
    },
    {
      key = "lw",
      tree = 2,
      row = 3,
      col = 4,
      max = 1,
      name = { de = "Einsamer Wolf", en = "Lone Wolf" },
      spell = 415370,
      note = { de = "+20 % Schaden ohne Begleiter – nichts für Tierherrschaft." }
    },
    {
      key = "rr",
      tree = 2,
      row = 5,
      col = 1,
      max = 2,
      name = { de = "Rasche Erholung", en = "Rapid Recuperation" },
      spell = 1223987,
      note = { de = "Nach Schlangenbiss läuft 15 Sek. lang Manaregeneration beim Zaubern weiter. Setzt Schneller Tod voraus. Nicht im Pfad." }
    },
    {
      key = "ta",
      tree = 2,
      row = 4,
      col = 2,
      max = 1,
      name = { de = "Aura des Volltreffers", en = "Trueshot Aura" },
      spell = 1299346,
      note = { de = "Distanz-Angriffskraft für Gruppe und Schlachtzug (45 m). Ränge 2–4 sofort beim Lehrer kaufen, Rang 5 auf 60." }
    },
    {
      key = "ms",
      tree = 2,
      row = 4,
      col = 3,
      max = 5,
      name = { de = "Todbringende Schüsse", en = "Mortal Shots" },
      spell = 19485,
      note = { de = "+6 % kritischer Schadensbonus pro Rang für alle Distanzfähigkeiten (5/5: +30 %)." }
    },
    {
      key = "bar",
      tree = 2,
      row = 5,
      col = 3,
      max = 3,
      name = { de = "Sperrfeuer", en = "Barrage" },
      spell = 19461,
      note = { de = "+5 % Schaden pro Rang für Mehrfachschuss, Gezielter Schuss und Salve. Nicht im Pfad." }
    },
    {
      key = "ss",
      tree = 2,
      row = 5,
      col = 4,
      max = 1,
      name = { de = "Streuschuss", en = "Scatter Shot" },
      spell = 19503,
      note = { de = "Kontrollschuss. Nicht im Pfad." }
    },
    {
      key = "rws",
      tree = 2,
      row = 6,
      col = 3,
      max = 5,
      name = { de = "Distanzwaffen-Spezialisierung", en = "Ranged Weapon Specialization" },
      spell = 19507,
      note = { de = "+1 % Fernkampfschaden pro Rang (5/5: +5 %). Nicht im Pfad." }
    },
    {
      key = "snp",
      tree = 2,
      row = 7,
      col = 2,
      max = 1,
      name = { de = "Heckenschützenschuss", en = "Sniper Shot" },
      spell = 1310687,
      note = { de = "Schuss mit 4 Sek. Wirkzeit und 45 m Reichweite. Setzt Aura des Volltreffers voraus. Nicht im Pfad." }
    }
  },
  talentOrder = { "da", "da", "da", "da", "da", "ff", "ff", "irp", "irp", "et", "bs", "pf", "pf", "uf", "uf", "hawk", "uf", "uf", "fer", "fer", "bd", "bd", "fer", "fer", "fer", "fr", "fr", "fr", "fr", "int", "bw", "la", "la", "la", "la", "la", "ca", "ca", "ca", "ca", "ca", "ist", "ist", "ist", "rk", "rk", "ta", "ms", "ms", "ms", "ms" },
  trainer = {
    {
      level = 1,
      items = {
        {
          ["do"] = "learn",
          spells = { 75 }
        },
        {
          ["do"] = "learn",
          spells = { 2973 }
        }
      }
    },
    {
      level = 4,
      items = {
        {
          ["do"] = "learn",
          spells = { 13163 }
        },
        {
          ["do"] = "learn",
          spells = { 1978 }
        }
      }
    },
    {
      level = 6,
      items = {
        {
          ["do"] = "learn",
          spells = { 3044 }
        },
        {
          ["do"] = "learn",
          spells = { 1130 }
        }
      }
    },
    {
      level = 8,
      items = {
        {
          ["do"] = "learn",
          spells = { 5116 }
        },
        {
          ["do"] = "learn",
          spells = { 14260 }
        }
      }
    },
    {
      level = 10,
      items = {
        {
          ["do"] = "learn",
          note = { de = "Begleiter-Quest: Danach kannst du Tiere zähmen.", en = "Pet quest: afterwards you can tame beasts." },
          spells = { 1515 }
        },
        {
          ["do"] = "learn",
          spells = { 13165 }
        },
        {
          ["do"] = "learn",
          spells = { 13549 }
        },
        {
          ["do"] = "optional",
          spells = { 19883 }
        }
      }
    },
    {
      level = 12,
      items = {
        {
          ["do"] = "learn",
          spells = { 136 }
        },
        {
          ["do"] = "learn",
          spells = { 14281 }
        },
        {
          ["do"] = "learn",
          spells = { 2974 }
        },
        {
          ["do"] = "skip",
          note = { de = "Zieht den Gegner auf dich (Bedrohung). Beim Leveln hält dein Begleiter die Gegner; nützlich erst in Gruppen.", en = "Draws the enemy to you (threat). While leveling your pet holds the enemies; only useful in groups." },
          spells = { 20736 }
        }
      }
    },
    {
      level = 14,
      items = {
        {
          ["do"] = "optional",
          spells = { 1513 }
        },
        {
          ["do"] = "optional",
          spells = { 6197 }
        },
        {
          ["do"] = "optional",
          spells = { 1002 }
        }
      }
    },
    {
      level = 16,
      items = {
        {
          ["do"] = "learn",
          spells = { 13795 }
        },
        {
          ["do"] = "skip",
          note = { de = "Nur nutzbar, nachdem der Gegner ausgewichen ist; im Nahkampf, den der Guide meidet. Spart Gold.", en = "Only usable after the enemy dodged, in melee, which the guide avoids. Saves gold." },
          spells = { 1495 }
        },
        {
          ["do"] = "skip",
          note = { de = "Nahkampf nur im Notfall; die frühen Ränge reichen dafür. Höhere Ränge kosten Gold für wenig Nutzen.", en = "Melee only in emergencies; the early ranks are enough for that. Higher ranks cost gold for little benefit." },
          spells = { 14261 }
        }
      }
    },
    {
      level = 18,
      items = {
        {
          ["do"] = "learn",
          spells = { 2643 }
        },
        {
          ["do"] = "learn",
          spells = { 14318 }
        },
        {
          ["do"] = "learn",
          spells = { 13550 }
        },
        {
          ["do"] = "optional",
          spells = { 19884 }
        }
      }
    },
    {
      level = 20,
      items = {
        {
          ["do"] = "learn",
          spells = { 19434 }
        },
        {
          ["do"] = "learn",
          spells = { 5118 }
        },
        {
          ["do"] = "learn",
          spells = { 1499 }
        },
        {
          ["do"] = "learn",
          spells = { 781 }
        },
        {
          ["do"] = "learn",
          spells = { 3111 }
        },
        {
          ["do"] = "learn",
          spells = { 14282 }
        },
        {
          ["do"] = "skip",
          note = { de = "Zieht den Gegner auf dich (Bedrohung). Beim Leveln hält dein Begleiter die Gegner; nützlich erst in Gruppen.", en = "Draws the enemy to you (threat). While leveling your pet holds the enemies; only useful in groups." },
          spells = { 14274 }
        }
      }
    },
    {
      level = 22,
      items = {
        {
          ["do"] = "learn",
          spells = { 14323 }
        },
        {
          ["do"] = "skip",
          note = { de = "Es wirkt nur ein Stich je Jäger; der Guide setzt beim Leveln auf Schlangenbiss für Schaden.", en = "Only one sting per hunter can be active; the guide uses Serpent Sting for damage while leveling." },
          spells = { 3043 }
        }
      }
    },
    {
      level = 24,
      items = {
        {
          ["do"] = "optional",
          spells = { 1462 }
        },
        {
          ["do"] = "optional",
          spells = { 19885 }
        },
        {
          ["do"] = "skip",
          note = { de = "Nahkampf nur im Notfall; die frühen Ränge reichen dafür. Höhere Ränge kosten Gold für wenig Nutzen.", en = "Melee only in emergencies; the early ranks are enough for that. Higher ranks cost gold for little benefit." },
          spells = { 14262 }
        }
      }
    },
    {
      level = 26,
      items = {
        {
          ["do"] = "learn",
          spells = { 3045 }
        },
        {
          ["do"] = "learn",
          spells = { 13551 }
        },
        {
          ["do"] = "learn",
          spells = { 14302 }
        },
        {
          ["do"] = "optional",
          spells = { 19880 }
        }
      }
    },
    {
      level = 28,
      items = {
        {
          ["do"] = "learn",
          spells = { 13809 }
        },
        {
          ["do"] = "learn",
          spells = { 14319 }
        },
        {
          ["do"] = "learn",
          spells = { 3661 }
        },
        {
          ["do"] = "learn",
          spells = { 14283 }
        },
        {
          ["do"] = "learn",
          spells = { 20900 }
        }
      }
    },
    {
      level = 30,
      items = {
        {
          ["do"] = "learn",
          spells = { 5384 }
        },
        {
          ["do"] = "optional",
          spells = { 13161 }
        },
        {
          ["do"] = "optional",
          spells = { 14326 }
        },
        {
          ["do"] = "skip",
          note = { de = "Zieht den Gegner auf dich (Bedrohung). Beim Leveln hält dein Begleiter die Gegner; nützlich erst in Gruppen.", en = "Draws the enemy to you (threat). While leveling your pet holds the enemies; only useful in groups." },
          spells = { 15629 }
        },
        {
          ["do"] = "skip",
          note = { de = "Nur nutzbar, nachdem der Gegner ausgewichen ist; im Nahkampf, den der Guide meidet. Spart Gold.", en = "Only usable after the enemy dodged, in melee, which the guide avoids. Saves gold." },
          spells = { 14269 }
        }
      }
    },
    {
      level = 32,
      items = {
        {
          ["do"] = "optional",
          spells = { 1543 }
        },
        {
          ["do"] = "optional",
          spells = { 19878 }
        },
        {
          ["do"] = "skip",
          note = { de = "Nahkampf nur im Notfall; die frühen Ränge reichen dafür. Höhere Ränge kosten Gold für wenig Nutzen.", en = "Melee only in emergencies; the early ranks are enough for that. Higher ranks cost gold for little benefit." },
          spells = { 14263 }
        }
      }
    },
    {
      level = 34,
      items = {
        {
          ["do"] = "learn",
          spells = { 13813 }
        },
        {
          ["do"] = "learn",
          spells = { 13552 }
        },
        {
          ["do"] = "learn",
          spells = { 14272 }
        }
      }
    },
    {
      level = 36,
      items = {
        {
          ["do"] = "learn",
          spells = { 1293525 }
        },
        {
          ["do"] = "learn",
          spells = { 3662 }
        },
        {
          ["do"] = "learn",
          spells = { 14284 }
        },
        {
          ["do"] = "learn",
          spells = { 20901 }
        },
        {
          ["do"] = "learn",
          spells = { 14303 }
        },
        {
          ["do"] = "optional",
          spells = { 3034 }
        }
      }
    },
    {
      level = 38,
      items = {
        {
          ["do"] = "learn",
          spells = { 14320 }
        },
        {
          ["do"] = "optional",
          spells = { 14267 }
        }
      }
    },
    {
      level = 40,
      items = {
        {
          ["do"] = "learn",
          spells = { 1510 }
        },
        {
          ["do"] = "learn",
          spells = { 14324 }
        },
        {
          ["do"] = "learn",
          spells = { 14310 }
        },
        {
          ["do"] = "optional",
          spells = { 13159 }
        },
        {
          ["do"] = "optional",
          spells = { 1299445 }
        },
        {
          ["do"] = "skip",
          note = { de = "Zieht den Gegner auf dich (Bedrohung). Beim Leveln hält dein Begleiter die Gegner; nützlich erst in Gruppen.", en = "Draws the enemy to you (threat). While leveling your pet holds the enemies; only useful in groups." },
          spells = { 15630 }
        },
        {
          ["do"] = "skip",
          note = { de = "Nahkampf nur im Notfall; die frühen Ränge reichen dafür. Höhere Ränge kosten Gold für wenig Nutzen.", en = "Melee only in emergencies; the early ranks are enough for that. Higher ranks cost gold for little benefit." },
          spells = { 14264 }
        }
      }
    },
    {
      level = 42,
      items = {
        {
          ["do"] = "learn",
          spells = { 13553 }
        }
      }
    },
    {
      level = 44,
      items = {
        {
          ["do"] = "learn",
          spells = { 13542 }
        },
        {
          ["do"] = "learn",
          spells = { 14285 }
        },
        {
          ["do"] = "learn",
          spells = { 20902 }
        },
        {
          ["do"] = "learn",
          spells = { 14316 }
        },
        {
          ["do"] = "skip",
          note = { de = "Nur nutzbar, nachdem der Gegner ausgewichen ist; im Nahkampf, den der Guide meidet. Spart Gold.", en = "Only usable after the enemy dodged, in melee, which the guide avoids. Saves gold." },
          spells = { 14270 }
        }
      }
    },
    {
      level = 46,
      items = {
        {
          ["do"] = "learn",
          spells = { 14304 }
        },
        {
          ["do"] = "optional",
          spells = { 20043 }
        },
        {
          ["do"] = "optional",
          spells = { 14279 }
        }
      }
    },
    {
      level = 48,
      items = {
        {
          ["do"] = "learn",
          spells = { 14321 }
        },
        {
          ["do"] = "learn",
          spells = { 1293526 }
        },
        {
          ["do"] = "learn",
          spells = { 14273 }
        },
        {
          ["do"] = "skip",
          note = { de = "Nahkampf nur im Notfall; die frühen Ränge reichen dafür. Höhere Ränge kosten Gold für wenig Nutzen.", en = "Melee only in emergencies; the early ranks are enough for that. Higher ranks cost gold for little benefit." },
          spells = { 14265 }
        }
      }
    },
    {
      level = 50,
      items = {
        {
          ["do"] = "learn",
          spells = { 13554 }
        },
        {
          ["do"] = "learn",
          spells = { 14294 }
        },
        {
          ["do"] = "info",
          note = { de = "Klassenquest abholen.", en = "Pick up the class quest." }
        },
        {
          ["do"] = "skip",
          note = { de = "Zieht den Gegner auf dich (Bedrohung). Beim Leveln hält dein Begleiter die Gegner; nützlich erst in Gruppen.", en = "Draws the enemy to you (threat). While leveling your pet holds the enemies; only useful in groups." },
          spells = { 15631 }
        }
      }
    },
    {
      level = 52,
      items = {
        {
          ["do"] = "learn",
          spells = { 13543 }
        },
        {
          ["do"] = "learn",
          spells = { 14286 }
        },
        {
          ["do"] = "learn",
          spells = { 20903 }
        }
      }
    },
    {
      level = 54,
      items = {
        {
          ["do"] = "learn",
          spells = { 14317 }
        }
      }
    },
    {
      level = 56,
      items = {
        {
          ["do"] = "learn",
          spells = { 1299348, 19506, 20905 }
        },
        {
          ["do"] = "learn",
          spells = { 14305 }
        },
        {
          ["do"] = "optional",
          spells = { 20190 }
        },
        {
          ["do"] = "skip",
          note = { de = "Nahkampf nur im Notfall; die frühen Ränge reichen dafür. Höhere Ränge kosten Gold für wenig Nutzen.", en = "Melee only in emergencies; the early ranks are enough for that. Higher ranks cost gold for little benefit." },
          spells = { 14266 }
        }
      }
    },
    {
      level = 58,
      items = {
        {
          ["do"] = "learn",
          spells = { 14322 }
        },
        {
          ["do"] = "learn",
          spells = { 13555 }
        },
        {
          ["do"] = "learn",
          spells = { 14325 }
        },
        {
          ["do"] = "learn",
          spells = { 14295 }
        },
        {
          ["do"] = "skip",
          note = { de = "Nur nutzbar, nachdem der Gegner ausgewichen ist; im Nahkampf, den der Guide meidet. Spart Gold.", en = "Only usable after the enemy dodged, in melee, which the guide avoids. Saves gold." },
          spells = { 14271 }
        }
      }
    },
    {
      level = 60,
      items = {
        {
          ["do"] = "learn",
          spells = { 19801 }
        },
        {
          ["do"] = "learn",
          spells = { 1293527 }
        },
        {
          ["do"] = "learn",
          spells = { 20906 }
        },
        {
          ["do"] = "info",
          note = { de = "Letzte Ränge aller Schüsse lernen.", en = "Learn the final ranks of all shots." }
        },
        {
          ["do"] = "skip",
          note = { de = "Zieht den Gegner auf dich (Bedrohung). Beim Leveln hält dein Begleiter die Gegner; nützlich erst in Gruppen.", en = "Draws the enemy to you (threat). While leveling your pet holds the enemies; only useful in groups." },
          spells = { 15632 }
        }
      }
    }
  },
  petAbilities = {
    {
      level = 10,
      items = {
        {
          ["do"] = "learn",
          note = { de = "Erst lernst du die Fähigkeit selbst: beim Tierausbilder für Geld oder beim Zähmen. Danach bringst du sie deinem Begleiter in der Wildtierausbildung bei; erst das kostet seine Ausbildungspunkte.", en = "First you learn the ability yourself: from the pet trainer for money, or by taming. Then you teach it to your pet in Beast Training; only that costs its training points." },
          spells = { 2649 }
        },
        {
          ["do"] = "learn",
          spells = { 14916 }
        },
        {
          ["do"] = "learn",
          spells = { 4187 }
        },
        {
          ["do"] = "learn",
          spells = { 24545 }
        },
        {
          ["do"] = "optional",
          spells = { 17253 }
        },
        {
          ["do"] = "optional",
          spells = { 17255 }
        },
        {
          ["do"] = "optional",
          spells = { 16827 }
        },
        {
          ["do"] = "optional",
          spells = { 16828 }
        }
      }
    },
    {
      level = 12,
      items = {
        {
          ["do"] = "learn",
          spells = { 4188 }
        },
        {
          ["do"] = "learn",
          spells = { 24549 }
        }
      }
    },
    {
      level = 16,
      items = {
        {
          ["do"] = "optional",
          spells = { 17256 }
        },
        {
          ["do"] = "optional",
          spells = { 16829 }
        }
      }
    },
    {
      level = 18,
      items = {
        {
          ["do"] = "learn",
          spells = { 4189 }
        },
        {
          ["do"] = "learn",
          spells = { 24550 }
        }
      }
    },
    {
      level = 20,
      items = {
        {
          ["do"] = "learn",
          spells = { 14917 }
        },
        {
          ["do"] = "optional",
          spells = { 24493 }
        },
        {
          ["do"] = "optional",
          spells = { 23992 }
        },
        {
          ["do"] = "optional",
          spells = { 24446 }
        },
        {
          ["do"] = "optional",
          spells = { 24492 }
        },
        {
          ["do"] = "optional",
          spells = { 24488 }
        }
      }
    },
    {
      level = 24,
      items = {
        {
          ["do"] = "learn",
          spells = { 4190 }
        },
        {
          ["do"] = "learn",
          spells = { 24551 }
        },
        {
          ["do"] = "optional",
          spells = { 17257 }
        },
        {
          ["do"] = "optional",
          spells = { 16830 }
        }
      }
    },
    {
      level = 30,
      items = {
        {
          ["do"] = "learn",
          spells = { 14918 }
        },
        {
          ["do"] = "learn",
          spells = { 4191 }
        },
        {
          ["do"] = "learn",
          spells = { 24552 }
        },
        {
          ["do"] = "optional",
          spells = { 24497 }
        },
        {
          ["do"] = "optional",
          spells = { 24439 }
        },
        {
          ["do"] = "optional",
          spells = { 24447 }
        },
        {
          ["do"] = "optional",
          spells = { 24502 }
        },
        {
          ["do"] = "optional",
          spells = { 24505 }
        }
      }
    },
    {
      level = 32,
      items = {
        {
          ["do"] = "optional",
          spells = { 17258 }
        },
        {
          ["do"] = "optional",
          spells = { 16831 }
        }
      }
    },
    {
      level = 36,
      items = {
        {
          ["do"] = "learn",
          spells = { 4192 }
        },
        {
          ["do"] = "learn",
          spells = { 24553 }
        }
      }
    },
    {
      level = 40,
      items = {
        {
          ["do"] = "learn",
          spells = { 14919 }
        },
        {
          ["do"] = "optional",
          spells = { 24500 }
        },
        {
          ["do"] = "optional",
          spells = { 24444 }
        },
        {
          ["do"] = "optional",
          spells = { 24448 }
        },
        {
          ["do"] = "optional",
          spells = { 24503 }
        },
        {
          ["do"] = "optional",
          spells = { 24506 }
        },
        {
          ["do"] = "optional",
          spells = { 17259 }
        },
        {
          ["do"] = "optional",
          spells = { 16832 }
        }
      }
    },
    {
      level = 42,
      items = {
        {
          ["do"] = "learn",
          spells = { 4193 }
        },
        {
          ["do"] = "learn",
          spells = { 24554 }
        }
      }
    },
    {
      level = 48,
      items = {
        {
          ["do"] = "learn",
          spells = { 4194 }
        },
        {
          ["do"] = "learn",
          spells = { 24555 }
        },
        {
          ["do"] = "optional",
          spells = { 17260 }
        },
        {
          ["do"] = "optional",
          spells = { 3010 }
        }
      }
    },
    {
      level = 50,
      items = {
        {
          ["do"] = "learn",
          spells = { 14920 }
        },
        {
          ["do"] = "optional",
          spells = { 24501 }
        },
        {
          ["do"] = "optional",
          spells = { 24445 }
        },
        {
          ["do"] = "optional",
          spells = { 24449 }
        },
        {
          ["do"] = "optional",
          spells = { 24504 }
        },
        {
          ["do"] = "optional",
          spells = { 24507 }
        }
      }
    },
    {
      level = 54,
      items = {
        {
          ["do"] = "learn",
          spells = { 5041 }
        },
        {
          ["do"] = "learn",
          spells = { 24629 }
        }
      }
    },
    {
      level = 56,
      items = {
        {
          ["do"] = "optional",
          spells = { 17261 }
        },
        {
          ["do"] = "optional",
          spells = { 3009 }
        }
      }
    },
    {
      level = 60,
      items = {
        {
          ["do"] = "learn",
          spells = { 14921 }
        },
        {
          ["do"] = "learn",
          spells = { 5042 }
        },
        {
          ["do"] = "learn",
          spells = { 24630 }
        }
      }
    }
  },
  macros = {
    {
      key = "M01",
      level = 1,
      name = { de = "Autoschuss", en = "Auto Shot" },
      body = "#showtooltip\n/targetenemy [noexists][dead][help]\n/cast !{spell:75}",
      note = { de = "Autoschuss. Nimmt den nächsten Gegner ins Ziel, falls keiner gewählt ist, und startet den Autoschuss, ohne ihn bei erneutem Drücken versehentlich abzuschalten. (Makro für Forever noch nicht im Spiel bestätigt.)" }
    },
    {
      key = "M02",
      level = 1,
      name = { de = "Nahkampf", en = "Melee" },
      body = "#showtooltip\n/startattack\n/cast {spell:2973}",
      note = { de = "Nahkampf. Startet den normalen Nahkampfangriff und setzt Raptorstoß, damit der Jäger im Nahkampf nie nur danebensteht. Für Gegner, die bis an dich herankommen (tote Zone bis 8 Meter)." }
    },
    {
      key = "M03",
      level = 6,
      name = { de = "Mal", en = "Mark" },
      body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {spell:1130}",
      note = { de = "Mal des Jägers (Mausziel). Setzt das Mal auf den Gegner unter dem Mauszeiger, sonst auf das aktuelle Ziel, ohne das Ziel zu wechseln." }
    },
    {
      key = "M04",
      level = 10,
      name = { de = "Tier", en = "Pet" },
      body = "/petattack [nomod]\n/petfollow [mod:shift]",
      note = { de = "Tier angreifen / zurückrufen. Ein Knopf für das Tier: normal drücken schickt es auf das Ziel, mit gedrückter Umschalttaste kommt es zurück. (Makro für Forever noch nicht im Spiel bestätigt.)" },
      icon = 132161 -- Symbol von „Tier rufen“ (FileDataID aus tools/guides/gamedata.json)
    },
    {
      key = "M05",
      level = 20,
      name = { de = "Schuss", en = "Shot" },
      body = "#showtooltip\n/cast [mod:shift] {spell:2643}; {spell:19434}",
      note = { de = "Schuss (Gezielter Schuss / Mehrfachschuss). Normal Gezielter Schuss gegen ein Ziel, mit Umschalttaste Mehrfachschuss gegen Gruppen. Passt, weil beide dieselbe Abklingzeit teilen. (Makro für Forever noch nicht im Spiel bestätigt.)" }
    },
    {
      key = "M06",
      level = 20,
      name = { de = "Fallen", en = "Traps" },
      body = "#showtooltip\n/cast [mod:shift] {spell:13795}; {spell:1499}",
      note = { de = "Fallen. Normal Eiskältefalle zum Festsetzen, mit Umschalttaste Feuerbrandfalle für Schaden. Fallen gehen auch im Kampf. (Makro für Forever noch nicht im Spiel bestätigt.)" }
    },
    {
      key = "M07",
      level = 20,
      name = { de = "Aspekte", en = "Aspects" },
      body = "#showtooltip\n/cast [combat] !{spell:13165}; !{spell:5118}",
      note = { de = "Aspekte (Reisen / Kampf). Außerhalb des Kampfes Gepard zum schnellen Laufen, im Kampf Falke für Schaden. Wer mit aktivem Gepard getroffen wird, ist kurz benommen: beim Kampfbeginn einmal drücken. (Makro für Forever noch nicht im Spiel bestätigt.)" }
    },
    {
      key = "M08",
      level = 28,
      name = { de = "Fallen", en = "Traps" },
      body = "#showtooltip\n/cast [mod:ctrl] {spell:13809}; [mod:shift] {spell:13795}; {spell:1499}",
      note = { de = "Fallen-Makro erweitern. Ersetzt M06: das bestehende Fallen-Makro einfach durch diesen Text ersetzen. Zusätzlich mit Strg-Taste die Frostfalle zum Verlangsamen von Gruppen. Optional ab Stufe 34: Sprengfalle statt Feuerbrandfalle auf die Umschalttaste. (Makro für Forever noch nicht im Spiel bestätigt.)" },
      replaces = "M06"
    },
    {
      key = "M09",
      level = 30,
      name = { de = "Totstellen", en = "Feign" },
      body = "#showtooltip {spell:5384}\n/petfollow [mod:ctrl]\n/cast {spell:5384}",
      note = { de = "Totstellen. Wirft die Gegner ab; mit Strg-Taste wird das Tier zugleich zurückgerufen, damit es die Gegner nicht zurückholt. (Makro für Forever noch nicht im Spiel bestätigt.)" }
    }
  },
  tips = {
    {
      level = 9,
      text = { de = "Bis 4 erst Gegner umhauen, dann Quests annehmen. Raptorstoß nur im Notfall, ab 8 Erschütternder Schuss zum Abstandhalten." }
    },
    {
      level = 16,
      text = { de = "Begleiter 2–3 Treffer machen lassen, dann schießen. Feuerbrandfalle vor dem Ziehen legen." }
    },
    {
      level = 20,
      text = { de = "M02 (Nahkampf) darf jetzt aus der Hauptleiste raus: Fallen und Rückzug halten den Abstand." }
    },
    {
      level = 24,
      text = { de = "Ab 20: Gezielter Schuss auf Einzelziele, Mehrfachschuss gegen Gruppen – beide teilen sich 6 Sek. Abklingzeit." }
    },
    {
      level = 29,
      text = { de = "Zwei Falken halten, erneuern kurz vor Ablauf. Arkaner Schuss nur dazwischen." }
    },
    {
      level = 39,
      text = { de = "Totstellen wirft Bedrohung ab. Wildtierdisziplin spart dir Trinkpausen." }
    },
    {
      level = 45,
      text = { de = "Zorn des Wildtiers + Schnellfeuer + Elunes Licht gleichzeitig auf schwere Gegner." }
    },
    {
      level = 55,
      text = { de = "Ab 46 Intelligenz mitnehmen (Sorgfältiges Zielen) und Trefferwertung sammeln." }
    },
    {
      level = 60,
      text = { de = "Mit 60: Einlullender Schuss lernen, beim Lehrer umskillen (Orientierung → Raserei 5/5 und Entfesselter Zorn 5/5)." }
    }
  },
  notes = {
    {
      title = { de = "Zelt am Lagerfeuer" },
      text = { de = "Ein Zelt (engl. Camp Tent) am Lagerfeuer füllt nach 1 Minute eine Blase erholte Erfahrung – im Gasthaus dauert das 8 Stunden." }
    },
    {
      title = { de = "Dungeons für Quests" },
      text = { de = "Dungeon-Erfahrung ist schwach, Dungeon-Quests geben gute Erfahrung. Mit Quests rein, nicht farmen." }
    },
    {
      title = { de = "Quests nicht aufheben" },
      text = { de = "Mit 60 gibt es in Forever kein Gold für Quest-Erfahrung – gleich abgeben." }
    },
    {
      title = { de = "Deine Werte = seine Werte" },
      text = { de = "Der Begleiter übernimmt 100 % deiner Krit-Chance, 10 % Angriffskraft, 30 % Rüstung." }
    },
    {
      title = { de = "Zwei Fallen" },
      text = { de = "Feuer- und Frostfallen haben getrennte Abklingzeiten und gehen im Kampf." }
    },
    {
      title = { de = "Rückzug" },
      text = { de = "Senkt Bedrohung doppelt so stark wie früher – im Dungeon früh drücken." }
    },
    {
      title = { de = "Falken zählen doppelt" },
      text = { de = "Entfesselter Zorn und Wildheit wirken auch auf die Falken." }
    },
    {
      title = { de = "Munition ohne Ingenieur" },
      text = { de = "Die besten Geschosse sind seit dem 10.11. handelbar – Auktionshaus." }
    },
    {
      title = { de = "Ausbildungspunkte reichen nicht für alles", en = "Training points don't cover everything" },
      text = { de = "Ein Begleiter auf Stufe 60 mit Treue 6 hat 300 Ausbildungspunkte. Allein die höchsten Ränge von Ausdauer (185) und Rüstung (150) kosten zusammen 335. Lern alle Ränge selbst, verteil die Punkte beim Begleiter nach Bedarf.", en = "A level 60 pet with loyalty 6 has 300 training points. The top ranks of Great Stamina (185) and Natural Armor (150) alone cost 335 together. Learn every rank yourself and spend your pet's points as needed." }
    },
    {
      title = { de = "Spurt gratis" },
      text = { de = "Tier mit Spurt zähmen, im Kampf nutzen bis „neuer Zauber erlernt“, dann weitergeben." }
    }
  }
})
