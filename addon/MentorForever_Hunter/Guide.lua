-- Mentor Forever: hunter guide (Beast Mastery, level 1 to 60).
-- This file is the guide's source. Edit it directly here; then run `python3 tests/run.py`.
-- Spell IDs: talentsforever.com (CC BY 4.0). Pet abilities: ranks and levels from MentorForever_Data/PetAbilities.lua
-- (talentsforever.com and Petopia Forever, see tools/data/build_pet_abilities.py).
MentorForever.RegisterGuide({
  format = "mentor-guide",
  version = 1,
  id = "hunter-bm-standard",
  class = "HUNTER",
  title = { de = "Jäger: Tierherrschaft 1–60", en = "Hunter: Beast Mastery 1–60", fr = "Chasseur : Maîtrise des bêtes 1–60", es = "Cazador: Dominio de bestias 1–60", pt = "Caçador: Domínio das Feras 1–60", ru = "Охотник: Повелитель зверей 1–60" },
  author = "DocCr0c",
  updated = "2026-12-01",
  game = "1.60.1.71139", -- rule W2: game version this guide is based on
  talents = {
    {
      key = "da",
      tree = 1,
      row = 1,
      col = 2,
      max = 5,
      name = { de = "Tödliche Aspekte", en = "Deadly Aspects", fr = "Aspects mortels", es = "Aspectos letales", pt = "Aspectos Mortais", ru = "Смертоносные духи" },
      spell = 19552,
      note = { de = "Mit Aspekt des Falken: 2 % Chance pro Rang (5/5: 10 %), dass ein Automatischer Schuss 12 Sek. lang +30 % Distanz-Angriffstempo auslöst. Dein stärkster Kampfbuff.", en = "With Aspect of the Hawk: 2% chance per rank (5/5: 10%) that an Auto Shot grants +30% ranged attack speed for 12 sec. Your strongest combat buff.", fr = "Avec Aspect du faucon : 2 % de chances par rang (5/5 : 10 %) qu’un Tir automatique donne +30 % de vitesse d’attaque à distance pendant 12 s. Votre meilleur bonus de combat.", es = "Con Aspecto del halcón: 2 % de probabilidad por rango (5/5: 10 %) de que un Tiro automático otorgue +30 % de velocidad de ataque a distancia durante 12 s. Tu mejor bonificación de combate.", pt = "Com Aspecto do Falcão: 2% de chance por grau (5/5: 10%) de um Tiro Automático conceder +30% de velocidade de ataque à distância por 12 s. Seu melhor bônus de combate.", ru = "С «Дух ястреба»: 2% за ранг (5/5: 10%), что «Автоматическая стрельба» даст +30% к скорости дальнего боя на 12 сек. Ваш сильнейший боевой эффект." }
    },
    {
      key = "et",
      tree = 1,
      row = 1,
      col = 3,
      max = 5,
      name = { de = "Belastbarkeit-Ausbildung", en = "Endurance Training", fr = "Entraînement à l'Endurance", es = "Entrenamiento en aguante", pt = "Treinamento de Resistência", ru = "Тренировка стойкости" },
      spell = 19583,
      note = { de = "+3 % Gesundheit und Rüstung des Begleiters pro Rang (5/5: +15 %).", en = "+3% pet health and armor per rank (5/5: +15%).", fr = "+3 % de points de vie et d’armure du familier par rang (5/5 : +15 %).", es = "+3 % de salud y armadura de la mascota por rango (5/5: +15 %).", pt = "+3% de vida e armadura do ajudante por grau (5/5: +15%).", ru = "+3% к здоровью и броне питомца за ранг (5/5: +15%)." }
    },
    {
      key = "ff",
      tree = 1,
      row = 2,
      col = 1,
      max = 2,
      name = { de = "Konzentriertes Feuer", en = "Focused Fire", fr = "Feu focalisé", es = "Fuego enfocado", pt = "Fogo Focalizado", ru = "Направленный огонь" },
      spell = 1223755,
      note = { de = "+1 % Schaden pro Rang für dich und deinen Begleiter, solange er aktiv ist (2/2: +2 %).", en = "+1% damage per rank for you and your pet while it is active (2/2: +2%).", fr = "+1 % de dégâts par rang pour vous et votre familier tant qu’il est présent (2/2 : +2 %).", es = "+1 % de daño por rango para ti y tu mascota mientras esté activa (2/2: +2 %).", pt = "+1% de dano por grau para você e seu ajudante enquanto ele estiver ativo (2/2: +2%).", ru = "+1% к урону за ранг для вас и питомца, пока он призван (2/2: +2%)." }
    },
    {
      key = "iam",
      tree = 1,
      row = 2,
      col = 2,
      max = 3,
      name = { de = "Verb. Aspekt des Affen", en = "Improved Aspect of the Monkey", fr = "Aspect du singe amélioré", es = "Aspecto del Mono mejorado", pt = "Aspecto do Macaco Aprimorado", ru = "Улучшенный дух обезьяны" },
      spell = 19549,
      note = { de = "Mehr Ausweichen mit Aspekt des Affen. Nicht im Pfad.", en = "More dodge with Aspect of the Monkey. Not in this build.", fr = "Plus d’esquive avec Aspect du singe. Pas dans ce parcours.", es = "Más esquiva con Aspecto del mono. No está en esta ruta.", pt = "Mais esquiva com Aspecto do Macaco. Fora desta rota.", ru = "Больше уклонения с «Дух обезьяны». Не входит в этот путь." }
    },
    {
      key = "irp",
      tree = 1,
      row = 2,
      col = 3,
      max = 2,
      name = { de = "Verb. Tier wiederbeleben", en = "Improved Revive Pet", fr = "Ressusciter le familier amélioré", es = "Revivir mascota mejorado", pt = "Reviver Ajudante Aprimorado", ru = "Улучшенное воскрешение питомца" },
      spell = 24443,
      note = { de = "2/2: Tier wiederbeleben 6 Sek. schneller, 40 % billiger, Begleiter kommt mit 30 % mehr Gesundheit zurück.", en = "2/2: Revive Pet 6 sec faster and 40% cheaper; your pet comes back with 30% more health.", fr = "2/2 : Ressusciter le familier 6 s plus rapide et 40 % moins cher ; le familier revient avec 30 % de vie en plus.", es = "2/2: Revivir mascota 6 s más rápido y un 40 % más barato; la mascota vuelve con un 30 % más de salud.", pt = "2/2: Reviver Ajudante 6 s mais rápido e 40% mais barato; o ajudante volta com 30% a mais de vida.", ru = "2/2: «Воскрешение питомца» на 6 сек. быстрее и на 40% дешевле; питомец возвращается с +30% здоровья." }
    },
    {
      key = "pf",
      tree = 1,
      row = 3,
      col = 1,
      max = 2,
      name = { de = "Orientierung", en = "Pathfinding", fr = "Science des chemins", es = "Encontrar camino", pt = "Desbravamento", ru = "Знание троп" },
      spell = 19559,
      note = { de = "+6 % Tempo mit Aspekt des Geparden und des Rudels (2/2). Im Raid unnötig.", en = "+6% speed with Aspect of the Cheetah and Aspect of the Pack (2/2). Not needed in raids.", fr = "+6 % de vitesse avec Aspect du guépard et Aspect de la meute (2/2). Inutile en raid.", es = "+6 % de velocidad con Aspecto del guepardo y Aspecto de la manada (2/2). Innecesario en banda.", pt = "+6% de velocidade com Aspecto do Guepardo e Aspecto da Matilha (2/2). Desnecessário em raide.", ru = "+6% к скорости с «Дух гепарда» и «Дух стаи» (2/2). В рейде не нужно." }
    },
    {
      key = "bs",
      tree = 1,
      row = 3,
      col = 2,
      max = 1,
      name = { de = "Erhöhte Tiergeschwindigkeit", en = "Bestial Swiftness", fr = "Rapidité bestiale", es = "Rapidez de bestias", pt = "Rapidez Bestial", ru = "Звериная стремительность" },
      spell = 19596,
      note = { de = "Begleiter läuft 30 % schneller – in Forever auch in Gebäuden. Voraussetzung für Einschüchterung.", en = "Your pet runs 30% faster, in Forever indoors too. Required for Intimidation.", fr = "Le familier court 30 % plus vite, dans Forever aussi en intérieur. Requis pour Intimidation.", es = "La mascota corre un 30 % más rápido, en Forever también en interiores. Requisito para Intimidación.", pt = "O ajudante corre 30% mais rápido, no Forever também em ambientes fechados. Requisito para Intimidação.", ru = "Питомец бегает на 30% быстрее, в Forever и в помещениях. Нужен для «Устрашение»." }
    },
    {
      key = "uf",
      tree = 1,
      row = 3,
      col = 3,
      max = 5,
      name = { de = "Entfesselter Zorn", en = "Unleashed Fury", fr = "Fureur libérée", es = "Furia desatada", pt = "Fúria Liberada", ru = "Неудержимое неистовство" },
      spell = 19616,
      note = { de = "+3 % Schaden pro Rang für Begleiter und Falken (5/5: +15 %).", en = "+3% damage per rank for your pet and hawks (5/5: +15%).", fr = "+3 % de dégâts par rang pour le familier et les faucons (5/5 : +15 %).", es = "+3 % de daño por rango para la mascota y los halcones (5/5: +15 %).", pt = "+3% de dano por grau para o ajudante e os falcões (5/5: +15%).", ru = "+3% к урону за ранг для питомца и соколов (5/5: +15%)." }
    },
    {
      key = "imp",
      tree = 1,
      row = 4,
      col = 1,
      max = 2,
      name = { de = "Verb. Tier heilen", en = "Improved Mend Pet", fr = "Guérison du familier améliorée", es = "Sanar mascota mejorado", pt = "Curar Ajudante Aprimorado", ru = "Улучшенное лечение питомца" },
      spell = 19572,
      note = { de = "Tier heilen billiger, Chance Debuffs zu entfernen. Nicht im Pfad.", en = "Cheaper Mend Pet with a chance to remove debuffs. Not in this build.", fr = "Guérison du familier moins cher, avec une chance de retirer des effets néfastes. Pas dans ce parcours.", es = "Sanar mascota más barato, con probabilidad de quitar perjuicios. No está en esta ruta.", pt = "Curar Ajudante mais barato, com chance de remover penalidades. Fora desta rota.", ru = "«Лечение питомца» дешевле, с шансом снять отрицательные эффекты. Не входит в этот путь." }
    },
    {
      key = "fer",
      tree = 1,
      row = 4,
      col = 3,
      max = 5,
      name = { de = "Wildheit", en = "Ferocity", fr = "Ferocité", es = "Ferocidad", pt = "Ferocidade", ru = "Свирепость" },
      spell = 19598,
      note = { de = "+2 % kritische Trefferchance pro Rang für Begleiter und Falken (5/5: +10 %). Voraussetzung für Raserei.", en = "+2% critical strike chance per rank for your pet and hawks (5/5: +10%). Required for Frenzy.", fr = "+2 % de chances de coup critique par rang pour le familier et les faucons (5/5 : +10 %). Requis pour Frénésie.", es = "+2 % de probabilidad de golpe crítico por rango para la mascota y los halcones (5/5: +10 %). Requisito para Frenesí.", pt = "+2% de chance de acerto crítico por grau para o ajudante e os falcões (5/5: +10%). Requisito para Frenesi.", ru = "+2% к шансу крит. удара за ранг для питомца и соколов (5/5: +10%). Нужен для «Бешенство»." }
    },
    {
      key = "hawk",
      tree = 1,
      row = 4,
      col = 4,
      max = 1,
      name = { de = "Falke beschwören", en = "Summon Hawk", fr = "Invocation de faucon", es = "Invocar halcón", pt = "Evocar Falcão", ru = "Призыв ястреба" },
      spell = 1293241,
      note = { de = "Bis zu zwei Falken greifen 18 Sek. lang an. Teilt die Abklingzeit mit Arkaner Schuss. Seit dem 10.11. rund 80 % stärker. Ränge 2–4 beim Lehrer (36, 48, 60).", en = "Up to two hawks attack for 18 sec. Shares its cooldown with Arcane Shot. About 80% stronger since 10 Nov. Ranks 2–4 from the trainer (36, 48, 60).", fr = "Jusqu’à deux faucons attaquent pendant 18 s. Partage son temps de recharge avec Tir des arcanes. Environ 80 % plus fort depuis le 10/11. Rangs 2 à 4 chez le maître (36, 48, 60).", es = "Hasta dos halcones atacan durante 18 s. Comparte tiempo de reutilización con Tiro Arcano. Alrededor de un 80 % más fuerte desde el 10/11. Rangos 2–4 con el instructor (36, 48, 60).", pt = "Até dois falcões atacam por 18 s. Divide a recarga com Tiro Arcano. Cerca de 80% mais forte desde 10/11. Graus 2–4 com o instrutor (36, 48, 60).", ru = "До двух соколов атакуют 18 сек. Общее восстановление с «Чародейский выстрел». С 10.11 примерно на 80% сильнее. Ранги 2–4 у учителя (36, 48, 60)." }
    },
    {
      key = "sb",
      tree = 1,
      row = 5,
      col = 1,
      max = 2,
      name = { de = "Geistbande", en = "Spirit Bond", fr = "Engagement spirituel", es = "Vínculo de espíritu", pt = "Vínculo Espiritual", ru = "Узы духа" },
      spell = 19578,
      note = { de = "Regeneration für dich und den Begleiter. Nicht im Pfad.", en = "Regeneration for you and your pet. Not in this build.", fr = "Régénération pour vous et votre familier. Pas dans ce parcours.", es = "Regeneración para ti y tu mascota. No está en esta ruta.", pt = "Regeneração para você e seu ajudante. Fora desta rota.", ru = "Восстановление для вас и питомца. Не входит в этот путь." }
    },
    {
      key = "int",
      tree = 1,
      row = 5,
      col = 2,
      max = 1,
      name = { de = "Einschüchterung", en = "Intimidation", fr = "Intimidation", es = "Intimidación", pt = "Intimidação", ru = "Устрашение" },
      spell = 19577,
      note = { de = "Nächster Begleitertreffer betäubt 3 Sek. und hat +100 % Krit-Chance. Erzeugt viel Bedrohung. Voraussetzung für Zorn des Wildtiers.", en = "Your pet’s next hit stuns for 3 sec and has +100% critical chance. Causes a lot of threat. Required for Bestial Wrath.", fr = "Le prochain coup du familier étourdit 3 s et a +100 % de chances de critique. Génère beaucoup de menace. Requis pour Courroux bestial.", es = "El siguiente golpe de la mascota aturde 3 s y tiene +100 % de probabilidad de crítico. Genera mucha amenaza. Requisito para Ira de bestias.", pt = "O próximo golpe do ajudante atordoa por 3 s e tem +100% de chance de crítico. Gera muita ameaça. Requisito para Ira Bestial.", ru = "Следующий удар питомца оглушает на 3 сек. и имеет +100% к шансу крит. удара. Создает много угрозы. Нужен для «Звериный гнев»." }
    },
    {
      key = "bd",
      tree = 1,
      row = 5,
      col = 4,
      max = 2,
      name = { de = "Wildtierdisziplin", en = "Bestial Discipline", fr = "Discipline bestiale", es = "Disciplina de bestias", pt = "Disciplina das Feras", ru = "Беспрекословное послушание" },
      spell = 19590,
      note = { de = "2/2: 50 % deiner Manaregeneration läuft beim Zaubern weiter, Begleiter +20 % Fokus. Spürbar weniger Trinkpausen.", en = "2/2: 50% of your mana regeneration continues while casting, pet +20% focus. Noticeably fewer drink breaks.", fr = "2/2 : 50 % de votre régénération de mana continue pendant l’incantation, familier +20 % de focalisation. Nettement moins de pauses pour boire.", es = "2/2: el 50 % de tu regeneración de maná continúa al lanzar hechizos, mascota +20 % de enfoque. Muchas menos pausas para beber.", pt = "2/2: 50% da sua regeneração de mana continua ao lançar feitiços, ajudante +20% de foco. Bem menos pausas para beber.", ru = "2/2: 50% восполнения маны продолжается во время заклинаний, питомец +20% концентрации. Заметно меньше пауз на питье." }
    },
    {
      key = "fr",
      tree = 1,
      row = 6,
      col = 3,
      max = 5,
      name = { de = "Raserei", en = "Frenzy", fr = "Frénésie", es = "Frenesí", pt = "Frenesi", ru = "Бешенство" },
      spell = 19621,
      note = { de = "Nach einem Begleiter-Krit 20 % Chance pro Rang auf +30 % Angriffstempo für 8 Sek. Rang 4 = 80 %, laut Icy Veins fast immer aktiv; 5/5 = 100 %.", en = "After a pet critical hit, 20% chance per rank for +30% attack speed for 8 sec. Rank 4 = 80%, almost always active according to Icy Veins; 5/5 = 100%.", fr = "Après un critique du familier, 20 % de chances par rang d’obtenir +30 % de vitesse d’attaque pendant 8 s. Rang 4 = 80 %, presque toujours actif selon Icy Veins ; 5/5 = 100 %.", es = "Tras un crítico de la mascota, 20 % de probabilidad por rango de +30 % de velocidad de ataque durante 8 s. Rango 4 = 80 %, casi siempre activo según Icy Veins; 5/5 = 100 %.", pt = "Após um crítico do ajudante, 20% de chance por grau de +30% de velocidade de ataque por 8 s. Grau 4 = 80%, quase sempre ativo segundo a Icy Veins; 5/5 = 100%.", ru = "После крит. удара питомца 20% за ранг получить +30% к скорости атаки на 8 сек. Ранг 4 = 80%, по данным Icy Veins почти всегда активно; 5/5 = 100%." }
    },
    {
      key = "bw",
      tree = 1,
      row = 7,
      col = 2,
      max = 1,
      name = { de = "Zorn des Wildtiers", en = "Bestial Wrath", fr = "Courroux bestial", es = "Ira de bestias", pt = "Ira Bestial", ru = "Звериный гнев" },
      spell = 19574,
      note = { de = "Begleiter macht 18 Sek. lang 50 % mehr Schaden. Mit Schnellfeuer und Elunes Licht zünden.", en = "Your pet deals 50% more damage for 18 sec. Use together with Rapid Fire and Elune's Light.", fr = "Le familier inflige 50 % de dégâts en plus pendant 18 s. À utiliser avec Tir rapide et Lumière d’Élune.", es = "La mascota inflige un 50 % más de daño durante 18 s. Úsalo junto con Fuego rápido y Luz de Elune.", pt = "O ajudante causa 50% mais dano por 18 s. Use junto com Tiro Rápido e Luz de Eluna.", ru = "Питомец наносит на 50% больше урона 18 сек. Использовать вместе с «Быстрая стрельба» и «Свет Элуны»." }
    },
    {
      key = "he",
      tree = 2,
      row = 1,
      col = 1,
      max = 3,
      name = { de = "Falkenauge", en = "Hawk Eye", fr = "Oeil de faucon", es = "Ojo de águila", pt = "Olho de Águia", ru = "Глаз ястреба" },
      spell = 19498,
      note = { de = "Mehr Reichweite. Nicht im Pfad.", en = "More range. Not in this build.", fr = "Plus de portée. Pas dans ce parcours.", es = "Más alcance. No está en esta ruta.", pt = "Mais alcance. Fora desta rota.", ru = "Больше дальность. Не входит в этот путь." }
    },
    {
      key = "ics",
      tree = 2,
      row = 1,
      col = 2,
      max = 5,
      name = { de = "Verb. erschütternder Schuss", en = "Improved Concussive Shot", fr = "Trait de choc amélioré", es = "Disparo de concusión mejorado", pt = "Tiro de Concussão Aprimorado", ru = "Улучшенный контузящий выстрел" },
      spell = 19407,
      note = { de = "Betäubungschance. Nicht im Pfad.", en = "Chance to stun. Not in this build.", fr = "Chance d’étourdir. Pas dans ce parcours.", es = "Probabilidad de aturdir. No está en esta ruta.", pt = "Chance de atordoar. Fora desta rota.", ru = "Шанс оглушить. Не входит в этот путь." }
    },
    {
      key = "la",
      tree = 2,
      row = 1,
      col = 3,
      max = 5,
      name = { de = "Tödliche Angriffe", en = "Lethal Attacks", fr = "Attaques mortelles", es = "Ataques letales", pt = "Ataques Letais", ru = "Смертоносные атаки" },
      spell = 19426,
      note = { de = "+1 % kritische Trefferchance pro Rang für alle Angriffe.", en = "+1% critical strike chance per rank for all attacks.", fr = "+1 % de chances de coup critique par rang pour toutes les attaques.", es = "+1 % de probabilidad de golpe crítico por rango para todos los ataques.", pt = "+1% de chance de acerto crítico por grau para todos os ataques.", ru = "+1% к шансу крит. удара за ранг для всех атак." }
    },
    {
      key = "ist",
      tree = 2,
      row = 2,
      col = 1,
      max = 3,
      name = { de = "Verb. Stiche und Bisse", en = "Improved Stings", fr = "Morsures et piqûres améliorées", es = "Picaduras mejoradas", pt = "Picadas Aprimoradas", ru = "Смертельные укусы" },
      spell = 1310661,
      note = { de = "Stärkerer Schlangenbiss, kürzere Abklingzeit für Vipernbiss.", en = "Stronger Serpent Sting, shorter cooldown for Viper Sting.", fr = "Morsure de serpent plus puissante, temps de recharge réduit pour Morsure de vipère.", es = "Aguijón de serpiente más fuerte, menos tiempo de reutilización para Picadura de víbora.", pt = "Picada de Serpente mais forte, recarga menor para Picada de Víbora.", ru = "Сильнее «Укус змеи», меньше время восстановления «Жало гадюки»." }
    },
    {
      key = "eff",
      tree = 2,
      row = 2,
      col = 2,
      max = 5,
      name = { de = "Effizienz", en = "Efficiency", fr = "Efficacité", es = "Eficacia", pt = "Eficiência", ru = "Эффективность" },
      spell = 19416,
      note = { de = "Schüsse, Stiche und Nahkampffähigkeiten bis 15 % billiger. Alternative für sehr lange Kämpfe.", en = "Shots, stings and melee abilities up to 15% cheaper. An alternative for very long fights.", fr = "Tirs, piqûres et techniques de mêlée jusqu’à 15 % moins chers. Une alternative pour les combats très longs.", es = "Disparos, picaduras y habilidades cuerpo a cuerpo hasta un 15 % más baratos. Alternativa para combates muy largos.", pt = "Disparos, ferroadas e habilidades corpo a corpo até 15% mais baratos. Alternativa para lutas muito longas.", ru = "Выстрелы, укусы и приемы ближнего боя до 15% дешевле. Вариант для очень долгих боев." }
    },
    {
      key = "ca",
      tree = 2,
      row = 2,
      col = 3,
      max = 5,
      name = { de = "Sorgfältiges Zielen", en = "Careful Aim", fr = "Visée minutieuse", es = "Afinar la puntería", pt = "Mira Cuidadosa", ru = "Верная цель" },
      spell = 1223984,
      note = { de = "Wandelt bis 100 % deiner Intelligenz in Angriffskraft um. Ab jetzt Intelligenz mitnehmen.", en = "Turns up to 100% of your Intellect into attack power. From now on, pick up Intellect.", fr = "Convertit jusqu’à 100 % de votre Intelligence en puissance d’attaque. Désormais, prenez de l’Intelligence.", es = "Convierte hasta el 100 % de tu intelecto en poder de ataque. A partir de ahora, recoge intelecto.", pt = "Converte até 100% do seu Intelecto em poder de ataque. A partir de agora, pegue Intelecto.", ru = "Превращает до 100% интеллекта в силу атаки. С этого момента собирайте интеллект." }
    },
    {
      key = "rk",
      tree = 2,
      row = 3,
      col = 1,
      max = 2,
      name = { de = "Schneller Tod", en = "Rapid Killing", fr = "Tueur rapide", es = "Matanza rápida", pt = "Matança Veloz", ru = "Быстрые убийства" },
      spell = 415405,
      note = { de = "Kürzere Abklingzeit für Schnellfeuer, Bonus auf den nächsten Schuss nach einem Kill.", en = "Shorter cooldown for Rapid Fire, bonus on your next shot after a kill.", fr = "Temps de recharge réduit pour Tir rapide, bonus au prochain tir après une victime.", es = "Menos tiempo de reutilización para Fuego rápido, bonificación al siguiente disparo tras una muerte.", pt = "Recarga menor para Tiro Rápido, bônus no próximo disparo após um abate.", ru = "Меньше время восстановления «Быстрая стрельба», бонус к следующему выстрелу после убийства." }
    },
    {
      key = "ias",
      tree = 2,
      row = 3,
      col = 2,
      max = 5,
      name = { de = "Verb. arkaner Schuss", en = "Improved Arcane Shot", fr = "Tir des arcanes amélioré", es = "Disparo Arcano mejorado", pt = "Tiro Arcano Aprimorado", ru = "Улучшенный чародейский выстрел" },
      spell = 19454,
      note = { de = "Kürzere Abklingzeit für Arkaner Schuss. Nicht im Pfad.", en = "Shorter cooldown for Arcane Shot. Not in this build.", fr = "Temps de recharge réduit pour Tir des arcanes. Pas dans ce parcours.", es = "Menos tiempo de reutilización para Tiro Arcano. No está en esta ruta.", pt = "Recarga menor para Tiro Arcano. Fora desta rota.", ru = "Меньше время восстановления «Чародейский выстрел». Не входит в этот путь." }
    },
    {
      key = "lw",
      tree = 2,
      row = 3,
      col = 4,
      max = 1,
      name = { de = "Einsamer Wolf", en = "Lone Wolf", fr = "Loup solitaire", es = "Lobo solitario", pt = "Lobo Solitário", ru = "Одинокий волк" },
      spell = 415370,
      note = { de = "+20 % Schaden ohne Begleiter – nichts für Tierherrschaft.", en = "+20% damage without a pet, not for Beast Mastery.", fr = "+20 % de dégâts sans familier, rien pour la Maîtrise des bêtes.", es = "+20 % de daño sin mascota, nada para Dominio de bestias.", pt = "+20% de dano sem ajudante, nada para Domínio das Feras.", ru = "+20% к урону без питомца, не для повелителя зверей." }
    },
    {
      key = "rr",
      tree = 2,
      row = 5,
      col = 1,
      max = 2,
      name = { de = "Rasche Erholung", en = "Rapid Recuperation", fr = "Recouvrement rapide", es = "Recuperación rápida", pt = "Recuperação Veloz", ru = "Быстрая концентрация" },
      spell = 1223987,
      note = { de = "Nach Schlangenbiss läuft 15 Sek. lang Manaregeneration beim Zaubern weiter. Setzt Schneller Tod voraus. Nicht im Pfad.", en = "After Serpent Sting, mana regeneration continues while casting for 15 sec. Requires Rapid Killing. Not in this build.", fr = "Après Morsure de serpent, la régénération de mana continue pendant l’incantation durant 15 s. Requiert Tueur rapide. Pas dans ce parcours.", es = "Tras Aguijón de serpiente, la regeneración de maná continúa al lanzar hechizos durante 15 s. Requiere Matanza rápida. No está en esta ruta.", pt = "Após Picada de Serpente, a regeneração de mana continua ao lançar feitiços por 15 s. Requer Matança Veloz. Fora desta rota.", ru = "После «Укус змеи» восполнение маны 15 сек. продолжается во время заклинаний. Требует «Быстрые убийства». Не входит в этот путь." }
    },
    {
      key = "ta",
      tree = 2,
      row = 4,
      col = 2,
      max = 1,
      name = { de = "Aura des Volltreffers", en = "Trueshot Aura", fr = "Aura de précision", es = "Aura de disparo certero", pt = "Aura de Tiro Certeiro", ru = "Аура меткого выстрела" },
      spell = 1299346,
      note = { de = "Distanz-Angriffskraft für Gruppe und Schlachtzug (45 m). Ränge 2–4 sofort beim Lehrer kaufen, Rang 5 auf 60.", en = "Ranged attack power for party and raid (45 yd). Buy ranks 2–4 from the trainer right away, rank 5 at 60.", fr = "Puissance d’attaque à distance pour le groupe et le raid (45 m). Achetez tout de suite les rangs 2 à 4 chez le maître, le rang 5 au niveau 60.", es = "Poder de ataque a distancia para grupo y banda (45 m). Compra los rangos 2–4 al instructor enseguida, el rango 5 a nivel 60.", pt = "Poder de ataque à distância para grupo e raide (45 m). Compre os graus 2–4 com o instrutor logo, o grau 5 no nível 60.", ru = "Сила атаки дальнего боя для группы и рейда (45 м). Ранги 2–4 сразу купить у учителя, ранг 5 на 60-м." }
    },
    {
      key = "ms",
      tree = 2,
      row = 4,
      col = 3,
      max = 5,
      name = { de = "Todbringende Schüsse", en = "Mortal Shots", fr = "Coups mortels", es = "Disparos mortales", pt = "Tiros Mortais", ru = "Смертоносные выстрелы" },
      spell = 19485,
      note = { de = "+6 % kritischer Schadensbonus pro Rang für alle Distanzfähigkeiten (5/5: +30 %).", en = "+6% critical damage bonus per rank for all ranged abilities (5/5: +30%).", fr = "+6 % de bonus aux dégâts critiques par rang pour toutes les techniques à distance (5/5 : +30 %).", es = "+6 % de bonificación al daño crítico por rango para todas las habilidades a distancia (5/5: +30 %).", pt = "+6% de bônus de dano crítico por grau para todas as habilidades à distância (5/5: +30%).", ru = "+6% к урону крит. ударов за ранг для всех приемов дальнего боя (5/5: +30%)." }
    },
    {
      key = "bar",
      tree = 2,
      row = 5,
      col = 3,
      max = 3,
      name = { de = "Sperrfeuer", en = "Barrage", fr = "Barrage", es = "Aluvión", pt = "Barragem", ru = "Заградительный огонь" },
      spell = 19461,
      note = { de = "+5 % Schaden pro Rang für Mehrfachschuss, Gezielter Schuss und Salve. Nicht im Pfad.", en = "+5% damage per rank for Multi-Shot, Aimed Shot and Volley. Not in this build.", fr = "+5 % de dégâts par rang pour Flèches multiples, Visée et Salve. Pas dans ce parcours.", es = "+5 % de daño por rango para Multidisparo, Tiro de puntería y Lluvia. No está en esta ruta.", pt = "+5% de dano por grau para Tiro Múltiplo, Tiro Certo e Salva. Fora desta rota.", ru = "+5% к урону за ранг для «Залп», «Прицельный выстрел» и «Град стрел». Не входит в этот путь." }
    },
    {
      key = "ss",
      tree = 2,
      row = 5,
      col = 4,
      max = 1,
      name = { de = "Streuschuss", en = "Scatter Shot", fr = "Flèche de dispersion", es = "Disparo disperso", pt = "Tiro de Dispersão", ru = "Дезориентирующий выстрел" },
      spell = 19503,
      note = { de = "Kontrollschuss. Nicht im Pfad.", en = "Crowd-control shot. Not in this build.", fr = "Tir de contrôle. Pas dans ce parcours.", es = "Disparo de control. No está en esta ruta.", pt = "Disparo de controle. Fora desta rota.", ru = "Выстрел контроля. Не входит в этот путь." }
    },
    {
      key = "rws",
      tree = 2,
      row = 6,
      col = 3,
      max = 5,
      name = { de = "Distanzwaffen-Spezialisierung", en = "Ranged Weapon Specialization", fr = "Spécialisation Armes à distance", es = "Especialización en armas a distancia", pt = "Especialização em Arma de Longo Alcance", ru = "Специализация на оружии дальнего боя" },
      spell = 19507,
      note = { de = "+1 % Fernkampfschaden pro Rang (5/5: +5 %). Nicht im Pfad.", en = "+1% ranged damage per rank (5/5: +5%). Not in this build.", fr = "+1 % de dégâts à distance par rang (5/5 : +5 %). Pas dans ce parcours.", es = "+1 % de daño a distancia por rango (5/5: +5 %). No está en esta ruta.", pt = "+1% de dano à distância por grau (5/5: +5%). Fora desta rota.", ru = "+1% к урону дальнего боя за ранг (5/5: +5%). Не входит в этот путь." }
    },
    {
      key = "snp",
      tree = 2,
      row = 7,
      col = 2,
      max = 1,
      name = { de = "Heckenschützenschuss", en = "Sniper Shot", fr = "Tir de précision", es = "Disparo de francotirador", pt = "Tiro de Franco-atirador", ru = "Снайперский выстрел" },
      spell = 1310687,
      note = { de = "Schuss mit 4 Sek. Wirkzeit und 45 m Reichweite. Setzt Aura des Volltreffers voraus. Nicht im Pfad.", en = "A shot with a 4 sec cast and 45 yd range. Requires Trueshot Aura. Not in this build.", fr = "Tir avec 4 s d’incantation et 45 m de portée. Requiert Aura de précision. Pas dans ce parcours.", es = "Disparo con 4 s de lanzamiento y 45 m de alcance. Requiere Aura de disparo certero. No está en esta ruta.", pt = "Disparo com 4 s de lançamento e 45 m de alcance. Requer Aura de Tiro Certeiro. Fora desta rota.", ru = "Выстрел с подготовкой 4 сек. и дальностью 45 м. Требует «Аура меткого выстрела». Не входит в этот путь." }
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
          note = { de = "Begleiter-Quest: Danach kannst du Tiere zähmen.", en = "Pet quest: afterwards you can tame beasts.", fr = "Quête du familier : ensuite, vous pouvez dompter des bêtes.", es = "Misión de mascota: después puedes domar bestias.", pt = "Missão do ajudante: depois você pode domar feras.", ru = "Задание на питомца: после него можно приручать зверей." },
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
          note = { de = "Zieht den Gegner auf dich (Bedrohung). Beim Leveln hält dein Begleiter die Gegner; nützlich erst in Gruppen.", en = "Draws the enemy to you (threat). While leveling your pet holds the enemies; only useful in groups.", fr = "Attire l’ennemi sur vous (menace). En montée de niveau, votre familier retient les ennemis ; utile seulement en groupe.", es = "Atrae al enemigo hacia ti (amenaza). Al subir de nivel, tu mascota retiene a los enemigos; solo es útil en grupo.", pt = "Atrai o inimigo para você (ameaça). Ao upar, seu ajudante segura os inimigos; útil só em grupo.", ru = "Переключает врага на вас (угроза). При прокачке врагов держит питомец; полезно только в группе." },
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
          note = { de = "Nur nutzbar, nachdem der Gegner ausgewichen ist; im Nahkampf, den der Guide meidet. Spart Gold.", en = "Only usable after the enemy dodged, in melee, which the guide avoids. Saves gold.", fr = "Utilisable seulement après une esquive de l’ennemi, en mêlée, que le guide évite. Économise de l’or.", es = "Solo se puede usar después de que el enemigo esquive, cuerpo a cuerpo, algo que la guía evita. Ahorra oro.", pt = "Só pode ser usado depois que o inimigo se esquiva, no corpo a corpo, que o guia evita. Economiza ouro.", ru = "Работает только после уклонения врага, в ближнем бою, которого руководство избегает. Экономит золото." },
          spells = { 1495 }
        },
        {
          ["do"] = "skip",
          note = { de = "Nahkampf nur im Notfall; die frühen Ränge reichen dafür. Höhere Ränge kosten Gold für wenig Nutzen.", en = "Melee only in emergencies; the early ranks are enough for that. Higher ranks cost gold for little benefit.", fr = "La mêlée seulement en urgence ; les premiers rangs suffisent. Les rangs supérieurs coûtent de l’or pour peu d’effet.", es = "Cuerpo a cuerpo solo en emergencias; los primeros rangos bastan. Los rangos altos cuestan oro para poco beneficio.", pt = "Corpo a corpo só em emergência; os primeiros graus bastam. Graus maiores custam ouro para pouco benefício.", ru = "Ближний бой только в крайнем случае; первых рангов хватает. Высшие ранги стоят золота при малой пользе." },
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
          note = { de = "Zieht den Gegner auf dich (Bedrohung). Beim Leveln hält dein Begleiter die Gegner; nützlich erst in Gruppen.", en = "Draws the enemy to you (threat). While leveling your pet holds the enemies; only useful in groups.", fr = "Attire l’ennemi sur vous (menace). En montée de niveau, votre familier retient les ennemis ; utile seulement en groupe.", es = "Atrae al enemigo hacia ti (amenaza). Al subir de nivel, tu mascota retiene a los enemigos; solo es útil en grupo.", pt = "Atrai o inimigo para você (ameaça). Ao upar, seu ajudante segura os inimigos; útil só em grupo.", ru = "Переключает врага на вас (угроза). При прокачке врагов держит питомец; полезно только в группе." },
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
          note = { de = "Es wirkt nur ein Stich je Jäger; der Guide setzt beim Leveln auf Schlangenbiss für Schaden.", en = "Only one sting per hunter can be active; the guide uses Serpent Sting for damage while leveling.", fr = "Une seule piqûre par chasseur à la fois ; en montée de niveau, le guide mise sur Morsure de serpent pour les dégâts.", es = "Solo puede haber una picadura por cazador; al subir de nivel, la guía usa Aguijón de serpiente para el daño.", pt = "Só uma ferroada por caçador fica ativa; ao upar, o guia usa Picada de Serpente para dano.", ru = "Действует только один укус от охотника; при прокачке руководство использует «Укус змеи» для урона." },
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
          note = { de = "Nahkampf nur im Notfall; die frühen Ränge reichen dafür. Höhere Ränge kosten Gold für wenig Nutzen.", en = "Melee only in emergencies; the early ranks are enough for that. Higher ranks cost gold for little benefit.", fr = "La mêlée seulement en urgence ; les premiers rangs suffisent. Les rangs supérieurs coûtent de l’or pour peu d’effet.", es = "Cuerpo a cuerpo solo en emergencias; los primeros rangos bastan. Los rangos altos cuestan oro para poco beneficio.", pt = "Corpo a corpo só em emergência; os primeiros graus bastam. Graus maiores custam ouro para pouco benefício.", ru = "Ближний бой только в крайнем случае; первых рангов хватает. Высшие ранги стоят золота при малой пользе." },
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
          note = { de = "Zieht den Gegner auf dich (Bedrohung). Beim Leveln hält dein Begleiter die Gegner; nützlich erst in Gruppen.", en = "Draws the enemy to you (threat). While leveling your pet holds the enemies; only useful in groups.", fr = "Attire l’ennemi sur vous (menace). En montée de niveau, votre familier retient les ennemis ; utile seulement en groupe.", es = "Atrae al enemigo hacia ti (amenaza). Al subir de nivel, tu mascota retiene a los enemigos; solo es útil en grupo.", pt = "Atrai o inimigo para você (ameaça). Ao upar, seu ajudante segura os inimigos; útil só em grupo.", ru = "Переключает врага на вас (угроза). При прокачке врагов держит питомец; полезно только в группе." },
          spells = { 15629 }
        },
        {
          ["do"] = "skip",
          note = { de = "Nur nutzbar, nachdem der Gegner ausgewichen ist; im Nahkampf, den der Guide meidet. Spart Gold.", en = "Only usable after the enemy dodged, in melee, which the guide avoids. Saves gold.", fr = "Utilisable seulement après une esquive de l’ennemi, en mêlée, que le guide évite. Économise de l’or.", es = "Solo se puede usar después de que el enemigo esquive, cuerpo a cuerpo, algo que la guía evita. Ahorra oro.", pt = "Só pode ser usado depois que o inimigo se esquiva, no corpo a corpo, que o guia evita. Economiza ouro.", ru = "Работает только после уклонения врага, в ближнем бою, которого руководство избегает. Экономит золото." },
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
          note = { de = "Nahkampf nur im Notfall; die frühen Ränge reichen dafür. Höhere Ränge kosten Gold für wenig Nutzen.", en = "Melee only in emergencies; the early ranks are enough for that. Higher ranks cost gold for little benefit.", fr = "La mêlée seulement en urgence ; les premiers rangs suffisent. Les rangs supérieurs coûtent de l’or pour peu d’effet.", es = "Cuerpo a cuerpo solo en emergencias; los primeros rangos bastan. Los rangos altos cuestan oro para poco beneficio.", pt = "Corpo a corpo só em emergência; os primeiros graus bastam. Graus maiores custam ouro para pouco benefício.", ru = "Ближний бой только в крайнем случае; первых рангов хватает. Высшие ранги стоят золота при малой пользе." },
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
          note = { de = "Zieht den Gegner auf dich (Bedrohung). Beim Leveln hält dein Begleiter die Gegner; nützlich erst in Gruppen.", en = "Draws the enemy to you (threat). While leveling your pet holds the enemies; only useful in groups.", fr = "Attire l’ennemi sur vous (menace). En montée de niveau, votre familier retient les ennemis ; utile seulement en groupe.", es = "Atrae al enemigo hacia ti (amenaza). Al subir de nivel, tu mascota retiene a los enemigos; solo es útil en grupo.", pt = "Atrai o inimigo para você (ameaça). Ao upar, seu ajudante segura os inimigos; útil só em grupo.", ru = "Переключает врага на вас (угроза). При прокачке врагов держит питомец; полезно только в группе." },
          spells = { 15630 }
        },
        {
          ["do"] = "skip",
          note = { de = "Nahkampf nur im Notfall; die frühen Ränge reichen dafür. Höhere Ränge kosten Gold für wenig Nutzen.", en = "Melee only in emergencies; the early ranks are enough for that. Higher ranks cost gold for little benefit.", fr = "La mêlée seulement en urgence ; les premiers rangs suffisent. Les rangs supérieurs coûtent de l’or pour peu d’effet.", es = "Cuerpo a cuerpo solo en emergencias; los primeros rangos bastan. Los rangos altos cuestan oro para poco beneficio.", pt = "Corpo a corpo só em emergência; os primeiros graus bastam. Graus maiores custam ouro para pouco benefício.", ru = "Ближний бой только в крайнем случае; первых рангов хватает. Высшие ранги стоят золота при малой пользе." },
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
          note = { de = "Nur nutzbar, nachdem der Gegner ausgewichen ist; im Nahkampf, den der Guide meidet. Spart Gold.", en = "Only usable after the enemy dodged, in melee, which the guide avoids. Saves gold.", fr = "Utilisable seulement après une esquive de l’ennemi, en mêlée, que le guide évite. Économise de l’or.", es = "Solo se puede usar después de que el enemigo esquive, cuerpo a cuerpo, algo que la guía evita. Ahorra oro.", pt = "Só pode ser usado depois que o inimigo se esquiva, no corpo a corpo, que o guia evita. Economiza ouro.", ru = "Работает только после уклонения врага, в ближнем бою, которого руководство избегает. Экономит золото." },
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
          note = { de = "Nahkampf nur im Notfall; die frühen Ränge reichen dafür. Höhere Ränge kosten Gold für wenig Nutzen.", en = "Melee only in emergencies; the early ranks are enough for that. Higher ranks cost gold for little benefit.", fr = "La mêlée seulement en urgence ; les premiers rangs suffisent. Les rangs supérieurs coûtent de l’or pour peu d’effet.", es = "Cuerpo a cuerpo solo en emergencias; los primeros rangos bastan. Los rangos altos cuestan oro para poco beneficio.", pt = "Corpo a corpo só em emergência; os primeiros graus bastam. Graus maiores custam ouro para pouco benefício.", ru = "Ближний бой только в крайнем случае; первых рангов хватает. Высшие ранги стоят золота при малой пользе." },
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
          note = { de = "Klassenquest abholen.", en = "Pick up the class quest.", fr = "Prenez la quête de classe.", es = "Recoge la misión de clase.", pt = "Pegue a missão de classe.", ru = "Возьмите классовое задание." }
        },
        {
          ["do"] = "skip",
          note = { de = "Zieht den Gegner auf dich (Bedrohung). Beim Leveln hält dein Begleiter die Gegner; nützlich erst in Gruppen.", en = "Draws the enemy to you (threat). While leveling your pet holds the enemies; only useful in groups.", fr = "Attire l’ennemi sur vous (menace). En montée de niveau, votre familier retient les ennemis ; utile seulement en groupe.", es = "Atrae al enemigo hacia ti (amenaza). Al subir de nivel, tu mascota retiene a los enemigos; solo es útil en grupo.", pt = "Atrai o inimigo para você (ameaça). Ao upar, seu ajudante segura os inimigos; útil só em grupo.", ru = "Переключает врага на вас (угроза). При прокачке врагов держит питомец; полезно только в группе." },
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
          note = { de = "Nahkampf nur im Notfall; die frühen Ränge reichen dafür. Höhere Ränge kosten Gold für wenig Nutzen.", en = "Melee only in emergencies; the early ranks are enough for that. Higher ranks cost gold for little benefit.", fr = "La mêlée seulement en urgence ; les premiers rangs suffisent. Les rangs supérieurs coûtent de l’or pour peu d’effet.", es = "Cuerpo a cuerpo solo en emergencias; los primeros rangos bastan. Los rangos altos cuestan oro para poco beneficio.", pt = "Corpo a corpo só em emergência; os primeiros graus bastam. Graus maiores custam ouro para pouco benefício.", ru = "Ближний бой только в крайнем случае; первых рангов хватает. Высшие ранги стоят золота при малой пользе." },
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
          note = { de = "Nur nutzbar, nachdem der Gegner ausgewichen ist; im Nahkampf, den der Guide meidet. Spart Gold.", en = "Only usable after the enemy dodged, in melee, which the guide avoids. Saves gold.", fr = "Utilisable seulement après une esquive de l’ennemi, en mêlée, que le guide évite. Économise de l’or.", es = "Solo se puede usar después de que el enemigo esquive, cuerpo a cuerpo, algo que la guía evita. Ahorra oro.", pt = "Só pode ser usado depois que o inimigo se esquiva, no corpo a corpo, que o guia evita. Economiza ouro.", ru = "Работает только после уклонения врага, в ближнем бою, которого руководство избегает. Экономит золото." },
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
          note = { de = "Letzte Ränge aller Schüsse lernen.", en = "Learn the final ranks of all shots.", fr = "Apprenez les derniers rangs de tous les tirs.", es = "Aprende los últimos rangos de todos los disparos.", pt = "Aprenda os últimos graus de todos os disparos.", ru = "Изучите последние ранги всех выстрелов." }
        },
        {
          ["do"] = "skip",
          note = { de = "Zieht den Gegner auf dich (Bedrohung). Beim Leveln hält dein Begleiter die Gegner; nützlich erst in Gruppen.", en = "Draws the enemy to you (threat). While leveling your pet holds the enemies; only useful in groups.", fr = "Attire l’ennemi sur vous (menace). En montée de niveau, votre familier retient les ennemis ; utile seulement en groupe.", es = "Atrae al enemigo hacia ti (amenaza). Al subir de nivel, tu mascota retiene a los enemigos; solo es útil en grupo.", pt = "Atrai o inimigo para você (ameaça). Ao upar, seu ajudante segura os inimigos; útil só em grupo.", ru = "Переключает врага на вас (угроза). При прокачке врагов держит питомец; полезно только в группе." },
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
          note = { de = "Erst lernst du die Fähigkeit selbst: beim Tierausbilder für Geld oder beim Zähmen. Danach bringst du sie deinem Begleiter in der Wildtierausbildung bei; erst das kostet seine Ausbildungspunkte.", en = "First you learn the ability yourself: from the pet trainer for money, or by taming. Then you teach it to your pet in Beast Training; only that costs its training points.", fr = "Vous apprenez d’abord la technique vous-même : chez le dresseur de familiers contre de l’or, ou en domptant. Ensuite, vous l’enseignez à votre familier dans le Dressage des bêtes ; seul cela coûte ses points de dressage.", es = "Primero aprendes la habilidad tú: con el instructor de mascotas pagando oro, o domando. Después se la enseñas a tu mascota en Adiestramiento de bestias; solo eso cuesta sus puntos de adiestramiento.", pt = "Primeiro você aprende a habilidade: com o instrutor de ajudantes por ouro, ou domando. Depois ensina ao ajudante no Treinamento de Feras; só isso custa os pontos de treinamento dele.", ru = "Сначала вы сами изучаете способность: у дрессировщика за золото или при приручении. Затем обучаете ей питомца в «Дрессировке»; только это тратит его очки обучения." },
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
      name = { de = "Autoschuss", en = "Auto Shot", fr = "Tir auto", es = "Tiro auto", pt = "Tiro auto", ru = "Авто" },
      body = "#showtooltip\n/targetenemy [noexists][dead][help]\n/cast !{spell:75}",
      note = { de = "Autoschuss. Nimmt den nächsten Gegner ins Ziel, falls keiner gewählt ist, und startet den Autoschuss, ohne ihn bei erneutem Drücken versehentlich abzuschalten.", en = "Auto Shot. Targets the nearest enemy if none is selected and starts Auto Shot without turning it off by accident when pressed again.", fr = "Tir auto. Cible l’ennemi le plus proche si aucun n’est sélectionné et lance Tir automatique sans l’arrêter par erreur en appuyant de nouveau.", es = "Tiro automático. Selecciona al enemigo más cercano si no hay ninguno y activa Tiro automático sin desactivarlo por error al pulsar otra vez.", pt = "Tiro automático. Mira o inimigo mais próximo se nenhum estiver selecionado e inicia Tiro Automático sem desligar por engano ao apertar de novo.", ru = "Автовыстрел. Берет в цель ближайшего врага, если цели нет, и включает «Автоматическая стрельба», не выключая его случайно при повторном нажатии." }
    },
    {
      key = "M02",
      level = 1,
      name = { de = "Nahkampf", en = "Melee", fr = "Mêlée", es = "Cuerpo a cuerpo", pt = "Corpo a corpo", ru = "Ближний" },
      body = "#showtooltip\n/startattack\n/cast {spell:2973}",
      note = { de = "Nahkampf. Startet den normalen Nahkampfangriff und setzt Raptorstoß, damit der Jäger im Nahkampf nie nur danebensteht. Für Gegner, die bis an dich herankommen (tote Zone bis 8 Meter).", en = "Melee. Starts your normal melee attack and uses Raptor Strike, so you never just stand there in melee. For enemies that reach you (dead zone up to 8 yards).", fr = "Mêlée. Lance l’attaque de mêlée normale et utilise Attaque du raptor, pour ne jamais rester sans rien faire au contact. Pour les ennemis qui arrivent jusqu’à vous (zone morte jusqu’à 8 mètres).", es = "Cuerpo a cuerpo. Inicia el ataque cuerpo a cuerpo normal y usa Golpe de raptor, para que nunca te quedes parado en melé. Para enemigos que llegan hasta ti (zona muerta de hasta 8 metros).", pt = "Corpo a corpo. Inicia o ataque corpo a corpo normal e usa Golpe do Raptor, para você nunca ficar parado no corpo a corpo. Para inimigos que chegam até você (zona morta de até 8 metros).", ru = "Ближний бой. Начинает обычную атаку и применяет «Удар ящера», чтобы охотник не стоял без дела вблизи. Для врагов, которые подошли вплотную (мертвая зона до 8 м)." }
    },
    {
      key = "M03",
      level = 6,
      name = { de = "Mal", en = "Mark", fr = "Marque", es = "Marca", pt = "Marca", ru = "Метка" },
      body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {spell:1130}",
      note = { de = "Mal des Jägers (Mausziel). Setzt das Mal auf den Gegner unter dem Mauszeiger, sonst auf das aktuelle Ziel, ohne das Ziel zu wechseln.", en = "Hunter's Mark (mouseover). Puts the mark on the enemy under your mouse pointer, otherwise on your current target, without changing targets.", fr = "Marque du chasseur (survol). Place la marque sur l’ennemi sous le curseur, sinon sur la cible actuelle, sans changer de cible.", es = "Marca del cazador (cursor). Pone la marca en el enemigo bajo el cursor, si no en tu objetivo actual, sin cambiar de objetivo.", pt = "Marca do Caçador (cursor). Coloca a marca no inimigo sob o cursor, senão no alvo atual, sem trocar de alvo.", ru = "«Метка охотника» (под курсором). Ставит метку на врага под курсором, иначе на текущую цель, не меняя цель." }
    },
    {
      key = "M04",
      level = 10,
      name = { de = "Tier", en = "Pet", fr = "Familier", es = "Mascota", pt = "Ajudante", ru = "Питомец" },
      body = "/petattack [nomod]\n/petfollow [mod:shift]",
      note = { de = "Tier angreifen / zurückrufen. Ein Knopf für das Tier: normal drücken schickt es auf das Ziel, mit gedrückter Umschalttaste kommt es zurück.", en = "Pet attack / follow. One button for your pet: a normal press sends it at the target, with Shift held it comes back.", fr = "Attaque / rappel du familier. Un seul bouton : un appui normal l’envoie sur la cible, avec Maj enfoncée il revient.", es = "Atacar / volver mascota. Un botón para la mascota: pulsar normal la envía al objetivo, con Mayús pulsada vuelve.", pt = "Atacar / chamar ajudante. Um botão para o ajudante: apertar normal manda ele ao alvo, com Shift pressionado ele volta.", ru = "Атака / отзыв питомца. Одна кнопка: обычное нажатие отправляет его на цель, с зажатым Shift он возвращается." },
      icon = 132161 -- icon of "Call Pet" (FileDataID from tools/guides/gamedata.json)
    },
    {
      key = "M05",
      level = 20,
      name = { de = "Schuss", en = "Shot", fr = "Tir", es = "Disparo", pt = "Disparo", ru = "Выстрел" },
      body = "#showtooltip\n/cast [mod:shift] {spell:2643}; {spell:19434}",
      -- Internal: macro not yet tested in the game (as of 2026-12-01).
      note = { de = "Schuss (Gezielter Schuss / Mehrfachschuss). Normal Gezielter Schuss gegen ein Ziel, mit Umschalttaste Mehrfachschuss gegen Gruppen. Passt, weil beide dieselbe Abklingzeit teilen.", en = "Shot (Aimed Shot / Multi-Shot). Normally Aimed Shot on one target, with Shift Multi-Shot against groups. Works because both share the same cooldown.", fr = "Tir (Visée / Flèches multiples). Normalement Visée sur une cible, avec Maj Flèches multiples contre les groupes. Fonctionne car les deux partagent le même temps de recharge.", es = "Disparo (Tiro de puntería / Multidisparo). Normalmente Tiro de puntería contra un objetivo, con Mayús Multidisparo contra grupos. Funciona porque ambos comparten tiempo de reutilización.", pt = "Disparo (Tiro Certo / Tiro Múltiplo). Normalmente Tiro Certo em um alvo, com Shift Tiro Múltiplo contra grupos. Funciona porque ambos dividem a mesma recarga.", ru = "Выстрел («Прицельный выстрел» / «Залп»). Обычно «Прицельный выстрел» по одной цели, с Shift «Залп» по группе. Подходит, потому что у них общее восстановление." }
    },
    {
      key = "M06",
      level = 20,
      name = { de = "Fallen", en = "Traps", fr = "Pièges", es = "Trampas", pt = "Armadilhas", ru = "Ловушки" },
      body = "#showtooltip\n/cast [mod:shift] {spell:13795}; {spell:1499}",
      -- Internal: macro not yet tested in the game (as of 2026-12-01).
      note = { de = "Fallen. Normal Eiskältefalle zum Festsetzen, mit Umschalttaste Feuerbrandfalle für Schaden. Fallen gehen auch im Kampf.", en = "Traps. Normally Freezing Trap to hold an enemy, with Shift Immolation Trap for damage. Traps work in combat too.", fr = "Pièges. Normalement Piège givrant pour immobiliser, avec Maj Piège d'Immolation pour les dégâts. Les pièges fonctionnent aussi en combat.", es = "Trampas. Normalmente Trampa congelante para inmovilizar, con Mayús Trampa de inmolación para hacer daño. Las trampas también funcionan en combate.", pt = "Armadilhas. Normalmente Armadilha Congelante para prender, com Shift Armadilha Imolante para dano. Armadilhas funcionam em combate também.", ru = "Ловушки. Обычно «Замораживающая ловушка», чтобы обездвижить, с Shift «Обжигающая ловушка» для урона. Ловушки работают и в бою." }
    },
    {
      key = "M07",
      level = 20,
      name = { de = "Aspekte", en = "Aspects", fr = "Aspects", es = "Aspectos", pt = "Aspectos", ru = "Дух" },
      body = "#showtooltip\n/cast [combat] !{spell:13165}; !{spell:5118}",
      -- Internal: macro not yet tested in the game (as of 2026-12-01).
      note = { de = "Aspekte (Reisen / Kampf). Außerhalb des Kampfes Gepard zum schnellen Laufen, im Kampf Falke für Schaden. Wer mit aktivem Gepard getroffen wird, ist kurz benommen: beim Kampfbeginn einmal drücken.", en = "Aspects (travel / combat). Out of combat Aspect of the Cheetah to run fast, in combat Aspect of the Hawk for damage. If you are hit with the cheetah active you are dazed: press once when the fight starts.", fr = "Aspects (voyage / combat). Hors combat Aspect du guépard pour courir vite, en combat Aspect du faucon pour les dégâts. Touché avec le guépard actif, vous êtes hébété : appuyez une fois au début du combat.", es = "Aspectos (viaje / combate). Fuera de combate Aspecto del guepardo para correr rápido, en combate Aspecto del halcón para hacer daño. Si te golpean con el guepardo activo quedas aturdido: pulsa una vez al empezar el combate.", pt = "Aspectos (viagem / combate). Fora de combate Aspecto do Guepardo para correr rápido, em combate Aspecto do Falcão para dano. Quem é atingido com o guepardo ativo fica tonto: aperte uma vez no início da luta.", ru = "Дух (путь / бой). Вне боя «Дух гепарда» для быстрого бега, в бою «Дух ястреба» для урона. Под ударом с гепардом вы теряете ориентацию: нажмите один раз в начале боя." }
    },
    {
      key = "M08",
      level = 28,
      name = { de = "Fallen", en = "Traps", fr = "Pièges", es = "Trampas", pt = "Armadilhas", ru = "Ловушки" },
      body = "#showtooltip\n/cast [mod:ctrl] {spell:13809}; [mod:shift] {spell:13795}; {spell:1499}",
      -- Internal: macro not yet tested in the game (as of 2026-12-01).
      note = { de = "Fallen-Makro erweitern. Ersetzt M06: das bestehende Fallen-Makro einfach durch diesen Text ersetzen. Zusätzlich mit Strg-Taste die Frostfalle zum Verlangsamen von Gruppen. Optional ab Stufe 34: Sprengfalle statt Feuerbrandfalle auf die Umschalttaste.", en = "Extend the trap macro. Replaces M06: just replace the existing trap macro with this text. Adds Frost Trap with Ctrl to slow groups. Optional from level 34: Explosive Trap instead of Immolation Trap on Shift.", fr = "Étendre la macro des pièges. Remplace M06 : remplacez simplement la macro existante par ce texte. Ajoute Piège de givre avec Ctrl pour ralentir les groupes. Facultatif dès le niveau 34 : Piège explosif au lieu de Piège d'Immolation sur Maj.", es = "Ampliar la macro de trampas. Sustituye a M06: reemplaza la macro de trampas existente por este texto. Añade Trampa de Escarcha con Ctrl para ralentizar grupos. Opcional desde nivel 34: Trampa explosiva en lugar de Trampa de inmolación con Mayús.", pt = "Ampliar a macro de armadilhas. Substitui M06: troque a macro de armadilhas existente por este texto. Acrescenta Armadilha Gélida com Ctrl para desacelerar grupos. Opcional a partir do nível 34: Armadilha Explosiva em vez de Armadilha Imolante no Shift.", ru = "Расширить макрос ловушек. Заменяет M06: просто замените текст старого макроса этим. С Ctrl добавляется «Ледяная ловушка» для замедления групп. По желанию с 34-го: «Взрывная ловушка» вместо «Обжигающая ловушка» на Shift." },
      replaces = "M06"
    },
    {
      key = "M09",
      level = 30,
      name = { de = "Totstellen", en = "Feign", fr = "Mort feinte", es = "Fingir muerte", pt = "Fingir morte", ru = "Смерть" },
      body = "#showtooltip {spell:5384}\n/petfollow [mod:ctrl]\n/cast {spell:5384}",
      -- Internal: macro not yet tested in the game (as of 2026-12-01).
      note = { de = "Totstellen. Wirft die Gegner ab; mit Strg-Taste wird das Tier zugleich zurückgerufen, damit es die Gegner nicht zurückholt.", en = "Feign Death. Drops your enemies; with Ctrl your pet is called back at the same time so it doesn’t pull them back.", fr = "Feindre la mort. Vous débarrasse des ennemis ; avec Ctrl, le familier est rappelé en même temps pour qu’il ne les ramène pas.", es = "Fingir muerte. Te quita a los enemigos; con Ctrl la mascota vuelve a la vez para que no los atraiga de nuevo.", pt = "Fingir de Morto. Livra você dos inimigos; com Ctrl o ajudante é chamado de volta ao mesmo tempo para não puxá-los de novo.", ru = "«Притвориться мертвым». Сбрасывает врагов; с Ctrl питомец одновременно отзывается, чтобы не притянуть их обратно." }
    }
  },
  tips = {
    {
      level = 9,
      text = { de = "Bis 4 erst Gegner umhauen, dann Quests annehmen. Raptorstoß nur im Notfall, ab 8 Erschütternder Schuss zum Abstandhalten.", en = "Up to level 4, kill enemies first, then accept quests. Raptor Strike only in emergencies; from 8, Concussive Shot to keep your distance.", fr = "Jusqu’au niveau 4, tuez d’abord les ennemis, puis acceptez les quêtes. Attaque du raptor seulement en urgence ; dès 8, Trait de choc pour garder vos distances.", es = "Hasta nivel 4, primero mata enemigos y luego acepta misiones. Golpe de raptor solo en emergencias; desde 8, Disparo de concusión para mantener la distancia.", pt = "Até o nível 4, primeiro derrube inimigos e depois aceite missões. Golpe do Raptor só em emergência; a partir do 8, Tiro de Concussão para manter distância.", ru = "До 4-го уровня сначала бейте врагов, потом берите задания. «Удар ящера» только в крайнем случае; с 8-го «Шокирующий выстрел», чтобы держать дистанцию." }
    },
    {
      level = 16,
      text = { de = "Begleiter 2–3 Treffer machen lassen, dann schießen. Feuerbrandfalle vor dem Ziehen legen.", en = "Let your pet land 2–3 hits, then shoot. Lay an Immolation Trap before pulling.", fr = "Laissez votre familier frapper 2 ou 3 fois, puis tirez. Posez un Piège d'Immolation avant d’attirer.", es = "Deja que tu mascota dé 2–3 golpes y luego dispara. Coloca Trampa de inmolación antes de atraer.", pt = "Deixe o ajudante acertar 2–3 golpes e então atire. Coloque Armadilha Imolante antes de puxar.", ru = "Дайте питомцу нанести 2–3 удара, затем стреляйте. Ставьте «Обжигающая ловушка» перед тем, как агрить." }
    },
    {
      level = 20,
      text = { de = "M02 (Nahkampf) darf jetzt aus der Hauptleiste raus: Fallen und Rückzug halten den Abstand.", en = "M02 (Melee) can now leave your main bar: traps and Disengage keep your distance.", fr = "M02 (Mêlée) peut maintenant quitter votre barre principale : les pièges et Désengagement gardent la distance.", es = "M02 (Cuerpo a cuerpo) ya puede salir de tu barra principal: las trampas y Separación mantienen la distancia.", pt = "M02 (Corpo a corpo) já pode sair da barra principal: armadilhas e Desvencilhar mantêm a distância.", ru = "M02 (Ближний бой) теперь можно убрать с основной панели: ловушки и «Отрыв» держат дистанцию." }
    },
    {
      level = 24,
      text = { de = "Ab 20: Gezielter Schuss auf Einzelziele, Mehrfachschuss gegen Gruppen – beide teilen sich 6 Sek. Abklingzeit.", en = "From 20: Aimed Shot on single targets, Multi-Shot against groups; both share a 6 sec cooldown.", fr = "Dès 20 : Visée sur une cible, Flèches multiples contre les groupes ; les deux partagent 6 s de recharge.", es = "Desde 20: Tiro de puntería contra un objetivo, Multidisparo contra grupos; ambos comparten 6 s de reutilización.", pt = "A partir do 20: Tiro Certo em alvos únicos, Tiro Múltiplo contra grupos; ambos dividem 6 s de recarga.", ru = "С 20-го: «Прицельный выстрел» по одиночным целям, «Залп» по группам; у обоих общее восстановление 6 сек." }
    },
    {
      level = 29,
      text = { de = "Zwei Falken halten, erneuern kurz vor Ablauf. Arkaner Schuss nur dazwischen.", en = "Keep two hawks up and renew them just before they expire. Arcane Shot only in between.", fr = "Gardez deux faucons et renouvelez-les juste avant la fin. Tir des arcanes seulement entre-temps.", es = "Mantén dos halcones y renuévalos justo antes de que acaben. Tiro Arcano solo entre medias.", pt = "Mantenha dois falcões e renove pouco antes de acabarem. Tiro Arcano só entre um e outro.", ru = "Держите двух соколов и обновляйте их перед окончанием. «Чародейский выстрел» только в промежутках." }
    },
    {
      level = 39,
      text = { de = "Totstellen wirft Bedrohung ab. Wildtierdisziplin spart dir Trinkpausen.", en = "Feign Death drops threat. Bestial Discipline saves you drink breaks.", fr = "Feindre la mort supprime la menace. Discipline bestiale vous évite des pauses pour boire.", es = "Fingir muerte quita la amenaza. Disciplina de bestias te ahorra pausas para beber.", pt = "Fingir de Morto elimina a ameaça. Disciplina das Feras poupa pausas para beber.", ru = "«Притвориться мертвым» сбрасывает угрозу. «Беспрекословное послушание» экономит паузы на питье." }
    },
    {
      level = 45,
      text = { de = "Zorn des Wildtiers + Schnellfeuer + Elunes Licht gleichzeitig auf schwere Gegner.", en = "Bestial Wrath + Rapid Fire + Elune's Light at the same time on hard enemies.", fr = "Courroux bestial + Tir rapide + Lumière d’Élune en même temps contre les ennemis coriaces.", es = "Ira de bestias + Fuego rápido + Luz de Elune a la vez contra enemigos duros.", pt = "Ira Bestial + Tiro Rápido + Luz de Eluna ao mesmo tempo contra inimigos difíceis.", ru = "«Звериный гнев» + «Быстрая стрельба» + «Свет Элуны» одновременно против трудных врагов." }
    },
    {
      level = 55,
      text = { de = "Ab 46 Intelligenz mitnehmen (Sorgfältiges Zielen) und Trefferwertung sammeln.", en = "From 46, pick up Intellect (Careful Aim) and collect hit rating.", fr = "Dès 46, prenez de l’Intelligence (Visée minutieuse) et accumulez du score de toucher.", es = "Desde 46, recoge intelecto (Afinar la puntería) y acumula índice de golpe.", pt = "A partir do 46, pegue Intelecto (Mira Cuidadosa) e acumule índice de acerto.", ru = "С 46-го собирайте интеллект («Верная цель») и меткость." }
    },
    {
      level = 60,
      text = { de = "Mit 60: Einlullender Schuss lernen, beim Lehrer umskillen (Orientierung → Raserei 5/5 und Entfesselter Zorn 5/5).", en = "At 60: learn Tranquilizing Shot, respec at the trainer (Pathfinding → Frenzy 5/5 and Unleashed Fury 5/5).", fr = "Au niveau 60 : apprenez Tir tranquillisant, réinitialisez vos talents chez le maître (Science des chemins → Frénésie 5/5 et Fureur libérée 5/5).", es = "A nivel 60: aprende Disparo tranquilizante y reinicia talentos con el instructor (Encontrar camino → Frenesí 5/5 y Furia desatada 5/5).", pt = "No 60: aprenda Tiro Tranquilizante e redistribua talentos com o instrutor (Desbravamento → Frenesi 5/5 e Fúria Liberada 5/5).", ru = "На 60-м: изучите «Усмиряющий выстрел», сбросьте таланты у учителя («Знание троп» → «Бешенство» 5/5 и «Неудержимое неистовство» 5/5)." }
    }
  },
  notes = {
    {
      title = { de = "Zelt am Lagerfeuer", en = "Tent at the campfire", fr = "Tente près du feu de camp", es = "Tienda junto a la hoguera", pt = "Barraca junto à fogueira", ru = "Палатка у костра" },
      text = { de = "Ein Zelt (engl. Camp Tent) am Lagerfeuer füllt nach 1 Minute eine Blase erholte Erfahrung – im Gasthaus dauert das 8 Stunden.", en = "A Camp Tent at a campfire fills one bubble of rested experience after 1 minute; at an inn that takes 8 hours.", fr = "Une tente (Camp Tent en anglais) près d’un feu de camp remplit une bulle d’expérience reposée en 1 minute ; à l’auberge, il faut 8 heures.", es = "Una tienda (Camp Tent en inglés) junto a una hoguera llena una burbuja de experiencia de descanso en 1 minuto; en la posada tarda 8 horas.", pt = "Uma barraca (Camp Tent em inglês) junto a uma fogueira enche uma bolha de experiência de descanso em 1 minuto; na estalagem leva 8 horas.", ru = "Палатка (англ. Camp Tent) у костра за 1 минуту заполняет одно деление бонуса отдыха; в таверне на это уходит 8 часов." }
    },
    {
      title = { de = "Dungeons für Quests", en = "Dungeons for quests", fr = "Donjons pour les quêtes", es = "Mazmorras para misiones", pt = "Masmorras para missões", ru = "Подземелья ради заданий" },
      text = { de = "Dungeon-Erfahrung ist schwach, Dungeon-Quests geben gute Erfahrung. Mit Quests rein, nicht farmen.", en = "Dungeon experience is low, dungeon quests give good experience. Go in with quests, don’t farm.", fr = "L’expérience en donjon est faible, les quêtes de donjon en rapportent beaucoup. Entrez avec des quêtes, ne farmez pas.", es = "La experiencia en mazmorras es baja, las misiones de mazmorra dan buena experiencia. Entra con misiones, no farmees.", pt = "A experiência em masmorras é baixa, as missões de masmorra dão boa experiência. Entre com missões, não fique farmando.", ru = "Опыта в подземельях мало, а задания подземелий дают много. Идите туда с заданиями, не фармите." }
    },
    {
      title = { de = "Quests nicht aufheben", en = "Don’t save quests", fr = "Ne gardez pas les quêtes", es = "No guardes misiones", pt = "Não guarde missões", ru = "Не копите задания" },
      text = { de = "Mit 60 gibt es in Forever kein Gold für Quest-Erfahrung – gleich abgeben.", en = "At 60, Forever gives no gold for quest experience, so turn quests in right away.", fr = "Au niveau 60, Forever ne donne pas d’or pour l’expérience de quête : rendez les quêtes tout de suite.", es = "A nivel 60, Forever no da oro por la experiencia de misiones: entrégalas enseguida.", pt = "No nível 60, o Forever não dá ouro pela experiência de missões: entregue-as logo.", ru = "На 60-м Forever не дает золота за опыт заданий, сдавайте их сразу." }
    },
    {
      title = { de = "Deine Werte = seine Werte", en = "Your stats = its stats", fr = "Vos caractéristiques = les siennes", es = "Tus atributos = los suyos", pt = "Seus atributos = os dele", ru = "Ваши характеристики = его" },
      text = { de = "Der Begleiter übernimmt 100 % deiner Krit-Chance, 10 % Angriffskraft, 30 % Rüstung.", en = "Your pet gets 100% of your critical chance, 10% of your attack power and 30% of your armor.", fr = "Le familier reçoit 100 % de vos chances de critique, 10 % de votre puissance d’attaque et 30 % de votre armure.", es = "La mascota recibe el 100 % de tu probabilidad de crítico, el 10 % de tu poder de ataque y el 30 % de tu armadura.", pt = "O ajudante recebe 100% da sua chance de crítico, 10% do seu poder de ataque e 30% da sua armadura.", ru = "Питомец получает 100% вашего шанса крит. удара, 10% силы атаки и 30% брони." }
    },
    {
      title = { de = "Zwei Fallen", en = "Two traps", fr = "Deux pièges", es = "Dos trampas", pt = "Duas armadilhas", ru = "Две ловушки" },
      text = { de = "Feuer- und Frostfallen haben getrennte Abklingzeiten und gehen im Kampf.", en = "Fire and frost traps have separate cooldowns and work in combat.", fr = "Les pièges de feu et de givre ont des temps de recharge séparés et fonctionnent en combat.", es = "Las trampas de fuego y de escarcha tienen tiempos de reutilización separados y funcionan en combate.", pt = "Armadilhas de fogo e de gelo têm recargas separadas e funcionam em combate.", ru = "У огненных и ледяных ловушек раздельное восстановление, и они работают в бою." }
    },
    {
      title = { de = "Rückzug", en = "Disengage", fr = "Désengagement", es = "Separación", pt = "Desvencilhar", ru = "Отрыв" },
      text = { de = "Senkt Bedrohung doppelt so stark wie früher – im Dungeon früh drücken.", en = "Lowers threat twice as much as before; use it early in dungeons.", fr = "Réduit la menace deux fois plus qu’avant ; utilisez-le tôt en donjon.", es = "Reduce la amenaza el doble que antes; úsalo pronto en mazmorras.", pt = "Reduz a ameaça o dobro de antes; use cedo em masmorras.", ru = "Снижает угрозу вдвое сильнее, чем раньше; в подземельях жмите рано." }
    },
    {
      title = { de = "Falken zählen doppelt", en = "Hawks count twice", fr = "Les faucons comptent double", es = "Los halcones cuentan doble", pt = "Os falcões contam em dobro", ru = "Соколы считаются дважды" },
      text = { de = "Entfesselter Zorn und Wildheit wirken auch auf die Falken.", en = "Unleashed Fury and Ferocity also apply to the hawks.", fr = "Fureur libérée et Ferocité s’appliquent aussi aux faucons.", es = "Furia desatada y Ferocidad también afectan a los halcones.", pt = "Fúria Liberada e Ferocidade também afetam os falcões.", ru = "«Неудержимое неистовство» и «Свирепость» действуют и на соколов." }
    },
    {
      title = { de = "Munition ohne Ingenieur", en = "Ammo without Engineering", fr = "Munitions sans ingénierie", es = "Munición sin ingeniería", pt = "Munição sem engenharia", ru = "Боеприпасы без инженерного дела" },
      text = { de = "Die besten Geschosse sind seit dem 10.11. handelbar – Auktionshaus.", en = "The best ammunition has been tradable since 10 Nov: check the auction house.", fr = "Les meilleures munitions sont échangeables depuis le 10/11 : voyez l’hôtel des ventes.", es = "La mejor munición se puede comerciar desde el 10/11: mira la casa de subastas.", pt = "A melhor munição pode ser negociada desde 10/11: veja a casa de leilões.", ru = "Лучшие боеприпасы с 10.11 можно передавать: ищите на аукционе." }
    },
    {
      title = { de = "Ausbildungspunkte reichen nicht für alles", en = "Training points don't cover everything", fr = "Les points de dressage ne suffisent pas pour tout", es = "Los puntos de adiestramiento no alcanzan para todo", pt = "Os pontos de treinamento não bastam para tudo", ru = "Очков обучения хватает не на всё" },
      text = { de = "Ein Begleiter auf Stufe 60 mit Treue 6 hat 300 Ausbildungspunkte. Allein die höchsten Ränge von Ausdauer (185) und Rüstung (150) kosten zusammen 335. Lern alle Ränge selbst, verteil die Punkte beim Begleiter nach Bedarf.", en = "A level 60 pet with loyalty 6 has 300 training points. The top ranks of Great Stamina (185) and Natural Armor (150) alone cost 335 together. Learn every rank yourself and spend your pet's points as needed.", fr = "Un familier de niveau 60 avec une loyauté de 6 a 300 points de dressage. Les rangs les plus élevés de Endurance supérieure (185) et Armure naturelle (150) coûtent à eux seuls 335. Apprenez tous les rangs vous-même et répartissez les points du familier selon les besoins.", es = "Una mascota de nivel 60 con lealtad 6 tiene 300 puntos de adiestramiento. Solo los rangos más altos de Gran aguante (185) y Armadura natural (150) cuestan 335 juntos. Aprende todos los rangos tú mismo y reparte los puntos de la mascota según haga falta.", pt = "Um ajudante de nível 60 com lealdade 6 tem 300 pontos de treinamento. Só os graus mais altos de Vigor Grande (185) e Armadura Natural (150) custam juntos 335. Aprenda todos os graus você mesmo e distribua os pontos do ajudante conforme a necessidade.", ru = "У питомца 60-го уровня с преданностью 6 есть 300 очков обучения. Одни только высшие ранги «Выносливость» (185) и «Природная броня» (150) стоят вместе 335. Изучайте все ранги сами, а очки питомца распределяйте по необходимости." }
    },
    {
      title = { de = "Spurt gratis", en = "Dash for free", fr = "Célérité gratuit", es = "Diligencia gratis", pt = "Arremetida de graça", ru = "«Порыв» бесплатно" },
      text = { de = "Tier mit Spurt zähmen, im Kampf nutzen bis „neuer Zauber erlernt“, dann weitergeben.", en = "Tame a beast that knows Dash, use it in combat until “new spell learned”, then pass it on.", fr = "Domptez une bête qui connaît Célérité, utilisez-la en combat jusqu’à « nouveau sort appris », puis transmettez-le.", es = "Doma una bestia que sepa Diligencia, úsala en combate hasta «nuevo hechizo aprendido» y luego enséñaselo a tu mascota.", pt = "Dome uma fera que saiba Arremetida, use-a em combate até “novo feitiço aprendido” e depois repasse.", ru = "Приручите зверя с «Порыв», используйте в бою до «изучено новое заклинание», затем передайте питомцу." }
    }
  }
})
