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
  updated = "2026-12-02",
  edition = 2,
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
      text = { de = "Ab 46 Intelligenz mitnehmen (Sorgfältiges Zielen) und Trefferchance sammeln.", en = "From 46, pick up Intellect (Careful Aim) and collect Hit Chance.", fr = "Dès 46, prenez de l’Intelligence (Visée minutieuse) et accumulez des chances de toucher.", es = "Desde 46, recoge intelecto (Afinar la puntería) y acumula probabilidad de golpe.", pt = "A partir do 46, pegue Intelecto (Mira Cuidadosa) e acumule chance de acerto.", ru = "С 46-го собирайте интеллект («Верная цель») и меткость." }
    },
    {
      level = 60,
      text = { de = "Mit 60: Einlullender Schuss lernen, beim Lehrer umskillen (Orientierung -> Raserei 5/5 und Entfesselter Zorn 5/5).", en = "At 60: learn Tranquilizing Shot, respec at the trainer (Pathfinding -> Frenzy 5/5 and Unleashed Fury 5/5).", fr = "Au niveau 60 : apprenez Tir tranquillisant, réinitialisez vos talents chez le maître (Science des chemins -> Frénésie 5/5 et Fureur libérée 5/5).", es = "A nivel 60: aprende Disparo tranquilizante y reinicia talentos con el instructor (Encontrar camino -> Frenesí 5/5 y Furia desatada 5/5).", pt = "No 60: aprenda Tiro Tranquilizante e redistribua talentos com o instrutor (Desbravamento -> Frenesi 5/5 e Fúria Liberada 5/5).", ru = "На 60-м: изучите «Усмиряющий выстрел», сбросьте таланты у учителя («Знание троп» -> «Бешенство» 5/5 и «Неудержимое неистовство» 5/5)." }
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
  },
  playstyle = {
  about = { de = "Tierherrschaft setzt auf deinen Begleiter: Beim Leveln tankt er und macht einen großen Teil des Schadens, du schießt aus der Ferne. Du verbrauchst Mana, dein Begleiter Fokus, der von allein nachläuft. Er erbt 100 % deiner kritischen Trefferchance, 10 % deiner Angriffskraft und 30 % deiner Rüstung – jede Verbesserung an dir macht auch ihn stärker. Ab 25 rufst du mit Falke beschwören zwei Falken dazu, ab 40 kommt Zorn des Wildtiers. Danach wandern die Punkte in Treffsicherheit, vor allem Sorgfältiges Zielen (Intelligenz wird zu Angriffskraft). Auf 60 bleibt Tierherrschaft eine Schlachtzug-Spezialisierung: Icy Veins führt vor dem Schlachtzug alle drei Jäger-Spezialisierungen in der Spitzengruppe. Mobalytics sieht Überleben mit Nahkampf-Weben vorn; Treffsicherheit spielt dort meist ohne Begleiter (Einsamer Wolf). Dieser Guide bleibt bei Tierherrschaft ohne Weben.", en = "Beast Mastery is built around your pet: while levelling it tanks and deals a large share of the damage while you shoot from range. You spend mana; your pet uses focus, which refills on its own. It inherits 100% of your critical strike chance, 10% of your attack power and 30% of your armor, so every upgrade you get makes it stronger too. From 25, Summon Hawk adds two hawks; at 40 you get Bestial Wrath. After that your points go into Marksmanship, above all Careful Aim (Intellect turns into attack power). At 60 Beast Mastery remains a raid spec: Icy Veins ranks all three hunter specs in the top tier before raids. Mobalytics rates Survival with melee weaving higher; Marksmanship there usually plays without a pet (Lone Wolf). This guide stays with Beast Mastery without weaving.", fr = "La Maîtrise des bêtes repose sur votre familier : pendant la montée en niveau, il encaisse et inflige une grande partie des dégâts pendant que vous tirez à distance. Vous dépensez du mana ; votre familier utilise de la focalisation, qui se recharge seule. Il hérite de 100 % de vos chances de coup critique, de 10 % de votre puissance d’attaque et de 30 % de votre armure : chacun de vos progrès le renforce. Dès 25, Invocation de faucon ajoute deux faucons ; au niveau 40 vient Courroux bestial. Ensuite, vos points vont en Précision, surtout Visée minutieuse (l’Intelligence devient de la puissance d’attaque). Au niveau 60, la Maîtrise des bêtes reste une spécialisation de raid : Icy Veins place les trois spécialisations de chasseur au sommet avant les raids. Mobalytics place devant Survie avec alternance au corps à corps ; la Précision y joue surtout sans familier (Loup solitaire). Ce guide reste en Maîtrise des bêtes, sans alternance.", es = "Dominio de bestias se basa en tu mascota: al subir de nivel hace de tanque y causa gran parte del daño mientras tú disparas a distancia. Tú gastas maná; tu mascota usa enfoque, que se recupera solo. Hereda el 100 % de tu probabilidad de golpe crítico, el 10 % de tu poder de ataque y el 30 % de tu armadura, así que cada mejora tuya también la hace más fuerte. Desde el 25, Invocar halcón añade dos halcones; a nivel 40 llega Ira de bestias. Después tus puntos van a Puntería, sobre todo Afinar la puntería (el intelecto se convierte en poder de ataque). A nivel 60, Dominio de bestias sigue siendo una especialización de banda: Icy Veins sitúa las tres especializaciones de cazador en el nivel más alto antes de las bandas. Mobalytics pone por delante a Supervivencia alternando cuerpo a cuerpo; Puntería suele jugarse allí sin mascota (Lobo solitario). Esta guía se queda con Dominio de bestias sin alternar.", pt = "Domínio das Feras gira em torno do seu ajudante: ao subir de nível, ele tanca e causa grande parte do dano enquanto você atira de longe. Você gasta mana; seu ajudante usa foco, que se recupera sozinho. Ele herda 100% da sua chance de acerto crítico, 10% do seu poder de ataque e 30% da sua armadura, então cada melhoria sua também o fortalece. A partir do 25, Evocar Falcão adiciona dois falcões; no 40 vem Ira Bestial. Depois disso, seus pontos vão para Precisão, principalmente Mira Cuidadosa (o Intelecto vira poder de ataque). No 60, Domínio das Feras continua sendo uma especialização de raide: a Icy Veins coloca as três especializações de caçador no topo antes das raides. A Mobalytics põe Sobrevivência alternando corpo a corpo à frente; ali, Precisão costuma jogar sem ajudante (Lobo Solitário). Este guia continua com Domínio das Feras, sem alternar.", ru = "Повелитель зверей строится вокруг питомца: при прокачке он держит врагов и наносит большую часть урона, а вы стреляете издалека. Вы тратите ману, питомец — концентрацию, которая восполняется сама. Он получает 100% вашего шанса крит. удара, 10% силы атаки и 30% брони, поэтому каждое ваше улучшение усиливает и его. С 25-го Призыв ястреба добавляет двух соколов, на 40-м появляется Звериный гнев. Дальше очки идут в «Стрельбу», прежде всего Верная цель (интеллект превращается в силу атаки). На 60-м Повелитель зверей остаётся рейдовой специализацией: Icy Veins ставит все три специализации охотника в высший ранг до рейдов. Mobalytics ставит выше «Выживание» с чередованием ближнего боя; «Стрельба» там обычно играет без питомца (Одинокий волк). Этот гайд остаётся на Повелителе зверей без чередования." },
  phases = {
    {
      level = 1,
      title = { de = "Stufe 1–9", en = "Levels 1–9", fr = "Niveaux 1–9", es = "Niveles 1–9", pt = "Níveis 1–9", ru = "Уровни 1–9" },
      text = { de = "1. Mit Automatischer Schuss aus der Ferne eröffnen, ab 4 Schlangenbiss setzen.\n2. Ab 6 Mal des Jägers vor dem Kampf, Arkaner Schuss bei freiem Mana.\n3. Ab 8 Erschütternder Schuss: Gegner verlangsamen und zwischen den Schüssen Abstand gewinnen.\n4. Raptorstoß nur, wenn ein Gegner dich im Nahkampf erreicht.", en = "1. Open with Auto Shot from range; from 4, apply Serpent Sting.\n2. From 6, Hunter's Mark before the fight and Arcane Shot when you have spare mana.\n3. From 8, Concussive Shot: slow the enemy and gain distance between shots.\n4. Raptor Strike only when an enemy reaches you in melee.", fr = "1. Ouvrez avec Tir automatique à distance ; dès 4, posez Morsure de serpent.\n2. Dès 6, Marque du chasseur avant le combat et Tir des arcanes avec le mana restant.\n3. Dès 8, Trait de choc : ralentissez l’ennemi et reprenez de la distance entre les tirs.\n4. Attaque du raptor seulement quand un ennemi vous atteint au corps à corps.", es = "1. Abre con Tiro automático a distancia; desde el 4, aplica Aguijón de serpiente.\n2. Desde el 6, Marca del cazador antes del combate y Tiro Arcano con el maná sobrante.\n3. Desde el 8, Disparo de concusión: ralentiza al enemigo y gana distancia entre disparos.\n4. Golpe de raptor solo cuando un enemigo te alcance cuerpo a cuerpo.", pt = "1. Abra com Tiro Automático à distância; a partir do 4, aplique Picada de Serpente.\n2. A partir do 6, Marca do Caçador antes do combate e Tiro Arcano com a mana que sobrar.\n3. A partir do 8, Tiro de Concussão: deixe o inimigo lento e ganhe distância entre os disparos.\n4. Golpe do Raptor só quando um inimigo alcançar você no corpo a corpo.", ru = "1. Начинайте бой с Автоматическая стрельба издалека, с 4-го ставьте Укус змеи.\n2. С 6-го Метка охотника перед боем и Чародейский выстрел, если хватает маны.\n3. С 8-го Шокирующий выстрел: замедляйте врага и разрывайте дистанцию между выстрелами.\n4. Удар ящера — только если враг добрался до вас вплотную." },
      spells = { 75, 1978, 1130, 3044, 5116, 2973 }
    },
    {
      level = 10,
      title = { de = "Stufe 10–24", en = "Levels 10–24", fr = "Niveaux 10–24", es = "Niveles 10–24", pt = "Níveis 10–24", ru = "Уровни 10–24" },
      text = { de = "Ab 10 tankt der Begleiter: Schick ihn zuerst, lass Knurren auf Automatik und warte 2–3 Treffer ab, bevor du schießt.\n1. Aspekt des Falken im Kampf.\n2. Schlangenbiss bei längeren Kämpfen.\n3. Ab 18 Mehrfachschuss gegen Gruppen, ab 20 Gezielter Schuss auf Einzelziele.\n4. Arkaner Schuss mit übrigem Mana.\nAb 12 Tier heilen, wenn der Begleiter wackelt. Verliert er die Aggro: Zurechtstutzen oder Erschütternder Schuss.", en = "From 10 your pet tanks: send it in first, keep Growl on autocast and wait for 2–3 hits before you shoot.\n1. Aspect of the Hawk in combat.\n2. Serpent Sting on longer fights.\n3. From 18 Multi-Shot on groups, from 20 Aimed Shot on single targets.\n4. Arcane Shot with spare mana.\nFrom 12, Mend Pet when your pet is in trouble. If it loses aggro: Wing Clip or Concussive Shot.", fr = "Dès 10, votre familier encaisse : envoyez-le en premier, laissez Grondement en automatique et attendez 2–3 coups avant de tirer.\n1. Aspect du faucon en combat.\n2. Morsure de serpent sur les combats longs.\n3. Dès 18, Flèches multiples contre les groupes ; dès 20, Visée sur une cible unique.\n4. Tir des arcanes avec le mana restant.\nDès 12, Guérison du familier quand le familier est en difficulté. S’il perd l’aggro : Coupure d'ailes ou Trait de choc.", es = "Desde el 10 tu mascota hace de tanque: envíala primero, deja Bramido en automático y espera 2–3 golpes antes de disparar.\n1. Aspecto del halcón en combate.\n2. Aguijón de serpiente en combates largos.\n3. Desde el 18 Multidisparo contra grupos; desde el 20 Tiro de puntería a un solo objetivo.\n4. Tiro Arcano con el maná sobrante.\nDesde el 12, Sanar mascota cuando la mascota esté en apuros. Si pierde la amenaza: Cortar alas o Disparo de concusión.", pt = "A partir do 10 seu ajudante tanca: mande-o primeiro, deixe Rosnar no automático e espere 2–3 golpes antes de atirar.\n1. Aspecto do Falcão em combate.\n2. Picada de Serpente em combates longos.\n3. A partir do 18 Tiro Múltiplo contra grupos; a partir do 20 Tiro Certo em alvo único.\n4. Tiro Arcano com a mana que sobrar.\nA partir do 12, Curar Ajudante quando o ajudante estiver em apuros. Se ele perder a ameaça: Cortar Asas ou Tiro de Concussão.", ru = "С 10-го питомец держит врагов: отправляйте его первым, держите Рык на автоприменении и дайте ему нанести 2–3 удара, прежде чем стрелять.\n1. Дух ястреба в бою.\n2. Укус змеи в долгих боях.\n3. С 18-го Залп против групп, с 20-го Прицельный выстрел по одной цели.\n4. Чародейский выстрел, если остаётся мана.\nС 12-го Лечение питомца, когда питомцу тяжело. Если он теряет агро: Подрезать крылья или Шокирующий выстрел." },
      spells = { 2649, 13165, 1978, 2643, 19434, 3044, 136, 2974 }
    },
    {
      level = 25,
      title = { de = "Stufe 25–39", en = "Levels 25–39", fr = "Niveaux 25–39", es = "Niveles 25–39", pt = "Níveis 25–39", ru = "Уровни 25–39" },
      text = { de = "Ab 25 rufst du mit Falke beschwören zwei Falken dazu: Halte beide oben und ruf erst kurz vor Ablauf neu. Arkaner Schuss teilt sich die Abklingzeit mit dem Falken – nur etwa jedes dritte Mal statt des Falken.\n1. Schlangenbiss\n2. Falke beschwören\n3. Gezielter Schuss (Einzelziel) oder Mehrfachschuss (Gruppe)\n4. Arkaner Schuss\nAb 26 Schnellfeuer auf schwere Gegner (erzeugt viel Bedrohung), ab 34 Sprengfalle gegen Gruppen. Ab 30 wirft Totstellen Bedrohung ab.", en = "From 25, Summon Hawk adds two hawks: keep both up and recast only just before one expires. Arcane Shot shares its cooldown with the hawk, so use it only about every third time instead of the hawk.\n1. Serpent Sting\n2. Summon Hawk\n3. Aimed Shot (single target) or Multi-Shot (group)\n4. Arcane Shot\nFrom 26, Rapid Fire on tough enemies (it causes a lot of threat); from 34, Explosive Trap on groups. From 30, Feign Death drops threat.", fr = "Dès 25, Invocation de faucon ajoute deux faucons : gardez-les tous les deux et ne relancez qu’au dernier moment. Tir des arcanes partage son temps de recharge avec le faucon : environ une fois sur trois seulement, à la place du faucon.\n1. Morsure de serpent\n2. Invocation de faucon\n3. Visée (cible unique) ou Flèches multiples (groupe)\n4. Tir des arcanes\nDès 26, Tir rapide sur les ennemis coriaces (génère beaucoup de menace) ; dès 34, Piège explosif contre les groupes. Dès 30, Feindre la mort efface la menace.", es = "Desde el 25, Invocar halcón añade dos halcones: mantén ambos y vuelve a invocar solo justo antes de que expire uno. Tiro Arcano comparte tiempo de reutilización con el halcón: úsalo solo una de cada tres veces en lugar del halcón.\n1. Aguijón de serpiente\n2. Invocar halcón\n3. Tiro de puntería (un objetivo) o Multidisparo (grupo)\n4. Tiro Arcano\nDesde el 26, Fuego rápido contra enemigos duros (genera mucha amenaza); desde el 34, Trampa explosiva contra grupos. Desde el 30, Fingir muerte elimina la amenaza.", pt = "A partir do 25, Evocar Falcão adiciona dois falcões: mantenha os dois e invoque de novo só pouco antes de um expirar. Tiro Arcano divide a recarga com o falcão: use só cerca de uma vez a cada três, no lugar do falcão.\n1. Picada de Serpente\n2. Evocar Falcão\n3. Tiro Certo (alvo único) ou Tiro Múltiplo (grupo)\n4. Tiro Arcano\nA partir do 26, Tiro Rápido em inimigos difíceis (gera muita ameaça); a partir do 34, Armadilha Explosiva contra grupos. A partir do 30, Fingir de Morto zera a ameaça.", ru = "С 25-го Призыв ястреба добавляет двух соколов: держите обоих и вызывайте заново только перед самым концом. Чародейский выстрел делит время восстановления с соколом — примерно каждый третий раз вместо сокола.\n1. Укус змеи\n2. Призыв ястреба\n3. Прицельный выстрел (одна цель) или Залп (группа)\n4. Чародейский выстрел\nС 26-го Быстрая стрельба против сильных врагов (создаёт много угрозы), с 34-го Взрывная ловушка против групп. С 30-го Притвориться мертвым сбрасывает угрозу." },
      spells = { 1293241, 3044, 1978, 19434, 2643, 3045, 13813, 5384 }
    },
    {
      level = 40,
      title = { de = "Stufe 40–59", en = "Levels 40–59", fr = "Niveaux 40–59", es = "Niveles 40–59", pt = "Níveis 40–59", ru = "Уровни 40–59" },
      text = { de = "Ab 40 Zorn des Wildtiers: zusammen mit Schnellfeuer auf schwere Gegner. Einschüchterung betäubt kurz.\nEinzelziel wie bisher: Schlangenbiss, Falke beschwören, Gezielter Schuss, jedes dritte Mal Arkaner Schuss.\nGruppen: 1. Mehrfachschuss 2. Sprengfalle 3. Salve voll kanalisieren.\nWird das Mana knapp, Sprengfalle weglassen und Schlangenbiss nur bei langen Kämpfen setzen. Ab 46 macht Sorgfältiges Zielen Intelligenz zu Angriffskraft.", en = "From 40, Bestial Wrath: use it together with Rapid Fire on tough enemies. Intimidation stuns briefly.\nSingle target as before: Serpent Sting, Summon Hawk, Aimed Shot, every third time Arcane Shot.\nGroups: 1. Multi-Shot 2. Explosive Trap 3. Volley, channelled in full.\nWhen mana runs low, skip Explosive Trap and use Serpent Sting only on long fights. From 46, Careful Aim turns Intellect into attack power.", fr = "Dès 40, Courroux bestial : avec Tir rapide sur les ennemis coriaces. Intimidation étourdit brièvement.\nCible unique comme avant : Morsure de serpent, Invocation de faucon, Visée, une fois sur trois Tir des arcanes.\nGroupes : 1. Flèches multiples 2. Piège explosif 3. Salve canalisé jusqu’au bout.\nQuand le mana manque, renoncez à Piège explosif et gardez Morsure de serpent pour les combats longs. Dès 46, Visée minutieuse transforme l’Intelligence en puissance d’attaque.", es = "Desde el 40, Ira de bestias: junto con Fuego rápido contra enemigos duros. Intimidación aturde un momento.\nUn objetivo como antes: Aguijón de serpiente, Invocar halcón, Tiro de puntería y una de cada tres veces Tiro Arcano.\nGrupos: 1. Multidisparo 2. Trampa explosiva 3. Lluvia canalizada por completo.\nSi te falta maná, omite Trampa explosiva y usa Aguijón de serpiente solo en combates largos. Desde el 46, Afinar la puntería convierte el intelecto en poder de ataque.", pt = "A partir do 40, Ira Bestial: junto com Tiro Rápido em inimigos difíceis. Intimidação atordoa por pouco tempo.\nAlvo único como antes: Picada de Serpente, Evocar Falcão, Tiro Certo e, a cada três vezes, Tiro Arcano.\nGrupos: 1. Tiro Múltiplo 2. Armadilha Explosiva 3. Salva canalizada até o fim.\nSe a mana ficar curta, deixe Armadilha Explosiva de lado e use Picada de Serpente só em combates longos. A partir do 46, Mira Cuidadosa transforma Intelecto em poder de ataque.", ru = "С 40-го Звериный гнев: вместе с Быстрая стрельба против сильных врагов. Устрашение ненадолго оглушает.\nОдна цель — как раньше: Укус змеи, Призыв ястреба, Прицельный выстрел, каждый третий раз Чародейский выстрел.\nГруппы: 1. Залп 2. Взрывная ловушка 3. Град стрел до конца канала.\nЕсли не хватает маны, пропускайте Взрывная ловушка, а Укус змеи ставьте только в долгих боях. С 46-го Верная цель превращает интеллект в силу атаки." },
      spells = { 19574, 3045, 19577, 1978, 1293241, 19434, 3044, 2643 }
    },
    {
      level = 60,
      title = { de = "Stufe 60: Schlachtzug (Tierherrschaft)", en = "Level 60: raid (Beast Mastery)", fr = "Niveau 60 : raid (Maîtrise des bêtes)", es = "Nivel 60: banda (Dominio de bestias)", pt = "Nível 60: raide (Domínio das Feras)", ru = "60-й уровень: рейд (Повелитель зверей)" },
      text = { de = "Vorher: Mal des Jägers, Feuerbrandfalle an den Tank legen, mit Gezielter Schuss eröffnen. Immer Aspekt des Falken.\n1. Schlangenbiss oben halten (nicht auf schnell sterbende Ziele)\n2. Falke beschwören: zwei Falken halten\n3. Gezielter Schuss\n4. Arkaner Schuss statt jedem dritten Falken\nZorn des Wildtiers und Schnellfeuer sofort, wenn bereit – am besten mit Schmuckstück oder Volksfähigkeit.\nGruppen: Mehrfachschuss bei bis zu 4 Zielen, Sprengfalle, Salve.\nEinlullender Schuss gegen Raserei, wenn du eingeteilt bist.", en = "Before the pull: Hunter's Mark, place Immolation Trap at the tank, open with Aimed Shot. Always Aspect of the Hawk.\n1. Keep Serpent Sting up (not on targets that die fast)\n2. Summon Hawk: keep two hawks\n3. Aimed Shot\n4. Arcane Shot instead of every third hawk\nBestial Wrath and Rapid Fire as soon as they are ready, ideally with a trinket or racial.\nGroups: Multi-Shot on up to 4 targets, Explosive Trap, Volley.\nTranquilizing Shot on enrage when you are assigned.", fr = "Avant le combat : Marque du chasseur, Piège d'Immolation posé au tank, ouverture avec Visée. Toujours Aspect du faucon.\n1. Maintenez Morsure de serpent (pas sur les cibles qui meurent vite)\n2. Invocation de faucon : gardez deux faucons\n3. Visée\n4. Tir des arcanes à la place d’un faucon sur trois\nCourroux bestial et Tir rapide dès qu’ils sont prêts, idéalement avec un bijou ou une technique raciale.\nGroupes : Flèches multiples jusqu’à 4 cibles, Piège explosif, Salve.\nTir tranquillisant contre l’enragement si vous êtes désigné.", es = "Antes del combate: Marca del cazador, Trampa de inmolación junto al tanque y abre con Tiro de puntería. Siempre Aspecto del halcón.\n1. Mantén Aguijón de serpiente (no en objetivos que mueren rápido)\n2. Invocar halcón: mantén dos halcones\n3. Tiro de puntería\n4. Tiro Arcano en lugar de uno de cada tres halcones\nIra de bestias y Fuego rápido en cuanto estén listos, mejor con un abalorio o habilidad racial.\nGrupos: Multidisparo hasta 4 objetivos, Trampa explosiva, Lluvia.\nDisparo tranquilizante contra enfurecimientos si te lo asignan.", pt = "Antes do combate: Marca do Caçador, Armadilha Imolante junto ao tanque e abra com Tiro Certo. Sempre Aspecto do Falcão.\n1. Mantenha Picada de Serpente (não em alvos que morrem rápido)\n2. Evocar Falcão: mantenha dois falcões\n3. Tiro Certo\n4. Tiro Arcano no lugar de um a cada três falcões\nIra Bestial e Tiro Rápido assim que estiverem prontos, de preferência com um berloque ou habilidade racial.\nGrupos: Tiro Múltiplo em até 4 alvos, Armadilha Explosiva, Salva.\nTiro Tranquilizante contra enfurecimentos quando for designado.", ru = "Перед боем: Метка охотника, Обжигающая ловушка под танком, начинайте с Прицельный выстрел. Всегда Дух ястреба.\n1. Держите Укус змеи (не на быстро умирающих целях)\n2. Призыв ястреба: держите двух соколов\n3. Прицельный выстрел\n4. Чародейский выстрел вместо каждого третьего сокола\nЗвериный гнев и Быстрая стрельба сразу, как готовы, лучше вместе с аксессуаром или расовой способностью.\nГруппы: Залп до 4 целей, Взрывная ловушка, Град стрел.\nУсмиряющий выстрел против бешенства, если вам это поручено." },
      spells = { 1130, 13795, 19434, 13165, 1978, 1293241, 3044, 19574 }
    }
  },
  stats = {
    {
      level = 1,
      order = { "WEAPONDPS", "AGI", "AP", "CRIT", "INT", "SPI", "STA" },
      note = { de = "Die Fernkampfwaffe bestimmt deinen Grundschaden: Sie zuerst verbessern. Trefferchance und kritische Trefferchance gibt es auf niedrigen Gegenständen kaum.", en = "Your ranged weapon sets your base damage, so upgrade it first. Hit and critical strike chance are rare on low-level items.", fr = "Votre arme à distance fixe vos dégâts de base : améliorez-la en premier. Les chances de toucher et de coup critique sont rares sur les objets de bas niveau.", es = "Tu arma a distancia fija tu daño base: mejórala primero. La probabilidad de golpe y de golpe crítico casi no aparece en objetos de nivel bajo.", pt = "Sua arma de longo alcance define seu dano base: melhore-a primeiro. Chance de acerto e de acerto crítico quase não aparecem em itens de nível baixo.", ru = "Оружие дальнего боя задаёт ваш базовый урон — улучшайте его в первую очередь. Меткость и шанс крит. удара на предметах низкого уровня почти не встречаются." }
    },
    {
      level = 46,
      order = { "WEAPONDPS", "AGI", "INT", "CRIT", "AP", "STA" },
      note = { de = "Mit Sorgfältiges Zielen wird Intelligenz zu Angriffskraft und ist fast so viel wert wie Beweglichkeit. Fang schon an, Trefferchance für Stufe 60 zu sammeln.", en = "With Careful Aim, Intellect turns into attack power and is worth almost as much as Agility. Start collecting hit chance for level 60.", fr = "Avec Visée minutieuse, l’Intelligence devient de la puissance d’attaque et vaut presque autant que l’Agilité. Commencez à accumuler des chances de toucher pour le niveau 60.", es = "Con Afinar la puntería, el intelecto se convierte en poder de ataque y vale casi tanto como la agilidad. Empieza a reunir probabilidad de golpe para el nivel 60.", pt = "Com Mira Cuidadosa, o Intelecto vira poder de ataque e vale quase tanto quanto Agilidade. Comece a juntar chance de acerto para o nível 60.", ru = "С Верная цель интеллект превращается в силу атаки и стоит почти столько же, сколько ловкость. Начинайте собирать меткость к 60-му уровню." }
    },
    {
      level = 60,
      order = { "WEAPONDPS", "HIT", "CRIT", "HASTE", "AGI", "INT", "AP", "SPI", "STA" },
      note = { de = "Trefferchance bis 8 % (Bosse der Stufe 63), gegen Gegner der Stufe 60 reichen 5 %. Danach kritische Trefferchance: Der Begleiter erbt sie zu 100 %, Angriffskraft nur zu 10 %.", en = "Hit chance up to 8% (level 63 bosses); against level 60 enemies 5% is enough. Then critical strike chance: your pet inherits 100% of it, but only 10% of your attack power.", fr = "Chances de toucher jusqu’à 8 % (boss de niveau 63) ; contre des ennemis de niveau 60, 5 % suffisent. Ensuite les chances de coup critique : le familier en hérite à 100 %, mais seulement 10 % de la puissance d’attaque.", es = "Probabilidad de golpe hasta el 8 % (jefes de nivel 63); contra enemigos de nivel 60 basta un 5 %. Después, probabilidad de golpe crítico: la mascota hereda el 100 %, pero solo el 10 % del poder de ataque.", pt = "Chance de acerto até 8% (chefes de nível 63); contra inimigos de nível 60, 5% bastam. Depois, chance de acerto crítico: o ajudante herda 100% dela, mas só 10% do poder de ataque.", ru = "Меткость до 8% (боссы 63-го уровня), против врагов 60-го уровня хватает 5%. Затем шанс крит. удара: питомец получает его на 100%, а силу атаки — только на 10%." },
      title = { de = "Schlachtzug (Tierherrschaft)", en = "Raid (Beast Mastery)", fr = "Raid (Maîtrise des bêtes)", es = "Banda (Dominio de bestias)", pt = "Raide (Domínio das Feras)", ru = "Рейд (Повелитель зверей)" }
    }
  },
  gear = {
    {
      level = 5,
      title = { de = "Leveln: Stufe 5–27", en = "Levelling: levels 5–27", fr = "Montée en niveau : niveaux 5–27", es = "Subida de nivel: niveles 5–27", pt = "Subindo de nível: níveis 5–27", ru = "Прокачка: уровни 5–27" },
      items = {
        {
          slot = "RANGED",
          item = 4362,
          how = "craft",
          note = { de = "Ingenieurskunst (50)", en = "Engineering (50)", fr = "Ingénierie (50)", es = "Ingeniería (50)", pt = "Engenharia (50)", ru = "Инженерное дело (50)" }
        },
        {
          slot = "FEET",
          item = 252425,
          how = "craft",
          note = { de = "Lederverarbeitung, ab Stufe 10", en = "Leatherworking, from level 10", fr = "Travail du cuir, dès le niveau 10", es = "Peletería, desde el nivel 10", pt = "Couraria, a partir do nível 10", ru = "Кожевничество, с 10-го уровня" }
        }
      }
    },
    {
      level = 28,
      title = { de = "Leveln: Stufe 28–39", en = "Levelling: levels 28–39", fr = "Montée en niveau : niveaux 28–39", es = "Subida de nivel: niveles 28–39", pt = "Subindo de nível: níveis 28–39", ru = "Прокачка: уровни 28–39" },
      items = {
        {
          slot = "RANGED",
          item = 17686,
          alt = { 17687 },
          place = { de = "Schlingendorntal", en = "Stranglethorn Vale", fr = "Vallée de Strangleronce", es = "Vega de Tuercespina", pt = "Selva do Espinhaço", ru = "Тернистая долина" },
          how = "quest",
          note = { de = "Ende einer Elite-Questreihe", en = "End of an elite quest chain", fr = "Fin d’une suite de quêtes élites", es = "Final de una cadena de misiones élite", pt = "Fim de uma série de missões de elite", ru = "Конец цепочки элитных заданий" }
        },
        {
          slot = "WAIST",
          item = 252521,
          how = "craft",
          note = { de = "Lederverarbeitung, ab Stufe 30", en = "Leatherworking, from level 30", fr = "Travail du cuir, dès le niveau 30", es = "Peletería, desde el nivel 30", pt = "Couraria, a partir do nível 30", ru = "Кожевничество, с 30-го уровня" }
        }
      }
    },
    {
      level = 40,
      title = { de = "Leveln: Stufe 40–49", en = "Levelling: levels 40–49", fr = "Montée en niveau : niveaux 40–49", es = "Subida de nivel: niveles 40–49", pt = "Subindo de nível: níveis 40–49", ru = "Прокачка: уровни 40–49" },
      items = {
        {
          slot = "RANGED",
          item = 277254,
          how = "quest",
          note = { de = "25 Bibliotheksbücher in der Bibliothek deiner Fraktion abgeben", en = "Hand in 25 library books at your faction’s library", fr = "Rendez 25 livres de bibliothèque à la bibliothèque de votre faction", es = "Entrega 25 libros de biblioteca en la biblioteca de tu facción", pt = "Entregue 25 livros de biblioteca na biblioteca da sua facção", ru = "Сдайте 25 библиотечных книг в библиотеку своей фракции" }
        }
      }
    },
    {
      level = 50,
      title = { de = "Leveln: Stufe 50–59", en = "Levelling: levels 50–59", fr = "Montée en niveau : niveaux 50–59", es = "Subida de nivel: niveles 50–59", pt = "Subindo de nível: níveis 50–59", ru = "Прокачка: уровни 50–59" },
      items = {
        {
          slot = "RANGED",
          item = 16004,
          how = "craft",
          note = { de = "Ingenieurskunst (275); vorher ab 47 Thoriumgewehr (260)", en = "Engineering (275); before that, from 47, Thorium Rifle (260)", fr = "Ingénierie (275) ; avant, dès 47, Carabine en thorium (260)", es = "Ingeniería (275); antes, desde el 47, Rifle de torio (260)", pt = "Engenharia (275); antes, a partir do 47, Rifle de Tório (260)", ru = "Инженерное дело (275); до этого с 47-го Ториевая винтовка (260)" }
        }
      }
    },
    {
      level = 60,
      title = { de = "Vor dem Schlachtzug (Stufe 60)", en = "Pre-raid (level 60)", fr = "Avant les raids (niveau 60)", es = "Antes de las bandas (nivel 60)", pt = "Antes das raides (nível 60)", ru = "До рейдов (60-й уровень)" },
      items = {
        {
          slot = "HEAD",
          item = 252605,
          alt = { 18421 },
          how = "craft",
          note = { de = "Lederverarbeitung", en = "Leatherworking", fr = "Travail du cuir", es = "Peletería", pt = "Couraria", ru = "Кожевничество" }
        },
        {
          slot = "NECK",
          item = 22340,
          alt = { 22150, 15411 },
          place = { de = "Blackrockspitze", en = "Blackrock Spire", fr = "Pic Rochenoire", es = "Cumbre de Roca Negra", pt = "Pico da Rocha Negra", ru = "Вершина Черной горы" },
          how = "drop"
        },
        {
          slot = "SHOULDER",
          item = 271956,
          alt = { 272106, 18742 },
          place = { de = "Brachland", en = "The Barrens", fr = "Les Tarides", es = "Los Baldíos", pt = "Sertões", ru = "Степи" },
          how = "reputation",
          note = { de = "Allianz: Theramore-Ruf, Horde (Alternative): Ruf der Dunkelspeer, jeweils ehrfürchtig", en = "Alliance: Theramore reputation; Horde (alternative): Darkspear reputation; both at Exalted", fr = "Alliance : réputation de Theramore ; Horde (alternative) : réputation des Sombrelances ; à exalté", es = "Alianza: reputación de Theramore; Horda (alternativa): reputación de los Lanza Negra; en exaltado", pt = "Aliança: reputação de Theramore; Horda (alternativa): reputação dos Lançanegra; em exaltado", ru = "Альянс: репутация Терамора; Орда (альтернатива): репутация Черного Копья; превознесение" }
        },
        {
          slot = "BACK",
          item = 13340,
          alt = { 18511 },
          place = { de = "Stratholme", en = "Stratholme", fr = "Stratholme", es = "Stratholme", pt = "Stratholme", ru = "Стратхольм" },
          how = "drop"
        },
        {
          slot = "CHEST",
          item = 252483,
          alt = { 22060 },
          how = "craft",
          note = { de = "Lederverarbeitung", en = "Leatherworking", fr = "Travail du cuir", es = "Peletería", pt = "Couraria", ru = "Кожевничество" }
        },
        {
          slot = "WRIST",
          item = 18296,
          alt = { 22011 },
          place = { de = "Düsterbruch", en = "Dire Maul", fr = "Hache-tripes", es = "La Masacre", pt = "Gládio Cruel", ru = "Забытый Город" },
          how = "drop"
        },
        {
          slot = "HANDS",
          item = 15063,
          how = "craft",
          note = { de = "Lederverarbeitung", en = "Leatherworking", fr = "Travail du cuir", es = "Peletería", pt = "Couraria", ru = "Кожевничество" }
        },
        {
          slot = "WAIST",
          item = 22232,
          alt = { 272397 },
          place = { de = "Blackrockspitze", en = "Blackrock Spire", fr = "Pic Rochenoire", es = "Cumbre de Roca Negra", pt = "Pico da Rocha Negra", ru = "Вершина Черной горы" },
          how = "drop"
        },
        {
          slot = "LEGS",
          item = 15062,
          how = "craft",
          note = { de = "Lederverarbeitung; mit Teufelssaurierstulpen zusammen +2 % Trefferchance", en = "Leatherworking; together with Devilsaur Gauntlets +2% hit chance", fr = "Travail du cuir ; avec Gantelets diablosaures, +2 % de chances de toucher", es = "Peletería; junto con Guanteletes de demosaurio, +2 % de probabilidad de golpe", pt = "Couraria; junto com Manoplas de Demossauro, +2% de chance de acerto", ru = "Кожевничество; вместе с Рукавицы девизавра +2% меткости" }
        },
        {
          slot = "FEET",
          item = 226881,
          alt = { 13967 },
          how = "quest",
          note = { de = "Mehr Schaden für den Begleiter", en = "Extra damage for your pet", fr = "Plus de dégâts pour le familier", es = "Más daño para la mascota", pt = "Mais dano para o ajudante", ru = "Больше урона питомцу" }
        },
        {
          slot = "FINGER",
          item = 19325,
          how = "reputation",
          note = { de = "Alteractal-Ruf, ehrfürchtig", en = "Alterac Valley reputation, Exalted", fr = "Réputation de la vallée d’Alterac, exalté", es = "Reputación del Valle de Alterac, exaltado", pt = "Reputação do Vale Alterac, exaltado", ru = "Репутация Альтеракской долины, превознесение" }
        },
        {
          slot = "FINGER",
          item = 272408,
          place = { de = "Schlingendorntal", en = "Stranglethorn Vale", fr = "Vallée de Strangleronce", es = "Vega de Tuercespina", pt = "Selva do Espinhaço", ru = "Тернистая долина" },
          how = "vendor"
        },
        {
          slot = "TRINKET",
          item = 13965,
          alt = { 260205 },
          place = { de = "Blackrockspitze", en = "Blackrock Spire", fr = "Pic Rochenoire", es = "Cumbre de Roca Negra", pt = "Pico da Rocha Negra", ru = "Вершина Черной горы" },
          how = "quest",
          note = { de = "Alternative Hochgeborenenforschungstafel nur Allianz (Quest in Azshara)", en = "Alternative Highborne Research Tablet is Alliance only (quest in Azshara)", fr = "Alternative Tablette de recherches de Bien-né réservée à l’Alliance (quête en Azshara)", es = "La alternativa Tablilla de investigación de los Altonato es solo de la Alianza (misión en Azshara)", pt = "A alternativa Tabuleta de Pesquisa Altaneira é só da Aliança (missão em Azshara)", ru = "Альтернатива Табличка с данными высокорожденных — только Альянс (задание в Азшара)" }
        },
        {
          slot = "TRINKET",
          item = 22321,
          alt = { 280071 },
          place = { de = "Blackrockspitze", en = "Blackrock Spire", fr = "Pic Rochenoire", es = "Cumbre de Roca Negra", pt = "Pico da Rocha Negra", ru = "Вершина Черной горы" },
          how = "drop",
          note = { de = "Alternative aus Die Schwarzschlundfeste", en = "Alternative from Blackmaw Hold", fr = "Alternative : Repaire des Noiregueules", es = "Alternativa: Bastión Faucenegra", pt = "Alternativa: Gruta Bocanera", ru = "Альтернатива: Крепость Черночревов" }
        },
        {
          slot = "TWOHAND",
          item = 250619,
          how = "craft",
          note = { de = "Schmiedekunst; Werteträger, Einhandwaffen lohnen nicht", en = "Blacksmithing; a stat stick, one-handers are not worth it", fr = "Forge ; pour les caractéristiques, les armes à une main ne valent pas la peine", es = "Herrería; por sus atributos, las armas de una mano no compensan", pt = "Ferraria; pelos atributos, armas de uma mão não compensam", ru = "Кузнечное дело; ради характеристик, одноручное оружие не стоит того" }
        },
        {
          slot = "RANGED",
          item = 19107,
          alt = { 13023 },
          note = { de = "Für Gruppen; auf Einzelziele ist der schnelle Bogen (Alternative) besser. Herkunft in den Quellen uneinig (zu prüfen)", en = "For groups; on single targets the fast bow (alternative) is better. Sources disagree on where it comes from (to verify)", fr = "Pour les groupes ; sur cible unique, l’arc rapide (alternative) est meilleur. Les sources divergent sur sa provenance (à vérifier)", es = "Para grupos; contra un solo objetivo es mejor el arco rápido (alternativa). Las fuentes no coinciden en su origen (por comprobar)", pt = "Para grupos; em alvo único o arco rápido (alternativa) é melhor. As fontes divergem sobre a origem (a verificar)", ru = "Для групп; по одной цели лучше быстрый лук (альтернатива). Источники расходятся в том, откуда он (требует проверки)" }
        }
      }
    }
  },
  sources = { "Wowhead", "Method", "Icy Veins", "Warcraft Tavern", "Mobalytics", "Blizzard" }
}
})
