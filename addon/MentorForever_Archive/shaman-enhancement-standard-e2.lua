-- Mentor Forever: edition 2 of the built-in guide shaman-enhancement-standard, kept so players can stay on it.
-- Written by tools/guides/archive_guide.py from MentorForever_Shaman/Guide.lua; do not edit by hand.
MentorForever.RegisterArchivedGuide({
  format = "mentor-guide",
  version = 1,
  id = "shaman-enhancement-standard",
  class = "SHAMAN",
  title = { de = "Schamane: Verstärkung 1–60", en = "Shaman: Enhancement 1–60", fr = "Chaman : Amélioration 1–60", es = "Chamán: Mejora 1–60", pt = "Xamã: Aperfeiçoamento 1–60", ru = "Шаман: Совершенствование 1–60" },
  author = "Mentor Forever",
  updated = "2026-12-08",
  game = "1.60.1.71139", -- rule W2: game version this guide is based on
  edition = 2,
  talents = {
    {
      key = "ts",
      tree = 2,
      row = 1,
      col = 2,
      max = 5,
      name = { de = "Donnernde Stöße", en = "Thundering Strikes", fr = "Frappe foudroyante", es = "Golpes de trueno", pt = "Golpes Trovejantes", ru = "Грохочущие удары" },
      spell = 16255,
      note = { de = "+1 % kritische Trefferchance pro Rang für alle Zauber und Angriffe (5/5: +5 %). Kritische Treffer lösen später Schlaghagel aus.", en = "+1% critical strike chance per rank for all spells and attacks (5/5: +5%). Critical strikes later trigger Flurry.", fr = "+1 % de chances de coup critique par rang pour tous les sorts et attaques (5/5 : +5 %). Les coups critiques déclencheront plus tard Rafale.", es = "+1 % de probabilidad de golpe crítico por rango para todos los hechizos y ataques (5/5: +5 %). Los críticos activarán después Aluvión.", pt = "+1% de chance de acerto crítico por grau para todos os feitiços e ataques (5/5: +5%). Os críticos ativarão depois Ímpeto.", ru = "+1% к шансу критического удара за ранг для всех заклинаний и атак (5/5: +5%). Позже критические удары запускают «Шквал»." }
    },
    {
      key = "md",
      tree = 2,
      row = 2,
      col = 2,
      max = 3,
      name = { de = "Geistige Gewandtheit", en = "Mental Dexterity", fr = "Dextérité mentale", es = "Maña mental", pt = "Destreza Mental", ru = "Гибкость разума" },
      spell = 415140,
      note = { de = "Angriffskraft in Höhe von 33 % deiner Intelligenz pro Rang (3/3: 100 %, Stand Hotfix 10. Nov.). Voraussetzung für Schlaghagel.", en = "Attack Power equal to 33% of your Intellect per rank (3/3: 100%, as of the 10 Nov hotfix). Required for Flurry.", fr = "Puissance d’attaque égale à 33 % de votre Intelligence par rang (3/3 : 100 %, correctif du 10 nov.). Requis pour Rafale.", es = "Poder de ataque igual al 33 % de tu Intelecto por rango (3/3: 100 %, según la corrección del 10 nov.). Necesario para Aluvión.", pt = "Poder de ataque igual a 33% do seu Intelecto por grau (3/3: 100%, conforme a correção de 10 nov.). Necessário para Ímpeto.", ru = "Сила атаки, равная 33% интеллекта за ранг (3/3: 100%, по исправлению от 10 нояб.). Нужен для «Шквал»." }
    },
    {
      key = "ak",
      tree = 2,
      row = 1,
      col = 3,
      max = 5,
      name = { de = "Wissen der Ahnen", en = "Ancestral Knowledge", fr = "Connaissance ancestrale", es = "Conocimiento ancestral", pt = "Conhecimento Ancestral", ru = "Знания предков" },
      spell = 17485,
      note = { de = "+2 % Intelligenz pro Rang: mehr Mana und über Geistige Gewandtheit auch mehr Angriffskraft.", en = "+2% Intellect per rank: more Mana and, through Mental Dexterity, more Attack Power too.", fr = "+2 % d’Intelligence par rang : plus de mana et, via Dextérité mentale, plus de puissance d’attaque.", es = "+2 % de Intelecto por rango: más maná y, gracias a Maña mental, también más poder de ataque.", pt = "+2% de Intelecto por grau: mais mana e, via Destreza Mental, também mais poder de ataque.", ru = "+2% к интеллекту за ранг: больше маны, а через «Гибкость разума» и больше силы атаки." }
    },
    {
      key = "sf",
      tree = 2,
      row = 3,
      col = 3,
      max = 1,
      name = { de = "Schamanistischer Fokus", en = "Shamanistic Focus", fr = "Focalisation chamanique", es = "Enfoque chamanístico", pt = "Concentração Xamanística", ru = "Концентрация шамана" },
      spell = 1223030,
      note = { de = "-45 % Manakosten für alle Schocks und Blitzschlagschild. Damit kannst du Schocks bei jeder Abklingzeit nutzen.", en = "-45% Mana cost for all shocks and Lightning Shield. This lets you use shocks on every cooldown.", fr = "-45 % de coût en mana pour tous les horions et Bouclier de foudre. Vous pouvez ainsi lancer les horions à chaque recharge.", es = "-45 % de coste de maná para todos los choques y Escudo de relámpagos. Así puedes usar los choques cada vez que estén listos.", pt = "-45% de custo de mana para todos os choques e Escudo de Raios. Assim você usa os choques sempre que estiverem prontos.", ru = "-45% затрат маны на все шоки и «Щит молний». Так шоки можно применять по каждому восстановлению." }
    },
    {
      key = "ew",
      tree = 2,
      row = 3,
      col = 1,
      max = 3,
      name = { de = "Elementarwaffen", en = "Elemental Weapons", fr = "Armes élémentaires", es = "Armas elementales", pt = "Armas Elementais", ru = "Оружие стихий" },
      spell = 16266,
      note = { de = "Stärkt deine Waffenverzauberungen: Waffe des Felsbeißers +7/13/20 % Angriffskraftbonus, Waffe des Windzorns +13/27/40 %.", en = "Strengthens your weapon imbues: Rockbiter Weapon +7/13/20% Attack Power bonus, Windfury Weapon +13/27/40%.", fr = "Renforce vos enchantements d’arme : Arme Croque-roc +7/13/20 % de bonus de puissance d’attaque, Arme Furie-des-vents +13/27/40 %.", es = "Refuerza tus imbuir de arma: Arma comerrocas +7/13/20 % de bonificación de poder de ataque, Arma tótem Viento Furioso +13/27/40 %.", pt = "Fortalece seus imbuir de arma: Arma Trinca-pedra +7/13/20% de bônus de poder de ataque, Arma de Fúria dos Ventos +13/27/40%.", ru = "Усиливает оружейные чары: «Оружие Камнедробителя» +7/13/20% к бонусу силы атаки, «Оружие неистовства ветра» +13/27/40%." }
    },
    {
      key = "ss",
      tree = 2,
      row = 4,
      col = 3,
      max = 1,
      name = { de = "Sturmschlag", en = "Stormstrike", fr = "Courroux naturel", es = "Golpe de tormenta", pt = "Ataque da Tempestade", ru = "Удар бури" },
      spell = 17364,
      note = { de = "Sofortiger Schlag mit 100 % Waffenschaden; dein nächster Blitzschlag, Kettenblitzschlag oder Erdschock macht 12 Sek. lang 20 % mehr Schaden am Ziel. Dein stärkster Angriff bis 60.", en = "Instant strike for 100% weapon damage; your next Lightning Bolt, Chain Lightning or Earth Shock deals 20% more damage to the target for 12 sec. Your strongest attack until 60.", fr = "Frappe instantanée à 100 % des dégâts de l’arme ; votre prochain Eclair, Chaîne d'éclairs ou Horion de terre inflige 20 % de dégâts en plus à la cible pendant 12 s. Votre attaque la plus forte jusqu’à 60.", es = "Golpe instantáneo con el 100 % del daño del arma; tu siguiente Descarga de relámpagos, Cadena de relámpagos o Choque de tierra hace un 20 % más de daño al objetivo durante 12 s. Tu ataque más fuerte hasta el 60.", pt = "Golpe instantâneo com 100% do dano da arma; seu próximo Raio, Cadeia de Raios ou Choque Terreno causa 20% a mais de dano ao alvo por 12 s. Seu ataque mais forte até o 60.", ru = "Мгновенный удар на 100% урона оружия; следующая «Молния», «Цепная молния» или «Земной шок» в течение 12 сек. наносит цели на 20% больше урона. Ваша сильнейшая атака до 60-го." }
    },
    {
      key = "igw",
      tree = 2,
      row = 4,
      col = 4,
      max = 2,
      name = { de = "Verbesserter Geisterwolf", en = "Improved Ghost Wolf", fr = "Loup fantôme amélioré", es = "Lobo fantasmal mejorado", pt = "Lobo Fantasma Aprimorado", ru = "Улучшенный призрачный волк" },
      spell = 16262,
      note = { de = "-1 Sek. Zauberzeit für Geisterwolf auf Rang 1, auf 2/2 -3 Sek.: dann ein Sofortzauber, auch drinnen. Die Guides wollen 2/2 gleich nach Sturmschlag.", en = "-1 sec cast time for Ghost Wolf at rank 1, -3 sec at 2/2: then it is instant, indoors too. The guides want 2/2 right after Stormstrike.", fr = "-1 s d’incantation pour Loup fantôme au rang 1, -3 s à 2/2 : il devient alors instantané, même en intérieur. Les guides veulent 2/2 juste après Courroux naturel.", es = "-1 s de lanzamiento para Lobo fantasmal en el rango 1, -3 s con 2/2: entonces es instantáneo, también en interiores. Las guías piden 2/2 justo después de Golpe de tormenta.", pt = "-1 s de conjuração para Lobo Fantasma no grau 1, -3 s com 2/2: aí é instantâneo, inclusive em interiores. Os guias querem 2/2 logo depois de Ataque da Tempestade.", ru = "-1 сек. к времени «Призрачный волк» на 1-м ранге, -3 сек. на 2/2: тогда он мгновенный, в том числе в помещениях. Гайды берут 2/2 сразу после «Удар бури»." }
    },
    {
      key = "fl",
      tree = 2,
      row = 4,
      col = 2,
      max = 5,
      name = { de = "Schlaghagel", en = "Flurry", fr = "Rafale", es = "Aluvión", pt = "Ímpeto", ru = "Шквал" },
      spell = 16256,
      note = { de = "Nach einem kritischen Nahkampftreffer +6 % Angriffstempo pro Rang für die nächsten 3 Schläge (5/5: +30 %).", en = "After a melee critical strike +6% attack speed per rank for your next 3 swings (5/5: +30%).", fr = "Après un coup critique en mêlée, +6 % de vitesse d’attaque par rang pour les 3 coups suivants (5/5 : +30 %).", es = "Tras un golpe crítico cuerpo a cuerpo, +6 % de velocidad de ataque por rango para los 3 golpes siguientes (5/5: +30 %).", pt = "Após um acerto crítico corpo a corpo, +6% de velocidade de ataque por grau nos 3 golpes seguintes (5/5: +30%).", ru = "После критического удара в ближнем бою +6% к скорости атаки за ранг на 3 следующих удара (5/5: +30%)." }
    },
    {
      key = "is",
      tree = 2,
      row = 5,
      col = 3,
      max = 2,
      name = { de = "Verbesserter Sturmschlag", en = "Improved Stormstrike", fr = "Frappe-tempête amélioré", es = "Golpe de tormenta mejorado", pt = "Ataque da Tempestade Aprimorado", ru = "Улучшенный удар бури" },
      spell = 1223031,
      note = { de = "Pro Rang 50 % Chance bei Sturmschlag: 15 Sek. lang 50 % Manaregeneration beim Zaubern; außerdem kann Ausweichen oder Parieren die Abklingzeit von Sturmschlag zurücksetzen.", en = "Per rank a 50% chance on Stormstrike: 50% Mana regeneration while casting for 15 sec; dodging or parrying can also reset the cooldown of Stormstrike.", fr = "Par rang, 50 % de chances avec Courroux naturel : 50 % de régénération de mana en incantant pendant 15 s ; une esquive ou une parade peut aussi réinitialiser la recharge de Courroux naturel.", es = "Por rango, un 50 % de probabilidad con Golpe de tormenta: 50 % de regeneración de maná mientras lanzas durante 15 s; esquivar o parar también puede reiniciar el tiempo de reutilización de Golpe de tormenta.", pt = "Por grau, 50% de chance com Ataque da Tempestade: 50% de regeneração de mana ao conjurar por 15 s; esquivar ou aparar também pode reiniciar a recarga de Ataque da Tempestade.", ru = "За ранг 50% шанс при «Удар бури»: 50% восполнения маны во время произнесения на 15 сек.; уклонение или парирование тоже может сбросить восстановление «Удар бури»." }
    },
    {
      key = "mq",
      tree = 2,
      row = 5,
      col = 2,
      max = 2,
      name = { de = "Geistige Schnelligkeit", en = "Mental Quickness", fr = "Rapidité mentale", es = "Presura mental", pt = "Rapidez Mental", ru = "Ментальная скорость" },
      spell = 30812,
      note = { de = "Zauberschaden und Heilung um bis zu 15 % deiner Intelligenz pro Rang. Voraussetzung für Zorn des Scharfsehers.", en = "Spell damage and healing up to 15% of your Intellect per rank. Required for Rage of the Farseer.", fr = "Dégâts et soins des sorts jusqu’à 15 % de votre Intelligence par rang. Requis pour Rage long-voyante.", es = "Daño y sanación de hechizos de hasta el 15 % de tu Intelecto por rango. Necesario para Ira del clarividente.", pt = "Dano e cura mágicos de até 15% do seu Intelecto por grau. Necessário para Fúria do Clarividente.", ru = "Урон и исцеление от заклинаний до 15% интеллекта за ранг. Нужен для «Ярость предсказателя»." }
    },
    {
      key = "msw",
      tree = 2,
      row = 6,
      col = 3,
      max = 5,
      name = { de = "Waffe des Mahlstroms", en = "Maelstrom Weapon", fr = "Arme du Maelström", es = "Arma vorágine", pt = "Arma da Voragem", ru = "Оружие Водоворота" },
      spell = 408498,
      note = { de = "Nahkampftreffer geben Stapel: je Stapel -20 % Zauberzeit und Manakosten für deinen nächsten Blitzschlag, bis 5 Stapel (30 Sek.). Auf 5/5 etwa 10 Auslösungen pro Minute statt 6.", en = "Melee hits build stacks: each stack -20% cast time and Mana cost for your next Lightning Bolt, up to 5 stacks (30 sec). At 5/5 about 10 triggers per minute instead of 6.", fr = "Les coups en mêlée donnent des charges : chacune -20 % de temps d’incantation et de coût en mana pour votre prochain Eclair, jusqu’à 5 charges (30 s). À 5/5, environ 10 déclenchements par minute au lieu de 6.", es = "Los golpes cuerpo a cuerpo dan cargas: cada una -20 % de tiempo de lanzamiento y coste de maná para tu siguiente Descarga de relámpagos, hasta 5 cargas (30 s). Con 5/5 unas 10 activaciones por minuto en vez de 6.", pt = "Golpes corpo a corpo geram cargas: cada uma -20% de tempo de conjuração e custo de mana do próximo Raio, até 5 cargas (30 s). Com 5/5 cerca de 10 ativações por minuto em vez de 6.", ru = "Удары в ближнем бою дают заряды: каждый -20% к времени произнесения и затратам маны следующей «Молния», до 5 зарядов (30 сек.). На 5/5 около 10 срабатываний в минуту вместо 6." }
    },
    {
      key = "rotf",
      tree = 2,
      row = 7,
      col = 2,
      max = 1,
      name = { de = "Zorn des Scharfsehers", en = "Rage of the Farseer", fr = "Rage long-voyante", es = "Ira del clarividente", pt = "Fúria do Clarividente", ru = "Ярость предсказателя" },
      spell = 425336,
      note = { de = "+30 % Angriffstempo für 25 Sek. auf Knopfdruck. Für schwere Kämpfe und größere Gruppen.", en = "+30% attack speed for 25 sec on demand. For hard fights and bigger pulls.", fr = "+30 % de vitesse d’attaque pendant 25 s, à la demande. Pour les combats durs et les gros groupes.", es = "+30 % de velocidad de ataque durante 25 s a demanda. Para combates duros y grupos grandes.", pt = "+30% de velocidade de ataque por 25 s quando quiser. Para lutas difíceis e grupos maiores.", ru = "+30% к скорости атаки на 25 сек. по нажатию. Для тяжелых боев и больших групп врагов." }
    },
    {
      key = "sw",
      tree = 2,
      row = 5,
      col = 1,
      max = 1,
      name = { de = "Waffen der Geister", en = "Spirit Weapons", fr = "Armes spirituelles", es = "Armas de espíritu", pt = "Armas Espirituais", ru = "Духовное оружие" },
      spell = 16268,
      note = { de = "Du kannst Nahkampfangriffe parieren; ohne Waffe des Felsbeißers erzeugst du 30 % weniger Bedrohung, mit ihr 30 % mehr.", en = "You can parry melee attacks; without Rockbiter Weapon you generate 30% less threat, with it 30% more.", fr = "Vous pouvez parer les attaques en mêlée ; sans Arme Croque-roc, vous générez 30 % de menace en moins, avec elle 30 % de plus.", es = "Puedes parar ataques cuerpo a cuerpo; sin Arma comerrocas generas un 30 % menos de amenaza, con ella un 30 % más.", pt = "Você pode aparar ataques corpo a corpo; sem Arma Trinca-pedra gera 30% menos ameaça, com ela 30% mais.", ru = "Вы можете парировать атаки ближнего боя; без «Оружие Камнедробителя» вы создаете на 30% меньше угрозы, с ним — на 30% больше." }
    },
    {
      key = "conc",
      tree = 1,
      row = 1,
      col = 3,
      max = 5,
      name = { de = "Erschütterung", en = "Concussion", fr = "Commotion", es = "Concusión", pt = "Concussão", ru = "Сотрясение мозга" },
      spell = 16035,
      note = { de = "+1 % Schaden pro Rang für Blitzschlag, Kettenblitzschlag und Erdschock (5/5: +5 %).", en = "+1% damage per rank for Lightning Bolt, Chain Lightning and Earth Shock (5/5: +5%).", fr = "+1 % de dégâts par rang pour Eclair, Chaîne d'éclairs et Horion de terre (5/5 : +5 %).", es = "+1 % de daño por rango para Descarga de relámpagos, Cadena de relámpagos y Choque de tierra (5/5: +5 %).", pt = "+1% de dano por grau para Raio, Cadeia de Raios e Choque Terreno (5/5: +5%).", ru = "+1% урона за ранг для «Молния», «Цепная молния» и «Земной шок» (5/5: +5%)." }
    },
    {
      key = "ed",
      tree = 1,
      row = 2,
      col = 1,
      max = 3,
      name = { de = "Elementarverwüstung", en = "Elemental Devastation", fr = "Dévastation élémentaire", es = "Devastación elemental", pt = "Devastação Elemental", ru = "Опустошение Духов стихии" },
      spell = 30160,
      note = { de = "Nach einem kritischen Treffer mit einem Direktschadenszauber 10 Sek. lang +3 % kritische Trefferchance im Nahkampf pro Rang (3/3: +9 %).", en = "After a critical strike with a direct damage spell +3% melee critical strike chance per rank for 10 sec (3/3: +9%).", fr = "Après un coup critique d’un sort de dégâts directs, +3 % de chances de critique en mêlée par rang pendant 10 s (3/3 : +9 %).", es = "Tras un crítico con un hechizo de daño directo, +3 % de probabilidad de crítico cuerpo a cuerpo por rango durante 10 s (3/3: +9 %).", pt = "Após um crítico com feitiço de dano direto, +3% de chance de crítico corpo a corpo por grau por 10 s (3/3: +9%).", ru = "После критического удара заклинанием прямого урона +3% к шансу крита в ближнем бою за ранг на 10 сек. (3/3: +9%)." }
    },
    {
      key = "conv",
      tree = 1,
      row = 1,
      col = 2,
      max = 5,
      name = { de = "Konvektion", en = "Convection", fr = "Convection", es = "Convección", pt = "Convecção", ru = "Конвекция" },
      spell = 16039,
      note = { de = "-2 % Manakosten pro Rang für Schocks, Blitzschlag und Kettenblitzschlag (5/5: -10 %).", en = "-2% Mana cost per rank for shocks, Lightning Bolt and Chain Lightning (5/5: -10%).", fr = "-2 % de coût en mana par rang pour les horions, Eclair et Chaîne d'éclairs (5/5 : -10 %).", es = "-2 % de coste de maná por rango para choques, Descarga de relámpagos y Cadena de relámpagos (5/5: -10 %).", pt = "-2% de custo de mana por grau para choques, Raio e Cadeia de Raios (5/5: -10%).", ru = "-2% затрат маны за ранг на шоки, «Молния» и «Цепная молния» (5/5: -10%)." }
    },
    {
      key = "ef",
      tree = 1,
      row = 3,
      col = 1,
      max = 1,
      name = { de = "Elementarfokus", en = "Elemental Focus", fr = "Focalisation élémentaire", es = "Enfoque elemental", pt = "Concentração Elemental", ru = "Концентрация стихий" },
      spell = 16164,
      note = { de = "10 % Chance nach einem Feuer-, Frost- oder Naturzauber: Der nächste Schadenszauber kostet kein Mana.", en = "10% chance after a Fire, Frost or Nature spell: your next damage spell costs no Mana.", fr = "10 % de chances après un sort de Feu, de Givre ou de Nature : votre prochain sort de dégâts ne coûte pas de mana.", es = "10 % de probabilidad tras un hechizo de Fuego, Escarcha o Naturaleza: tu siguiente hechizo de daño no cuesta maná.", pt = "10% de chance após um feitiço de Fogo, Gelo ou Natureza: seu próximo feitiço de dano não custa mana.", ru = "10% шанс после заклинания огня, льда или природы: следующее заклинание урона не тратит ману." }
    },
    {
      key = "rev",
      tree = 1,
      row = 2,
      col = 2,
      max = 5,
      name = { de = "Nachklingen", en = "Reverberation", fr = "Réverbération", es = "Reverberación", pt = "Reverberação", ru = "Отзвук" },
      spell = 16040,
      note = { de = "-0,2 Sek. Abklingzeit pro Rang für alle Schocks.", en = "-0.2 sec cooldown per rank for all shocks.", fr = "-0,2 s de recharge par rang pour tous les horions.", es = "-0,2 s de tiempo de reutilización por rango para todos los choques.", pt = "-0,2 s de recarga por grau para todos os choques.", ru = "-0,2 сек. к восстановлению всех шоков за ранг." }
    },
    {
      key = "eb",
      tree = 1,
      row = 4,
      col = 4,
      max = 1,
      name = { de = "Erdgebunden", en = "Earthbound", fr = "Lien terrestre", es = "Vinculado a la tierra", pt = "Prisão Terrena", ru = "Узы земли" },
      spell = 1222988,
      note = { de = "Totem der Erdbindung hält nahe Gegner beim Setzen 5 Sek. lang fest.", en = "Earthbind Totem roots nearby enemies for 5 sec when placed.", fr = "Totem de lien terrestre immobilise les ennemis proches pendant 5 s quand il est posé.", es = "Tótem Nexo Terrestre inmoviliza a los enemigos cercanos durante 5 s al colocarlo.", pt = "Totem de Prisão Terrena imobiliza os inimigos próximos por 5 s ao ser posto.", ru = "«Тотем оков земли» при установке обездвиживает ближайших врагов на 5 сек." }
    },
    {
      key = "tbf",
      tree = 1,
      row = 4,
      col = 1,
      max = 2,
      name = { de = "Feuerprobe", en = "Trial by Fire", fr = "Épreuve du feu", es = "Prueba de fuego", pt = "Prova de Fogo", ru = "Испытание огнем" },
      spell = 16086,
      note = { de = "Feuernova +10 % Schaden und -2 Sek. Abklingzeit pro Rang, Totem der glühenden Magma hält 10 Sek. länger.", en = "Fire Nova +10% damage and -2 sec cooldown per rank, Magma Totem lasts 10 sec longer.", fr = "Nova de feu +10 % de dégâts et -2 s de recharge par rang, Totem de Magma dure 10 s de plus.", es = "Nova de Fuego +10 % de daño y -2 s de tiempo de reutilización por rango, Tótem de magma dura 10 s más.", pt = "Nova de Fogo +10% de dano e -2 s de recarga por grau, Totem de Magma dura 10 s a mais.", ru = "«Кольцо огня» +10% урона и -2 сек. восстановления за ранг, «Тотем магмы» действует на 10 сек. дольше." }
    }
  },
  talentOrder = { "ts", "ts", "ts", "ts", "ts", "md", "md", "md", "ak", "ak", "sf", "ew", "ew", "ew", "ak", "ss", "igw", "igw", "fl", "fl", "is", "is", "mq", "mq", "fl", "msw", "msw", "msw", "msw", "msw", "rotf", "fl", "fl", "sw", "conc", "conc", "conc", "conc", "conc", "ed", "ed", "ed", "conv", "conv", "ef", "conv", "conv", "conv", "rev", "eb", "tbf" },
  trainer = {
    {
      level = 1,
      items = {
        {
          ["do"] = "learn",
          spells = { 331 }
        },
        {
          ["do"] = "learn",
          spells = { 403 }
        },
        {
          ["do"] = "learn",
          spells = { 8017 }
        }
      }
    },
    {
      level = 3,
      items = {
        {
          ["do"] = "info",
          note = { de = "Klassenquest der Erde auf deiner Startinsel, schon ab Stufe 3: Bring deinem Lehrer ein Siegel von abtrünnigen Himmelsgeborenen, trink die Erd-Sapta und besiege die kleine Manifestation der Erde; ihren Quarz bringst du zurück. Belohnung: Erdtotem.", en = "Earth class quest on your starting island, already from level 3: bring your trainer a signet from renegade Skyborne, drink the Earth Sapta and defeat the minor manifestation of earth; bring its quartz back. Reward: Earth Totem.", fr = "Quête de classe de la terre sur votre île de départ, dès le niveau 3 : apportez à votre maître une chevalière d’Éolides renégats, buvez la sapta de terre et vainquez la manifestation mineure de terre ; rapportez son quartz. Récompense : Totem de terre.", es = "Misión de clase de tierra en tu isla inicial, ya desde el nivel 3: lleva a tu instructor un sello de cielonatos renegados, bebe la sapta de tierra y derrota a la manifestación menor de tierra; trae su cuarzo. Recompensa: Tótem de tierra.", pt = "Missão de classe da terra na sua ilha inicial, já a partir do nível 3: leve ao seu instrutor um sinete de celonatos renegados, beba a sapta da terra e derrote a manifestação menor da terra; traga o quartzo dela. Recompensa: Totem da Terra.", ru = "Классовое задание земли на стартовом острове, уже с 3-го уровня: принесите учителю печатку небеснорожденных-отступников, выпейте сапту земли и победите малое проявление земли; принесите его кварц. Награда: «Тотем земли»." },
          races = { "SKYBORNE" }
        }
      }
    },
    {
      level = 4,
      items = {
        {
          ["do"] = "learn",
          spells = { 8042 }
        },
        {
          ["do"] = "info",
          note = { de = "Totem der Steinhaut lernst du über eine Klassenquest, nicht beim Lehrer. Die Erd-Klassenquest auf Stufe 4 (Himmelsgeborene ab 3) lehrt es, für jedes Volk.", en = "Stoneskin Totem is learned from a class quest, not from the trainer. The earth class quest at level 4 (Skyborne from 3) teaches it, for every race.", fr = "Totem de Peau de pierre s’apprend par une quête de classe, pas auprès du maître. La quête de classe de la terre au niveau 4 (Éolides dès 3) l’enseigne, pour chaque race.", es = "Tótem piel de piedra se aprende con una misión de clase, no con el instructor. Lo enseña la misión de clase de tierra en el nivel 4 (cielonatos desde el 3), para todas las razas.", pt = "Totem Litopele é aprendido em uma missão de classe, não com o instrutor. A missão de classe da terra no nível 4 (celonatos a partir do 3) o ensina, para todas as raças.", ru = "Тотем каменной кожи изучается в классовом задании, а не у учителя. Его дает классовое задание земли на 4-м уровне (небеснорожденным с 3-го), для любой расы." }
        },
        {
          ["do"] = "info",
          note = { de = "Klassenquest der Erde: Bring der Schamanin neben deinem Lehrer im Startgebiet von Durotar zwei Hufe von Gegnern der Gegend, trink an einem Felsen südlich davon die Erd-Sapta und besiege die kleine Manifestation der Erde; ihren Quarz bringst du zurück. Belohnung: Erdtotem.", en = "Earth class quest: bring the shaman next to your trainer in the Durotar starting area two hooves from local enemies, drink the Earth Sapta at a rock to the south and defeat the minor manifestation of earth; bring its quartz back. Reward: Earth Totem.", fr = "Quête de classe de la terre : apportez à la chamane près de votre maître, dans la zone de départ de Durotar, deux sabots d’ennemis du coin, buvez la sapta de terre à un rocher au sud et vainquez la manifestation mineure de terre ; rapportez son quartz. Récompense : Totem de terre.", es = "Misión de clase de tierra: lleva a la chamana junto a tu instructor, en la zona inicial de Durotar, dos pezuñas de enemigos de la zona, bebe la sapta de tierra en una roca al sur y derrota a la manifestación menor de tierra; trae su cuarzo. Recompensa: Tótem de tierra.", pt = "Missão de classe da terra: leve à xamã ao lado do seu instrutor, na área inicial de Durotar, dois cascos de inimigos da região, beba a sapta da terra numa rocha ao sul e derrote a manifestação menor da terra; traga o quartzo dela. Recompensa: Totem da Terra.", ru = "Классовое задание земли: принесите шаманке рядом с учителем в стартовой зоне «Дуротар» два копыта местных врагов, выпейте сапту земли у скалы к югу и победите малое проявление земли; принесите его кварц. Награда: «Тотем земли»." },
          races = { "ORC", "TROLL" }
        },
        {
          ["do"] = "info",
          note = { de = "Klassenquest der Erde: Bring dem Seher neben deinem Lehrer in Mulgore zwei Ritualsalben von feindlichen Schamanen der Gegend, trink am Kodo Rock östlich des Lagers (etwa 52, 80) die Erd-Sapta und besiege die kleine Manifestation der Erde; ihren Quarz bringst du zurück. Belohnung: Erdtotem.", en = "Earth class quest: bring the seer next to your trainer in Mulgore two ritual salves from enemy shamans nearby, drink the Earth Sapta at Kodo Rock east of the camp (around 52, 80) and defeat the minor manifestation of earth; bring its quartz back. Reward: Earth Totem.", fr = "Quête de classe de la terre : apportez au voyant près de votre maître, à Mulgore, deux baumes rituels de chamans ennemis du coin, buvez la sapta de terre au rocher Kodo Rock, à l’est du camp (vers 52, 80), et vainquez la manifestation mineure de terre ; rapportez son quartz. Récompense : Totem de terre.", es = "Misión de clase de tierra: lleva al vidente junto a tu instructor, en Mulgore, dos ungüentos rituales de chamanes enemigos de la zona, bebe la sapta de tierra en la roca Kodo Rock, al este del campamento (hacia 52, 80), y derrota a la manifestación menor de tierra; trae su cuarzo. Recompensa: Tótem de tierra.", pt = "Missão de classe da terra: leve ao vidente ao lado do seu instrutor, em Mulgore, dois unguentos rituais de xamãs inimigos da região, beba a sapta da terra na rocha Kodo Rock, a leste do acampamento (por volta de 52, 80), e derrote a manifestação menor da terra; traga o quartzo dela. Recompensa: Totem da Terra.", ru = "Классовое задание земли: принесите провидцу рядом с учителем в «Мулгор» две ритуальные мази вражеских шаманов поблизости, выпейте сапту земли у скалы Kodo Rock к востоку от лагеря (около 52, 80) и победите малое проявление земли; принесите его кварц. Награда: «Тотем земли»." },
          races = { "TAUREN" }
        },
        {
          ["do"] = "info",
          note = { de = "Klassenquest der Erde: Bring deinem Lehrer zwei Bärenanhänger von Trollen in Dun Morogh, trink an einem Geisterstein die Erd-Sapta und besiege die kleine Manifestation der Erde; ihren Quarz bringst du zurück. Belohnung: Erdtotem. Verpasst du die Quest, schickt dich ab 10 eine Lehrerin in Dun Morogh zurück.", en = "Earth class quest: bring your trainer two bear pendants from trolls in Dun Morogh, drink the Earth Sapta at a spirit stone and defeat the minor manifestation of earth; bring its quartz back. Reward: Earth Totem. If you miss it, a trainer in Dun Morogh sends you back from 10.", fr = "Quête de classe de la terre : apportez à votre maître deux pendentifs d’ours de trolls à Dun Morogh, buvez la sapta de terre à une pierre spirituelle et vainquez la manifestation mineure de terre ; rapportez son quartz. Récompense : Totem de terre. Si vous la manquez, une maîtresse de Dun Morogh vous y renvoie dès 10.", es = "Misión de clase de tierra: lleva a tu instructor dos colgantes de oso de trols en Dun Morogh, bebe la sapta de tierra en una piedra espiritual y derrota a la manifestación menor de tierra; trae su cuarzo. Recompensa: Tótem de tierra. Si te la saltas, una instructora de Dun Morogh te devuelve allí desde el 10.", pt = "Missão de classe da terra: leve ao seu instrutor dois pingentes de urso de trolls em Dun Morogh, beba a sapta da terra numa pedra espiritual e derrote a manifestação menor da terra; traga o quartzo dela. Recompensa: Totem da Terra. Se perder a missão, uma instrutora em Dun Morogh manda você de volta a partir do 10.", ru = "Классовое задание земли: принесите учителю два медвежьих амулета троллей в «Дун Морог», выпейте сапту земли у камня духов и победите малое проявление земли; принесите его кварц. Награда: «Тотем земли». Если пропустите, с 10-го наставница в «Дун Морог» отправит вас обратно." },
          races = { "DWARF" }
        }
      }
    },
    {
      level = 6,
      items = {
        {
          ["do"] = "learn",
          spells = { 2484 }
        },
        {
          ["do"] = "learn",
          spells = { 332 }
        }
      }
    },
    {
      level = 8,
      items = {
        {
          ["do"] = "learn",
          spells = { 8044 }
        },
        {
          ["do"] = "learn",
          spells = { 529 }
        },
        {
          ["do"] = "learn",
          spells = { 324 }
        },
        {
          ["do"] = "learn",
          spells = { 8018 }
        },
        {
          ["do"] = "learn",
          spells = { 5730 }
        }
      }
    },
    {
      level = 10,
      items = {
        {
          ["do"] = "learn",
          spells = { 8050 }
        },
        {
          ["do"] = "optional",
          spells = { 8024 },
          note = { de = "Zum Leveln nicht nötig: Bis 30 ist Waffe des Felsbeißers laut Guide deutlich stärker, ab 30 nimmst du Waffe des Windzorns.", en = "Not needed for levelling: until 30 Rockbiter Weapon is much stronger according to a guide, from 30 you use Windfury Weapon.", fr = "Inutile pour monter de niveau : jusqu’à 30, Arme Croque-roc est nettement plus forte selon un guide, dès 30 vous prenez Arme Furie-des-vents.", es = "No hace falta para subir: hasta el 30 Arma comerrocas es mucho más fuerte según una guía, desde el 30 usas Arma tótem Viento Furioso.", pt = "Não é preciso para subir: até o 30 Arma Trinca-pedra é bem mais forte segundo um guia, a partir do 30 você usa Arma de Fúria dos Ventos.", ru = "Для прокачки не нужно: до 30-го «Оружие Камнедробителя», по гайду, заметно сильнее, с 30-го вы берете «Оружие неистовства ветра»." }
        },
        {
          ["do"] = "info",
          note = { de = "Totem der Verbrennung lernst du über eine Klassenquest, nicht beim Lehrer. Die Feuer-Klassenquest ab Stufe 10 lehrt es, für jedes Volk.", en = "Searing Totem is learned from a class quest, not from the trainer. The fire class quest from level 10 teaches it, for every race.", fr = "Totem incendiaire s’apprend par une quête de classe, pas auprès du maître. La quête de classe du feu dès le niveau 10 l’enseigne, pour chaque race.", es = "Tótem abrasador se aprende con una misión de clase, no con el instructor. Lo enseña la misión de clase de fuego desde el nivel 10, para todas las razas.", pt = "Totem Calcinante é aprendido em uma missão de classe, não com o instrutor. A missão de classe do fogo a partir do nível 10 o ensina, para todas as raças.", ru = "Опаляющий тотем изучается в классовом задании, а не у учителя. Его дает классовое задание огня с 10-го уровня, для любой расы." }
        },
        {
          ["do"] = "learn",
          spells = { 8075 }
        },
        {
          ["do"] = "info",
          note = { de = "Klassenquest des Feuers: Ein Lehrer schickt dich ins nördliche Brachland, von dort mit einer Fackel nach Durotar. Du bringst Feuerteer und einen Reagenzienbeutel von Gegnern dort, besiegst an einem Kohlenbecken die kleine Manifestation des Feuers und trägst die Fackel zurück. Belohnung: Feuertotem und Totem der Geladenen Flammen.", en = "Fire class quest: a trainer sends you to the north of The Barrens, from there with a torch to Durotar. You bring Fire Tar and a Reagent Pouch from enemies there, defeat the minor manifestation of fire at a brazier and carry the torch back. Reward: Fire Totem and Totem of Charged Flames.", fr = "Quête de classe du feu : un maître vous envoie dans le nord de la zone « Les Tarides », puis avec une torche à Durotar. Vous rapportez du goudron de feu et une bourse de composants des ennemis du coin, vainquez la manifestation mineure de feu à un brasero et rapportez la torche. Récompense : Totem de feu et Totem des flammes chargées.", es = "Misión de clase de fuego: un instructor te envía al norte de Los Baldíos y de allí con una antorcha a Durotar. Traes alquitrán de fuego y una bolsa de componentes de enemigos de la zona, derrotas a la manifestación menor de fuego en un brasero y devuelves la antorcha. Recompensa: Tótem de Fuego y Tótem de las llamas cargadas.", pt = "Missão de classe do fogo: um instrutor manda você ao norte de Sertões e de lá com uma tocha para Durotar. Você traz piche de fogo e uma bolsa de reagentes de inimigos de lá, derrota a manifestação menor do fogo num braseiro e leva a tocha de volta. Recompensa: Totem do Fogo e Totem das Chamas Carregadas.", ru = "Классовое задание огня: учитель посылает вас на север «Степи», оттуда с факелом в «Дуротар». Принесите огненную смолу и мешочек реагентов от местных врагов, победите малое проявление огня у жаровни и отнесите факел обратно. Награда: «Тотем огня» и «Тотем заряженного пламени»." },
          races = { "ORC", "TAUREN", "TROLL" }
        },
        {
          ["do"] = "info",
          note = { de = "Klassenquest des Feuers: Eine Lehrerin schickt dich in den Osten von Dun Morogh, von dort mit einer Fackel nach Loch Modan. Du bringst Feuerteer und einen Reagenzienbeutel von Gegnern dort, besiegst an einem Kohlenbecken die kleine Manifestation des Feuers und trägst die Fackel zurück. Belohnung: Feuertotem und Totem der Geladenen Flammen.", en = "Fire class quest: a trainer sends you to eastern Dun Morogh, from there with a torch to Loch Modan. You bring Fire Tar and a Reagent Pouch from enemies there, defeat the minor manifestation of fire at a brazier and carry the torch back. Reward: Fire Totem and Totem of Charged Flames.", fr = "Quête de classe du feu : une maîtresse vous envoie à l’est de Dun Morogh, puis avec une torche au Loch Modan. Vous rapportez du goudron de feu et une bourse de composants des ennemis du coin, vainquez la manifestation mineure de feu à un brasero et rapportez la torche. Récompense : Totem de feu et Totem des flammes chargées.", es = "Misión de clase de fuego: una instructora te envía al este de Dun Morogh y de allí con una antorcha a Loch Modan. Traes alquitrán de fuego y una bolsa de componentes de enemigos de la zona, derrotas a la manifestación menor de fuego en un brasero y devuelves la antorcha. Recompensa: Tótem de Fuego y Tótem de las llamas cargadas.", pt = "Missão de classe do fogo: uma instrutora manda você ao leste de Dun Morogh e de lá com uma tocha para Loch Modan. Você traz piche de fogo e uma bolsa de reagentes de inimigos de lá, derrota a manifestação menor do fogo num braseiro e leva a tocha de volta. Recompensa: Totem do Fogo e Totem das Chamas Carregadas.", ru = "Классовое задание огня: наставница в «Дун Морог» посылает вас на восток «Дун Морог», оттуда с факелом в «Лок Модан». Принесите огненную смолу и мешочек реагентов от местных врагов, победите малое проявление огня у жаровни и отнесите факел обратно. Награда: «Тотем огня» и «Тотем заряженного пламени»." },
          races = { "DWARF" }
        },
        {
          ["do"] = "info",
          note = { de = "Klassenquest des Feuers auf deiner Startinsel: Mit dem Himmelsschiff von einem Plateau in Mulgore kehrst du zurück. Du besiegst einen gefallenen Himmelspriester und einen Geist, dem nur Feuerschaden schadet, und bringst danach eine Fackel unter Zeitdruck zu einem Kohlenbecken. Belohnung: Feuertotem und Totem der Geladenen Flammen.", en = "Fire class quest on your starting island: you return by skyship from a plateau in Mulgore. You defeat a fallen skypriest and a spirit that only Fire damage hurts, then carry a torch to a brazier against the clock. Reward: Fire Totem and Totem of Charged Flames.", fr = "Quête de classe du feu sur votre île de départ : vous y retournez en aéronef depuis un plateau de Mulgore. Vous vainquez un prêtre du ciel déchu et un esprit que seuls les dégâts de Feu blessent, puis portez une torche à un brasero en temps limité. Récompense : Totem de feu et Totem des flammes chargées.", es = "Misión de clase de fuego en tu isla inicial: vuelves en aeronave desde una meseta de Mulgore. Derrotas a un sacerdote celeste caído y a un espíritu al que solo daña el Fuego, y luego llevas una antorcha a un brasero contrarreloj. Recompensa: Tótem de Fuego y Tótem de las llamas cargadas.", pt = "Missão de classe do fogo na sua ilha inicial: você volta de aeronave a partir de um planalto em Mulgore. Derrota um sacerdote celeste caído e um espírito que só sofre dano de Fogo, depois leva uma tocha a um braseiro contra o relógio. Recompensa: Totem do Fogo e Totem das Chamas Carregadas.", ru = "Классовое задание огня на стартовом острове: вы возвращаетесь на небесном корабле с плато в «Мулгор». Победите падшего небесного жреца и духа, которого ранит только огонь, затем на время донесите факел до жаровни. Награда: «Тотем огня» и «Тотем заряженного пламени»." },
          races = { "SKYBORNE" }
        }
      }
    },
    {
      level = 12,
      items = {
        {
          ["do"] = "learn",
          spells = { 2008 }
        },
        {
          ["do"] = "learn",
          spells = { 408341 }
        },
        {
          ["do"] = "learn",
          spells = { 547 }
        },
        {
          ["do"] = "learn",
          spells = { 370 }
        }
      }
    },
    {
      level = 14,
      items = {
        {
          ["do"] = "learn",
          spells = { 8045 }
        },
        {
          ["do"] = "learn",
          spells = { 548 }
        },
        {
          ["do"] = "learn",
          spells = { 8154 }
        }
      }
    },
    {
      level = 16,
      items = {
        {
          ["do"] = "learn",
          spells = { 526 }
        },
        {
          ["do"] = "learn",
          spells = { 325 }
        },
        {
          ["do"] = "learn",
          spells = { 8019 }
        }
      }
    },
    {
      level = 18,
      items = {
        {
          ["do"] = "learn",
          spells = { 8052 }
        },
        {
          ["do"] = "optional",
          spells = { 8027 },
          note = { de = "Zum Leveln nicht nötig: Bis 30 ist Waffe des Felsbeißers laut Guide deutlich stärker, ab 30 nimmst du Waffe des Windzorns.", en = "Not needed for levelling: until 30 Rockbiter Weapon is much stronger according to a guide, from 30 you use Windfury Weapon.", fr = "Inutile pour monter de niveau : jusqu’à 30, Arme Croque-roc est nettement plus forte selon un guide, dès 30 vous prenez Arme Furie-des-vents.", es = "No hace falta para subir: hasta el 30 Arma comerrocas es mucho más fuerte según una guía, desde el 30 usas Arma tótem Viento Furioso.", pt = "Não é preciso para subir: até o 30 Arma Trinca-pedra é bem mais forte segundo um guia, a partir do 30 você usa Arma de Fúria dos Ventos.", ru = "Для прокачки не нужно: до 30-го «Оружие Камнедробителя», по гайду, заметно сильнее, с 30-го вы берете «Оружие неистовства ветра»." }
        },
        {
          ["do"] = "learn",
          spells = { 913 }
        },
        {
          ["do"] = "learn",
          spells = { 6390 }
        },
        {
          ["do"] = "learn",
          spells = { 8143 }
        }
      }
    },
    {
      level = 20,
      items = {
        {
          ["do"] = "learn",
          spells = { 66842 }
        },
        {
          ["do"] = "learn",
          spells = { 8056 }
        },
        {
          ["do"] = "optional",
          spells = { 8033 },
          note = { de = "Zum Leveln nicht nötig: Bis 30 ist Waffe des Felsbeißers laut Guide deutlich stärker, ab 30 nimmst du Waffe des Windzorns.", en = "Not needed for levelling: until 30 Rockbiter Weapon is much stronger according to a guide, from 30 you use Windfury Weapon.", fr = "Inutile pour monter de niveau : jusqu’à 30, Arme Croque-roc est nettement plus forte selon un guide, dès 30 vous prenez Arme Furie-des-vents.", es = "No hace falta para subir: hasta el 30 Arma comerrocas es mucho más fuerte según una guía, desde el 30 usas Arma tótem Viento Furioso.", pt = "Não é preciso para subir: até o 30 Arma Trinca-pedra é bem mais forte segundo um guia, a partir do 30 você usa Arma de Fúria dos Ventos.", ru = "Для прокачки не нужно: до 30-го «Оружие Камнедробителя», по гайду, заметно сильнее, с 30-го вы берете «Оружие неистовства ветра»." }
        },
        {
          ["do"] = "learn",
          spells = { 2645 }
        },
        {
          ["do"] = "info",
          note = { de = "Totem des heilenden Flusses lernst du über eine Klassenquest, nicht beim Lehrer. Die Wasser-Klassenquest ab Stufe 20 lehrt es, für jedes Volk.", en = "Healing Stream Totem is learned from a class quest, not from the trainer. The water class quest from level 20 teaches it, for every race.", fr = "Totem guérisseur s’apprend par une quête de classe, pas auprès du maître. La quête de classe de l’eau dès le niveau 20 l’enseigne, pour chaque race.", es = "Tótem Corriente de sanación se aprende con una misión de clase, no con el instructor. Lo enseña la misión de clase de agua desde el nivel 20, para todas las razas.", pt = "Totem de Torrente Curativa é aprendido em uma missão de classe, não com o instrutor. A missão de classe da água a partir do nível 20 o ensina, para todas as raças.", ru = "Тотем исцеляющего потока изучается в классовом задании, а не у учителя. Его дает классовое задание воды с 20-го уровня, для любой расы." }
        },
        {
          ["do"] = "learn",
          spells = { 8004 }
        },
        {
          ["do"] = "learn",
          spells = { 915 }
        },
        {
          ["do"] = "learn",
          spells = { 6363 }
        },
        {
          ["do"] = "learn",
          spells = { 36936 }
        },
        {
          ["do"] = "info",
          note = { de = "Klassenquest des Wassers: Ein Lehrer schickt dich ins Brachland. Du füllst drei Wasserschläuche: im Brachland, im Vorgebirge von Hillsbrad und in Ashenvale. Mit der Wasser-Sapta reinigst du im Silberwald eine verderbte Manifestation des Wassers. Belohnung: Wassertotem. Himmelsgeborene laufen laut Icy Veins dieselbe Reihe; eine eigene Fassung für sie kennen die Questdaten nicht (zu prüfen).", en = "Water class quest: a trainer sends you to The Barrens. You fill three waterskins: in The Barrens, in Hillsbrad Foothills and in Ashenvale. With the Water Sapta you cleanse a corrupted manifestation of water in Silverpine Forest. Reward: Water Totem. According to Icy Veins Skyborne run the same chain; the quest data knows no version of their own (to verify).", fr = "Quête de classe de l’eau : un maître vous envoie dans la zone « Les Tarides ». Vous remplissez trois outres : dans cette zone, dans « Contreforts de Hautebrande » et en Orneval. Avec la sapta d’eau, vous purifiez une manifestation d’eau corrompue dans la zone « Forêt des Pins argentés (Silverpine Forest) ». Récompense : Totem d'eau. Selon Icy Veins, les Éolides suivent la même suite ; les données de quête ne connaissent pas de version propre à eux (à vérifier).", es = "Misión de clase de agua: un instructor te envía a Los Baldíos. Llenas tres odres: en Los Baldíos, en Laderas de Trabalomas y en Vallefresno. Con la sapta de agua purificas una manifestación de agua corrupta en Bosque de Argénteos. Recompensa: Tótem de agua. Según Icy Veins, los cielonatos hacen la misma cadena; los datos de misiones no conocen una versión propia para ellos (por comprobar).", pt = "Missão de classe da água: um instrutor manda você para Sertões. Você enche três odres: em Sertões, em Contraforte de Eira dos Montes e em Vale Gris. Com a sapta da água você purifica uma manifestação da água corrompida em Floresta de Pinhaprata. Recompensa: Totem da Água. Segundo a Icy Veins, os celonatos fazem a mesma série; os dados de missões não conhecem uma versão própria para eles (a verificar).", ru = "Классовое задание воды: учитель посылает вас в «Степи». Наполните три бурдюка: в «Степи», в «Предгорья Хилсбрада» и в «Ясеневый лес». С саптой воды очистите оскверненное проявление воды в «Серебряный бор». Награда: «Тотем воды». По Icy Veins небеснорожденные проходят ту же цепочку; своей версии для них в данных заданий нет (требует проверки)." },
          races = { "ORC", "TAUREN", "TROLL", "SKYBORNE" }
        },
        {
          ["do"] = "info",
          note = { de = "Klassenquest des Wassers: Ein Lehrer in Ironforge schickt dich nach Loch Modan und ins Sumpfland. Du füllst drei Wasserschläuche: im Sumpfland, an den Fällen im Rotkammgebirge und in Ashenvale. Mit der Wasser-Sapta reinigst du in Westfall eine Manifestation des Wassers. Belohnung: Wassertotem.", en = "Water class quest: a trainer in Ironforge sends you to Loch Modan and the Wetlands. You fill three waterskins: in the Wetlands, at the falls in the Redridge Mountains and in Ashenvale. With the Water Sapta you cleanse a manifestation of water in Westfall. Reward: Water Totem.", fr = "Quête de classe de l’eau : un maître de Forgefer vous envoie au Loch Modan puis dans la zone « Les Paluns ». Vous remplissez trois outres : dans cette zone, aux chutes de la zone « Les Carmines » et en Orneval. Avec la sapta d’eau, vous purifiez une manifestation d’eau dans la zone « Marche de l'Ouest (Westfall) ». Récompense : Totem d'eau.", es = "Misión de clase de agua: un instructor de Forjaz te envía a Loch Modan y a Los Humedales. Llenas tres odres: en Los Humedales, en las cascadas de Montañas Crestagrana y en Vallefresno. Con la sapta de agua purificas una manifestación de agua en Páramos de Poniente. Recompensa: Tótem de agua.", pt = "Missão de classe da água: um instrutor em Altaforja manda você para Loch Modan e Pantanal. Você enche três odres: em Pantanal, nas cachoeiras de Montanhas Cristarrubra e em Vale Gris. Com a sapta da água você purifica uma manifestação da água em Cerro Oeste. Recompensa: Totem da Água.", ru = "Классовое задание воды: учитель в «Стальгорн» посылает вас в «Лок Модан» и «Болотина». Наполните три бурдюка: в «Болотина», у водопадов в «Красногорье» и в «Ясеневый лес». С саптой воды очистите проявление воды в «Западный Край». Награда: «Тотем воды»." },
          races = { "DWARF" }
        }
      }
    },
    {
      level = 22,
      items = {
        {
          ["do"] = "learn",
          spells = { 2870 }
        },
        {
          ["do"] = "learn",
          spells = { 408342 }
        },
        {
          ["do"] = "learn",
          spells = { 8166 }
        },
        {
          ["do"] = "learn",
          spells = { 437009 }
        },
        {
          ["do"] = "learn",
          spells = { 131 }
        }
      }
    },
    {
      level = 24,
      items = {
        {
          ["do"] = "learn",
          spells = { 20609 }
        },
        {
          ["do"] = "learn",
          spells = { 8046 }
        },
        {
          ["do"] = "optional",
          spells = { 8181 },
          note = { de = "Nur gegen Gegner mit diesem Schadenstyp nötig. Im Schlachtzug wirken Widerstandstotems in Forever auf den ganzen Schlachtzug.", en = "Only needed against enemies with this damage type. In Forever resistance totems affect the whole raid.", fr = "Utile seulement contre des ennemis de ce type de dégâts. Dans Forever, les totems de résistance agissent sur tout le raid.", es = "Solo hace falta contra enemigos con este tipo de daño. En Forever los tótems de resistencia afectan a toda la banda.", pt = "Só é preciso contra inimigos com esse tipo de dano. No Forever os totens de resistência afetam a raide inteira.", ru = "Нужно только против врагов с этим типом урона. В Forever тотемы сопротивления действуют на весь рейд." }
        },
        {
          ["do"] = "learn",
          spells = { 939 }
        },
        {
          ["do"] = "learn",
          spells = { 905 }
        },
        {
          ["do"] = "learn",
          spells = { 10399 }
        },
        {
          ["do"] = "learn",
          spells = { 8155 }
        },
        {
          ["do"] = "learn",
          spells = { 8160 }
        }
      }
    },
    {
      level = 26,
      items = {
        {
          ["do"] = "learn",
          spells = { 6196 }
        },
        {
          ["do"] = "optional",
          spells = { 8030 },
          note = { de = "Zum Leveln nicht nötig: Bis 30 ist Waffe des Felsbeißers laut Guide deutlich stärker, ab 30 nimmst du Waffe des Windzorns.", en = "Not needed for levelling: until 30 Rockbiter Weapon is much stronger according to a guide, from 30 you use Windfury Weapon.", fr = "Inutile pour monter de niveau : jusqu’à 30, Arme Croque-roc est nettement plus forte selon un guide, dès 30 vous prenez Arme Furie-des-vents.", es = "No hace falta para subir: hasta el 30 Arma comerrocas es mucho más fuerte según una guía, desde el 30 usas Arma tótem Viento Furioso.", pt = "Não é preciso para subir: até o 30 Arma Trinca-pedra é bem mais forte segundo um guia, a partir do 30 você usa Arma de Fúria dos Ventos.", ru = "Для прокачки не нужно: до 30-го «Оружие Камнедробителя», по гайду, заметно сильнее, с 30-го вы берете «Оружие неистовства ветра»." }
        },
        {
          ["do"] = "learn",
          spells = { 943 }
        },
        {
          ["do"] = "learn",
          spells = { 8190 }
        },
        {
          ["do"] = "learn",
          spells = { 5675 }
        }
      }
    },
    {
      level = 28,
      items = {
        {
          ["do"] = "optional",
          spells = { 8184 },
          note = { de = "Nur gegen Gegner mit diesem Schadenstyp nötig. Im Schlachtzug wirken Widerstandstotems in Forever auf den ganzen Schlachtzug.", en = "Only needed against enemies with this damage type. In Forever resistance totems affect the whole raid.", fr = "Utile seulement contre des ennemis de ce type de dégâts. Dans Forever, les totems de résistance agissent sur tout le raid.", es = "Solo hace falta contra enemigos con este tipo de daño. En Forever los tótems de resistencia afectan a toda la banda.", pt = "Só é preciso contra inimigos com esse tipo de dano. No Forever os totens de resistência afetam a raide inteira.", ru = "Нужно только против врагов с этим типом урона. В Forever тотемы сопротивления действуют на весь рейд." }
        },
        {
          ["do"] = "learn",
          spells = { 8053 }
        },
        {
          ["do"] = "learn",
          spells = { 8227 }
        },
        {
          ["do"] = "optional",
          spells = { 8038 },
          note = { de = "Zum Leveln nicht nötig: Bis 30 ist Waffe des Felsbeißers laut Guide deutlich stärker, ab 30 nimmst du Waffe des Windzorns.", en = "Not needed for levelling: until 30 Rockbiter Weapon is much stronger according to a guide, from 30 you use Windfury Weapon.", fr = "Inutile pour monter de niveau : jusqu’à 30, Arme Croque-roc est nettement plus forte selon un guide, dès 30 vous prenez Arme Furie-des-vents.", es = "No hace falta para subir: hasta el 30 Arma comerrocas es mucho más fuerte según una guía, desde el 30 usas Arma tótem Viento Furioso.", pt = "Não é preciso para subir: até o 30 Arma Trinca-pedra é bem mais forte segundo um guia, a partir do 30 você usa Arma de Fúria dos Ventos.", ru = "Для прокачки не нужно: до 30-го «Оружие Камнедробителя», по гайду, заметно сильнее, с 30-го вы берете «Оружие неистовства ветра»." }
        },
        {
          ["do"] = "learn",
          spells = { 8008 }
        },
        {
          ["do"] = "learn",
          spells = { 6391 }
        },
        {
          ["do"] = "learn",
          spells = { 546 }
        }
      }
    },
    {
      level = 30,
      items = {
        {
          ["do"] = "learn",
          spells = { 556 }
        },
        {
          ["do"] = "learn",
          spells = { 66843 }
        },
        {
          ["do"] = "learn",
          spells = { 8177 }
        },
        {
          ["do"] = "learn",
          spells = { 6375 }
        },
        {
          ["do"] = "optional",
          spells = { 10595 },
          note = { de = "Nur gegen Gegner mit diesem Schadenstyp nötig. Im Schlachtzug wirken Widerstandstotems in Forever auf den ganzen Schlachtzug.", en = "Only needed against enemies with this damage type. In Forever resistance totems affect the whole raid.", fr = "Utile seulement contre des ennemis de ce type de dégâts. Dans Forever, les totems de résistance agissent sur tout le raid.", es = "Solo hace falta contra enemigos con este tipo de daño. En Forever los tótems de resistencia afectan a toda la banda.", pt = "Só é preciso contra inimigos com esse tipo de dano. No Forever os totens de resistência afetam a raide inteira.", ru = "Нужно только против врагов с этим типом урона. В Forever тотемы сопротивления действуют на весь рейд." }
        },
        {
          ["do"] = "learn",
          spells = { 20608 }
        },
        {
          ["do"] = "learn",
          spells = { 6364 }
        },
        {
          ["do"] = "learn",
          spells = { 8232 }
        },
        {
          ["do"] = "info",
          note = { de = "Klassenquest der Luft: Ein Lehrer schickt dich zu einem Schamanen in Tausend Nadeln. Belohnung: Lufttotem. Danach folgt eine Reihe wie bei der Allianz: der Dungeon Kral von Razorfen, je fünf verdrehte Totems aus vier Gebieten, ein Ritual mit Elitegegnern in Tausend Nadeln und der Weg zu einem Schamanen im Alteracgebirge. Belohnung: eine Waffe zur Wahl, darunter Wut des Sturms, und ein Schild.", en = "Air class quest: a trainer sends you to a shaman in Thousand Needles. Reward: Air Totem. Then a chain follows as for the Alliance: the dungeon Razorfen Kraul, five twisted totems each from four zones, a ritual with elite enemies in Thousand Needles and the way to a shaman in the Alterac Mountains. Reward: a weapon of your choice, among them Rage of the Storm, and a shield.", fr = "Quête de classe de l’air : un maître vous envoie voir un chaman à Mille pointes. Récompense : Totem d'air. Suit une série comme pour l’Alliance : le donjon Kraal de Tranchebauge, cinq totems tordus dans chacune de quatre zones, un rituel avec des ennemis élites à Mille pointes et le chemin vers un chaman dans les Montagnes d'Alterac. Récompense : une arme au choix, dont Rage du cyclone, et un bouclier.", es = "Misión de clase de aire: un instructor te envía a un chamán en Las Mil Agujas. Recompensa: Tótem de aire. Después sigue una cadena como la de la Alianza: la mazmorra Horado Rajacieno, cinco tótems retorcidos de cada una de cuatro zonas, un ritual con enemigos élite en Las Mil Agujas y el camino hasta un chamán en Montañas de Alterac. Recompensa: un arma a elegir, entre ellas Ira de la Tormenta, y un escudo.", pt = "Missão de classe do ar: um instrutor manda você a um xamã em Mil Agulhas. Recompensa: Totem do Ar. Depois vem uma série como a da Aliança: a masmorra Urzal dos Tuscos, cinco totens retorcidos de cada uma de quatro zonas, um ritual com inimigos elite em Mil Agulhas e o caminho até um xamã em Montanhas de Alterac. Recompensa: uma arma à escolha, entre elas Ira da Tempestade, e um escudo.", ru = "Классовое задание воздуха: учитель посылает вас к шаману в «Тысяча Игл». Награда: «Тотем воздуха». Затем следует цепочка, как у Альянса: подземелье «Лабиринты Иглошкурых», по пять искаженных тотемов из четырех зон, ритуал с элитными врагами в «Тысяча Игл» и путь к шаману в «Альтеракские горы». Награда: оружие на выбор, среди них «Ярость бури», и щит." },
          races = { "ORC", "TAUREN", "TROLL", "SKYBORNE" }
        },
        {
          ["do"] = "info",
          note = { de = "Klassenquest der Luft: Ein Lehrer in Ironforge schickt dich ins Arathihochland. Belohnung: Lufttotem. Danach folgen dort: der Dungeon Kral von Razorfen, je fünf verdrehte Totems aus vier Gebieten, ein Ritual mit Elitegegnern in Tausend Nadeln und der Weg zu einem Schamanen im Alteracgebirge. Belohnung: eine Waffe zur Wahl, darunter Wut des Sturms, und ein Schild.", en = "Air class quest: a trainer in Ironforge sends you to the Arathi Highlands. Reward: Air Totem. Then follow: the dungeon Razorfen Kraul, five twisted totems each from four zones, a ritual with elite enemies in Thousand Needles and the way to a shaman in the Alterac Mountains. Reward: a weapon of your choice, among them Rage of the Storm, and a shield.", fr = "Quête de classe de l’air : un maître de Forgefer vous envoie dans les Hautes-terres Arathies. Récompense : Totem d'air. Suivent : le donjon Kraal de Tranchebauge, cinq totems tordus de chacune de quatre zones, un rituel avec des élites à Mille pointes et le chemin vers un chaman des Montagnes d'Alterac. Récompense : une arme au choix, dont Rage du cyclone, et un bouclier.", es = "Misión de clase de aire: un instructor de Forjaz te envía a Tierras Altas de Arathi. Recompensa: Tótem de aire. Siguen: la mazmorra Horado Rajacieno, cinco tótems retorcidos de cada una de cuatro zonas, un ritual con élites en Las Mil Agujas y el camino a un chamán de Montañas de Alterac. Recompensa: un arma a elegir, entre ellas Ira de la Tormenta, y un escudo.", pt = "Missão de classe do ar: um instrutor em Altaforja manda você para Planalto Arathi. Recompensa: Totem do Ar. Seguem: a masmorra Urzal dos Tuscos, cinco totens retorcidos de cada uma de quatro zonas, um ritual com elites em Mil Agulhas e o caminho até um xamã em Montanhas de Alterac. Recompensa: uma arma à escolha, entre elas Ira da Tempestade, e um escudo.", ru = "Классовое задание воздуха: учитель в «Стальгорн» посылает вас в «Нагорье Арати». Награда: «Тотем воздуха». Затем: подземелье «Лабиринты Иглошкурых», по пять искаженных тотемов из четырех зон, ритуал с элитными врагами в «Тысяча Игл» и путь к шаману в «Альтеракские горы». Награда: оружие на выбор, в том числе «Ярость бури», и щит." },
          races = { "DWARF" }
        }
      }
    },
    {
      level = 32,
      items = {
        {
          ["do"] = "learn",
          spells = { 421 }
        },
        {
          ["do"] = "learn",
          spells = { 408343 }
        },
        {
          ["do"] = "learn",
          spells = { 959 }
        },
        {
          ["do"] = "learn",
          spells = { 6041 }
        },
        {
          ["do"] = "learn",
          spells = { 945 }
        },
        {
          ["do"] = "learn",
          spells = { 8012 }
        },
        {
          ["do"] = "learn",
          spells = { 8512 }
        }
      }
    },
    {
      level = 34,
      items = {
        {
          ["do"] = "learn",
          spells = { 8058 }
        },
        {
          ["do"] = "optional",
          spells = { 16314 },
          note = { de = "Ab 30 ersetzt Waffe des Windzorns diese Waffenverzauberung. Nur lernen, wenn du mit Einhandwaffe und Schild tankst: Dann erhöht Waffen der Geister deine Bedrohung um 30 %.", en = "From 30 Windfury Weapon replaces this imbue. Only learn it if you tank with a one-hander and shield: then Spirit Weapons raises your threat by 30%.", fr = "Dès 30, Arme Furie-des-vents remplace cet enchantement d’arme. À apprendre seulement si vous tankez avec arme à une main et bouclier : Armes spirituelles augmente alors votre menace de 30 %.", es = "Desde el 30 Arma tótem Viento Furioso sustituye este imbuir. Apréndelo solo si tanqueas con arma de una mano y escudo: entonces Armas de espíritu sube tu amenaza un 30 %.", pt = "A partir do 30 Arma de Fúria dos Ventos substitui este imbuir. Só aprenda se for tanque com arma de uma mão e escudo: aí Armas Espirituais aumenta sua ameaça em 30%.", ru = "С 30-го это оружейное усиление заменяет «Оружие неистовства ветра». Изучайте, только если танкуете с одноручным оружием и щитом: тогда «Духовное оружие» повышает угрозу на 30%." }
        },
        {
          ["do"] = "learn",
          spells = { 6495 }
        },
        {
          ["do"] = "learn",
          spells = { 10406 }
        }
      }
    },
    {
      level = 36,
      items = {
        {
          ["do"] = "learn",
          spells = { 20610 }
        },
        {
          ["do"] = "learn",
          spells = { 10412 }
        },
        {
          ["do"] = "optional",
          spells = { 16339 },
          note = { de = "Zum Leveln nicht nötig: Bis 30 ist Waffe des Felsbeißers laut Guide deutlich stärker, ab 30 nimmst du Waffe des Windzorns.", en = "Not needed for levelling: until 30 Rockbiter Weapon is much stronger according to a guide, from 30 you use Windfury Weapon.", fr = "Inutile pour monter de niveau : jusqu’à 30, Arme Croque-roc est nettement plus forte selon un guide, dès 30 vous prenez Arme Furie-des-vents.", es = "No hace falta para subir: hasta el 30 Arma comerrocas es mucho más fuerte según una guía, desde el 30 usas Arma tótem Viento Furioso.", pt = "Não é preciso para subir: até o 30 Arma Trinca-pedra é bem mais forte segundo um guia, a partir do 30 você usa Arma de Fúria dos Ventos.", ru = "Для прокачки не нужно: до 30-го «Оружие Камнедробителя», по гайду, заметно сильнее, с 30-го вы берете «Оружие неистовства ветра»." }
        },
        {
          ["do"] = "learn",
          spells = { 8010 }
        },
        {
          ["do"] = "learn",
          spells = { 10585 }
        },
        {
          ["do"] = "learn",
          spells = { 10495 }
        },
        {
          ["do"] = "learn",
          spells = { 15107 }
        }
      }
    },
    {
      level = 37,
      items = {
        {
          ["do"] = "info",
          note = { de = "Klassenquest für beide Fraktionen in Tanaris: Ein seltsames Totem startet einen Lauf mit Zeitlimit bis zum zweiten Totem am Ende eines riesigen Skeletts. Belohnung laut Questdaten nur Erfahrung und Geld.", en = "Class quest for both factions in Tanaris: an odd totem starts a timed run to the second totem at the end of a huge skeleton. According to the quest data the reward is only experience and money.", fr = "Quête de classe pour les deux factions à Tanaris : un totem étrange lance une course chronométrée jusqu’au second totem au bout d’un squelette géant. Selon les données de quête, la récompense n’est que de l’expérience et de l’argent.", es = "Misión de clase para ambas facciones en Tanaris: un tótem extraño inicia una carrera contrarreloj hasta el segundo tótem al final de un esqueleto enorme. Según los datos de la misión, la recompensa es solo experiencia y dinero.", pt = "Missão de classe para as duas facções em Tanaris: um totem estranho inicia uma corrida contra o tempo até o segundo totem no fim de um esqueleto enorme. Segundo os dados da missão, a recompensa é só experiência e dinheiro.", ru = "Классовое задание для обеих фракций в «Танарис»: странный тотем запускает забег на время до второго тотема в конце огромного скелета. По данным задания награда — только опыт и деньги." }
        }
      }
    },
    {
      level = 38,
      items = {
        {
          ["do"] = "learn",
          spells = { 8170 }
        },
        {
          ["do"] = "learn",
          spells = { 8249 }
        },
        {
          ["do"] = "optional",
          spells = { 10478 },
          note = { de = "Nur gegen Gegner mit diesem Schadenstyp nötig. Im Schlachtzug wirken Widerstandstotems in Forever auf den ganzen Schlachtzug.", en = "Only needed against enemies with this damage type. In Forever resistance totems affect the whole raid.", fr = "Utile seulement contre des ennemis de ce type de dégâts. Dans Forever, les totems de résistance agissent sur tout le raid.", es = "Solo hace falta contra enemigos con este tipo de daño. En Forever los tótems de resistencia afectan a toda la banda.", pt = "Só é preciso contra inimigos com esse tipo de dano. No Forever os totens de resistência afetam a raide inteira.", ru = "Нужно только против врагов с этим типом урона. В Forever тотемы сопротивления действуют на весь рейд." }
        },
        {
          ["do"] = "optional",
          spells = { 10456 },
          note = { de = "Zum Leveln nicht nötig: Bis 30 ist Waffe des Felsbeißers laut Guide deutlich stärker, ab 30 nimmst du Waffe des Windzorns.", en = "Not needed for levelling: until 30 Rockbiter Weapon is much stronger according to a guide, from 30 you use Windfury Weapon.", fr = "Inutile pour monter de niveau : jusqu’à 30, Arme Croque-roc est nettement plus forte selon un guide, dès 30 vous prenez Arme Furie-des-vents.", es = "No hace falta para subir: hasta el 30 Arma comerrocas es mucho más fuerte según una guía, desde el 30 usas Arma tótem Viento Furioso.", pt = "Não é preciso para subir: até o 30 Arma Trinca-pedra é bem mais forte segundo um guia, a partir do 30 você usa Arma de Fúria dos Ventos.", ru = "Для прокачки не нужно: до 30-го «Оружие Камнедробителя», по гайду, заметно сильнее, с 30-го вы берете «Оружие неистовства ветра»." }
        },
        {
          ["do"] = "learn",
          spells = { 10391 }
        },
        {
          ["do"] = "learn",
          spells = { 6392 }
        },
        {
          ["do"] = "learn",
          spells = { 8161 }
        }
      }
    },
    {
      level = 40,
      items = {
        {
          ["do"] = "learn",
          spells = { 66844 }
        },
        {
          ["do"] = "learn",
          spells = { 1064 }
        },
        {
          ["do"] = "learn",
          spells = { 930 }
        },
        {
          ["do"] = "learn",
          spells = { 10447 }
        },
        {
          ["do"] = "learn",
          spells = { 6377 }
        },
        {
          ["do"] = "learn",
          spells = { 8005 }
        },
        {
          ["do"] = "learn",
          spells = { 8134 }
        },
        {
          ["do"] = "learn",
          spells = { 6365 }
        },
        {
          ["do"] = "learn",
          spells = { 8235 }
        }
      }
    },
    {
      level = 42,
      items = {
        {
          ["do"] = "learn",
          spells = { 408344 }
        },
        {
          ["do"] = "optional",
          spells = { 10537 },
          note = { de = "Nur gegen Gegner mit diesem Schadenstyp nötig. Im Schlachtzug wirken Widerstandstotems in Forever auf den ganzen Schlachtzug.", en = "Only needed against enemies with this damage type. In Forever resistance totems affect the whole raid.", fr = "Utile seulement contre des ennemis de ce type de dégâts. Dans Forever, les totems de résistance agissent sur tout le raid.", es = "Solo hace falta contra enemigos con este tipo de daño. En Forever los tótems de resistencia afectan a toda la banda.", pt = "Só é preciso contra inimigos com esse tipo de dano. No Forever os totens de resistência afetam a raide inteira.", ru = "Нужно только против врагов с этим типом урона. В Forever тотемы сопротивления действуют на весь рейд." }
        },
        {
          ["do"] = "learn",
          spells = { 8835 }
        },
        {
          ["do"] = "learn",
          spells = { 10613 }
        }
      }
    },
    {
      level = 44,
      items = {
        {
          ["do"] = "learn",
          spells = { 10466 }
        },
        {
          ["do"] = "learn",
          spells = { 10392 }
        },
        {
          ["do"] = "optional",
          spells = { 10600 },
          note = { de = "Nur gegen Gegner mit diesem Schadenstyp nötig. Im Schlachtzug wirken Widerstandstotems in Forever auf den ganzen Schlachtzug.", en = "Only needed against enemies with this damage type. In Forever resistance totems affect the whole raid.", fr = "Utile seulement contre des ennemis de ce type de dégâts. Dans Forever, les totems de résistance agissent sur tout le raid.", es = "Solo hace falta contra enemigos con este tipo de daño. En Forever los tótems de resistencia afectan a toda la banda.", pt = "Só é preciso contra inimigos com esse tipo de dano. No Forever os totens de resistência afetam a raide inteira.", ru = "Нужно только против врагов с этим типом урона. В Forever тотемы сопротивления действуют на весь рейд." }
        },
        {
          ["do"] = "optional",
          spells = { 16315 },
          note = { de = "Ab 30 ersetzt Waffe des Windzorns diese Waffenverzauberung. Nur lernen, wenn du mit Einhandwaffe und Schild tankst: Dann erhöht Waffen der Geister deine Bedrohung um 30 %.", en = "From 30 Windfury Weapon replaces this imbue. Only learn it if you tank with a one-hander and shield: then Spirit Weapons raises your threat by 30%.", fr = "Dès 30, Arme Furie-des-vents remplace cet enchantement d’arme. À apprendre seulement si vous tankez avec arme à une main et bouclier : Armes spirituelles augmente alors votre menace de 30 %.", es = "Desde el 30 Arma tótem Viento Furioso sustituye este imbuir. Apréndelo solo si tanqueas con arma de una mano y escudo: entonces Armas de espíritu sube tu amenaza un 30 %.", pt = "A partir do 30 Arma de Fúria dos Ventos substitui este imbuir. Só aprenda se for tanque com arma de uma mão e escudo: aí Armas Espirituais aumenta sua ameaça em 30%.", ru = "С 30-го это оружейное усиление заменяет «Оружие неистовства ветра». Изучайте, только если танкуете с одноручным оружием и щитом: тогда «Духовное оружие» повышает угрозу на 30%." }
        },
        {
          ["do"] = "learn",
          spells = { 10407 }
        }
      }
    },
    {
      level = 46,
      items = {
        {
          ["do"] = "learn",
          spells = { 10622 }
        },
        {
          ["do"] = "optional",
          spells = { 16341 },
          note = { de = "Zum Leveln nicht nötig: Bis 30 ist Waffe des Felsbeißers laut Guide deutlich stärker, ab 30 nimmst du Waffe des Windzorns.", en = "Not needed for levelling: until 30 Rockbiter Weapon is much stronger according to a guide, from 30 you use Windfury Weapon.", fr = "Inutile pour monter de niveau : jusqu’à 30, Arme Croque-roc est nettement plus forte selon un guide, dès 30 vous prenez Arme Furie-des-vents.", es = "No hace falta para subir: hasta el 30 Arma comerrocas es mucho más fuerte según una guía, desde el 30 usas Arma tótem Viento Furioso.", pt = "Não é preciso para subir: até o 30 Arma Trinca-pedra é bem mais forte segundo um guia, a partir do 30 você usa Arma de Fúria dos Ventos.", ru = "Для прокачки не нужно: до 30-го «Оружие Камнедробителя», по гайду, заметно сильнее, с 30-го вы берете «Оружие неистовства ветра»." }
        },
        {
          ["do"] = "learn",
          spells = { 10472 }
        },
        {
          ["do"] = "learn",
          spells = { 10586 }
        },
        {
          ["do"] = "learn",
          spells = { 10496 }
        },
        {
          ["do"] = "learn",
          spells = { 15111 }
        }
      }
    },
    {
      level = 48,
      items = {
        {
          ["do"] = "learn",
          spells = { 20776 }
        },
        {
          ["do"] = "learn",
          spells = { 2860 }
        },
        {
          ["do"] = "learn",
          spells = { 10413 }
        },
        {
          ["do"] = "learn",
          spells = { 10526 }
        },
        {
          ["do"] = "optional",
          spells = { 16355 },
          note = { de = "Zum Leveln nicht nötig: Bis 30 ist Waffe des Felsbeißers laut Guide deutlich stärker, ab 30 nimmst du Waffe des Windzorns.", en = "Not needed for levelling: until 30 Rockbiter Weapon is much stronger according to a guide, from 30 you use Windfury Weapon.", fr = "Inutile pour monter de niveau : jusqu’à 30, Arme Croque-roc est nettement plus forte selon un guide, dès 30 vous prenez Arme Furie-des-vents.", es = "No hace falta para subir: hasta el 30 Arma comerrocas es mucho más fuerte según una guía, desde el 30 usas Arma tótem Viento Furioso.", pt = "Não é preciso para subir: até o 30 Arma Trinca-pedra é bem mais forte segundo um guia, a partir do 30 você usa Arma de Fúria dos Ventos.", ru = "Для прокачки не нужно: до 30-го «Оружие Камнедробителя», по гайду, заметно сильнее, с 30-го вы берете «Оружие неистовства ветра»." }
        },
        {
          ["do"] = "learn",
          spells = { 10395 }
        },
        {
          ["do"] = "learn",
          spells = { 10431 }
        },
        {
          ["do"] = "learn",
          spells = { 10427 }
        }
      }
    },
    {
      level = 50,
      items = {
        {
          ["do"] = "learn",
          spells = { 10462 }
        },
        {
          ["do"] = "learn",
          spells = { 15207 }
        },
        {
          ["do"] = "learn",
          spells = { 10437 }
        },
        {
          ["do"] = "learn",
          spells = { 10486 }
        },
        {
          ["do"] = "info",
          note = { de = "Klassenquest-Reihe der Horde: Ein Lehrer schickt dich zu einem Schamanen im Alteracgebirge. Du sammelst die vier Elemente, Teile für ein Geistertotem und Voodoofedern im Dungeon Zul'Farrak. Belohnung zur Wahl: Handschuhe, Schmuckstück oder Stab.", en = "Horde class quest chain: a trainer sends you to a shaman in the Alterac Mountains. You gather the four elements, parts for a spirit totem and voodoo feathers in the dungeon Zul'Farrak. Reward of your choice: gloves, trinket or staff.", fr = "Suite de quêtes de classe de la Horde : un maître vous envoie voir un chaman dans les Montagnes d'Alterac. Vous rassemblez les quatre éléments, des pièces pour un totem spirituel et des plumes vaudou dans le donjon Zul'Farrak. Récompense au choix : gants, bijou ou bâton.", es = "Cadena de misiones de clase de la Horda: un instructor te envía a un chamán de Montañas de Alterac. Reúnes los cuatro elementos, piezas para un tótem espiritual y plumas vudú en la mazmorra Zul'Farrak. Recompensa a elegir: guantes, abalorio o bastón.", pt = "Série de missões de classe da Horda: um instrutor manda você a um xamã em Montanhas de Alterac. Você junta os quatro elementos, peças para um totem espiritual e penas de vodu na masmorra Zul'Farrak. Recompensa à escolha: luvas, berloque ou cajado.", ru = "Цепочка классовых заданий Орды: учитель посылает вас к шаману в «Альтеракские горы». Соберите четыре стихии, части для тотема духа и перья вуду в подземелье «Зул'Фаррак». Награда на выбор: перчатки, аксессуар или посох." },
          races = { "ORC", "TAUREN", "TROLL", "SKYBORNE" }
        }
      }
    },
    {
      level = 52,
      items = {
        {
          ["do"] = "learn",
          spells = { 408345 }
        },
        {
          ["do"] = "learn",
          spells = { 10448 }
        },
        {
          ["do"] = "learn",
          spells = { 10467 }
        },
        {
          ["do"] = "learn",
          spells = { 10442 }
        },
        {
          ["do"] = "learn",
          spells = { 10614 }
        }
      }
    },
    {
      level = 54,
      items = {
        {
          ["do"] = "learn",
          spells = { 10623 }
        },
        {
          ["do"] = "optional",
          spells = { 10479 },
          note = { de = "Nur gegen Gegner mit diesem Schadenstyp nötig. Im Schlachtzug wirken Widerstandstotems in Forever auf den ganzen Schlachtzug.", en = "Only needed against enemies with this damage type. In Forever resistance totems affect the whole raid.", fr = "Utile seulement contre des ennemis de ce type de dégâts. Dans Forever, les totems de résistance agissent sur tout le raid.", es = "Solo hace falta contra enemigos con este tipo de daño. En Forever los tótems de resistencia afectan a toda la banda.", pt = "Só é preciso contra inimigos com esse tipo de dano. No Forever os totens de resistência afetam a raide inteira.", ru = "Нужно только против врагов с этим типом урона. В Forever тотемы сопротивления действуют на весь рейд." }
        },
        {
          ["do"] = "optional",
          spells = { 16316 },
          note = { de = "Ab 30 ersetzt Waffe des Windzorns diese Waffenverzauberung. Nur lernen, wenn du mit Einhandwaffe und Schild tankst: Dann erhöht Waffen der Geister deine Bedrohung um 30 %.", en = "From 30 Windfury Weapon replaces this imbue. Only learn it if you tank with a one-hander and shield: then Spirit Weapons raises your threat by 30%.", fr = "Dès 30, Arme Furie-des-vents remplace cet enchantement d’arme. À apprendre seulement si vous tankez avec arme à une main et bouclier : Armes spirituelles augmente alors votre menace de 30 %.", es = "Desde el 30 Arma tótem Viento Furioso sustituye este imbuir. Apréndelo solo si tanqueas con arma de una mano y escudo: entonces Armas de espíritu sube tu amenaza un 30 %.", pt = "A partir do 30 Arma de Fúria dos Ventos substitui este imbuir. Só aprenda se for tanque com arma de uma mão e escudo: aí Armas Espirituais aumenta sua ameaça em 30%.", ru = "С 30-го это оружейное усиление заменяет «Оружие неистовства ветра». Изучайте, только если танкуете с одноручным оружием и щитом: тогда «Духовное оружие» повышает угрозу на 30%." }
        },
        {
          ["do"] = "learn",
          spells = { 10408 }
        }
      }
    },
    {
      level = 56,
      items = {
        {
          ["do"] = "learn",
          spells = { 10605 }
        },
        {
          ["do"] = "optional",
          spells = { 16342 },
          note = { de = "Zum Leveln nicht nötig: Bis 30 ist Waffe des Felsbeißers laut Guide deutlich stärker, ab 30 nimmst du Waffe des Windzorns.", en = "Not needed for levelling: until 30 Rockbiter Weapon is much stronger according to a guide, from 30 you use Windfury Weapon.", fr = "Inutile pour monter de niveau : jusqu’à 30, Arme Croque-roc est nettement plus forte selon un guide, dès 30 vous prenez Arme Furie-des-vents.", es = "No hace falta para subir: hasta el 30 Arma comerrocas es mucho más fuerte según una guía, desde el 30 usas Arma tótem Viento Furioso.", pt = "Não é preciso para subir: até o 30 Arma Trinca-pedra é bem mais forte segundo um guia, a partir do 30 você usa Arma de Fúria dos Ventos.", ru = "Для прокачки не нужно: до 30-го «Оружие Камнедробителя», по гайду, заметно сильнее, с 30-го вы берете «Оружие неистовства ветра»." }
        },
        {
          ["do"] = "learn",
          spells = { 10627 }
        },
        {
          ["do"] = "learn",
          spells = { 10396 }
        },
        {
          ["do"] = "learn",
          spells = { 15208 }
        },
        {
          ["do"] = "learn",
          spells = { 10432 }
        },
        {
          ["do"] = "learn",
          spells = { 10587 }
        },
        {
          ["do"] = "learn",
          spells = { 10497 }
        },
        {
          ["do"] = "learn",
          spells = { 15112 }
        }
      }
    },
    {
      level = 58,
      items = {
        {
          ["do"] = "optional",
          spells = { 10538 },
          note = { de = "Nur gegen Gegner mit diesem Schadenstyp nötig. Im Schlachtzug wirken Widerstandstotems in Forever auf den ganzen Schlachtzug.", en = "Only needed against enemies with this damage type. In Forever resistance totems affect the whole raid.", fr = "Utile seulement contre des ennemis de ce type de dégâts. Dans Forever, les totems de résistance agissent sur tout le raid.", es = "Solo hace falta contra enemigos con este tipo de daño. En Forever los tótems de resistencia afectan a toda la banda.", pt = "Só é preciso contra inimigos com esse tipo de dano. No Forever os totens de resistência afetam a raide inteira.", ru = "Нужно только против врагов с этим типом урона. В Forever тотемы сопротивления действуют на весь рейд." }
        },
        {
          ["do"] = "learn",
          spells = { 16387 }
        },
        {
          ["do"] = "learn",
          spells = { 10473 }
        },
        {
          ["do"] = "optional",
          spells = { 16356 },
          note = { de = "Zum Leveln nicht nötig: Bis 30 ist Waffe des Felsbeißers laut Guide deutlich stärker, ab 30 nimmst du Waffe des Windzorns.", en = "Not needed for levelling: until 30 Rockbiter Weapon is much stronger according to a guide, from 30 you use Windfury Weapon.", fr = "Inutile pour monter de niveau : jusqu’à 30, Arme Croque-roc est nettement plus forte selon un guide, dès 30 vous prenez Arme Furie-des-vents.", es = "No hace falta para subir: hasta el 30 Arma comerrocas es mucho más fuerte según una guía, desde el 30 usas Arma tótem Viento Furioso.", pt = "Não é preciso para subir: até o 30 Arma Trinca-pedra é bem mais forte segundo um guia, a partir do 30 você usa Arma de Fúria dos Ventos.", ru = "Для прокачки не нужно: до 30-го «Оружие Камнедробителя», по гайду, заметно сильнее, с 30-го вы берете «Оружие неистовства ветра»." }
        },
        {
          ["do"] = "learn",
          spells = { 10428 }
        },
        {
          ["do"] = "info",
          note = { de = "Klassenquest der Horde: Ein Lehrer in Orgrimmar will zwei seltene Diamanten; dann besiegst du im Dungeon Scholomance einen Todesritter. Belohnung: ein Helm.", en = "Horde class quest: a trainer in Orgrimmar wants an Azerothian Diamond and a Pristine Black Diamond; then you defeat a death knight in the dungeon Scholomance. Reward: a helmet.", fr = "Quête de classe de la Horde : un maître d’Orgrimmar veut deux diamants rares ; vous vainquez ensuite un chevalier de la mort dans le donjon Scholomance. Récompense : un casque.", es = "Misión de clase de la Horda: un instructor de Orgrimmar quiere dos diamantes raros; luego derrotas a un caballero de la muerte en la mazmorra Scholomance. Recompensa: un yelmo.", pt = "Missão de classe da Horda: um instrutor em Orgrimmar quer dois diamantes raros; depois você derrota um cavaleiro da morte na masmorra Scolomântia. Recompensa: um elmo.", ru = "Классовое задание Орды: учитель в «Оргриммар» просит два редких алмаза; затем победите рыцаря смерти в подземелье «Некроситет». Награда: шлем." },
          races = { "ORC", "TAUREN", "TROLL", "SKYBORNE" }
        },
        {
          ["do"] = "info",
          note = { de = "Klassenquest der Allianz: Ein Lehrer in Ironforge will dieselben zwei Diamanten. Laut Questtext braucht er sie für ein Gerät gegen die Dunkelheit tief in der Scholomance; die Folgequest ist noch nicht belegt (zu prüfen).", en = "Alliance class quest: a trainer in Ironforge wants the same two diamonds. According to the quest text he needs them for a device against the darkness deep in Scholomance; the follow-up quest is not confirmed yet (to verify).", fr = "Quête de classe de l’Alliance : un maître de Forgefer veut les deux mêmes diamants. Selon le texte de la quête, il en a besoin pour un appareil contre les ténèbres au fond de Scholomance ; la quête suivante n’est pas encore confirmée (à vérifier).", es = "Misión de clase de la Alianza: un instructor de Forjaz quiere los mismos dos diamantes. Según el texto de la misión, los necesita para un artefacto contra la oscuridad en lo más hondo de Scholomance; la misión siguiente aún no está confirmada (por comprobar).", pt = "Missão de classe da Aliança: um instrutor em Altaforja quer os mesmos dois diamantes. Segundo o texto da missão, ele precisa deles para um aparelho contra a escuridão no fundo de Scolomântia; a missão seguinte ainda não foi confirmada (a verificar).", ru = "Классовое задание Альянса: учитель в «Стальгорн» просит те же два алмаза. По тексту задания они нужны ему для устройства против тьмы в глубинах «Некроситет»; следующее задание пока не подтверждено (требует проверки)." },
          races = { "DWARF" }
        }
      }
    },
    {
      level = 60,
      items = {
        {
          ["do"] = "learn",
          spells = { 20777 }
        },
        {
          ["do"] = "learn",
          spells = { 10414 }
        },
        {
          ["do"] = "learn",
          spells = { 29228 }
        },
        {
          ["do"] = "learn",
          spells = { 25359 }
        },
        {
          ["do"] = "learn",
          spells = { 10463 }
        },
        {
          ["do"] = "learn",
          spells = { 25357 }
        },
        {
          ["do"] = "learn",
          spells = { 10468 }
        },
        {
          ["do"] = "optional",
          spells = { 10601 },
          note = { de = "Nur gegen Gegner mit diesem Schadenstyp nötig. Im Schlachtzug wirken Widerstandstotems in Forever auf den ganzen Schlachtzug.", en = "Only needed against enemies with this damage type. In Forever resistance totems affect the whole raid.", fr = "Utile seulement contre des ennemis de ce type de dégâts. Dans Forever, les totems de résistance agissent sur tout le raid.", es = "Solo hace falta contra enemigos con este tipo de daño. En Forever los tótems de resistencia afectan a toda la banda.", pt = "Só é preciso contra inimigos com esse tipo de dano. No Forever os totens de resistência afetam a raide inteira.", ru = "Нужно только против врагов с этим типом урона. В Forever тотемы сопротивления действуют на весь рейд." }
        },
        {
          ["do"] = "learn",
          spells = { 10438 }
        },
        {
          ["do"] = "learn",
          spells = { 25361 }
        },
        {
          ["do"] = "learn",
          spells = { 16362 }
        }
      }
    }
  },
  macros = {
    {
      key = "M01",
      level = 25,
      name = { de = "Sturmschlag", en = "Stormstrike", fr = "Courroux naturel", es = "Golpe tormenta", pt = "Ataque tempest.", ru = "Уд. бури" },
      body = "#showtooltip\n/startattack\n/cast {spell:17364}",
      icon = 132314,
      note = { de = "Startet den automatischen Nahkampf und wirkt Sturmschlag. So verlierst du nach dem Anziehen keinen Schlag.", en = "Starts auto-attack and casts Stormstrike. That way you lose no swing after the pull.", fr = "Lance l’attaque automatique et Courroux naturel. Vous ne perdez ainsi aucun coup après l’attirage.", es = "Inicia el ataque automático y lanza Golpe de tormenta. Así no pierdes ningún golpe tras atraer.", pt = "Inicia o ataque automático e usa Ataque da Tempestade. Assim você não perde nenhum golpe depois de puxar.", ru = "Включает автоатаку и применяет «Удар бури». Так после начала боя не теряется ни один удар." }
    },
    {
      key = "M02",
      level = 60,
      name = { de = "Schmuck", en = "Trinkets", fr = "Bijoux", es = "Abalorios", pt = "Berloques", ru = "Аксесс." },
      body = "#showtooltip\n/use 13\n/use 14",
      note = { de = "Benutzt beide Schmuckstücke auf einmal. Lohnt erst, wenn du Schmuckstücke mit einem Benutzen-Effekt trägst.", en = "Uses both trinkets at once. Only worth it once you wear trinkets with a use effect.", fr = "Utilise les deux bijoux d’un coup. Utile seulement si vous portez des bijoux avec un effet « Utiliser ».", es = "Usa ambos abalorios a la vez. Solo merece la pena si llevas abalorios con efecto de uso.", pt = "Usa os dois berloques de uma vez. Só vale a pena se você usar berloques com efeito de uso.", ru = "Использует оба аксессуара сразу. Имеет смысл, только если на вас аксессуары с эффектом использования." }
    }
  },
  tips = {
    {
      level = 1,
      text = { de = "Halte Waffe des Felsbeißers auf deiner Waffe; Waffenverzauberungen halten in Forever 60 Min. Ziehe mit Blitzschlag an und kämpfe dann im Nahkampf.", en = "Keep Rockbiter Weapon on your weapon; weapon imbues last 60 min in Forever. Pull with Lightning Bolt, then fight in melee.", fr = "Gardez Arme Croque-roc sur votre arme ; dans Forever, les enchantements d’arme durent 60 min. Attirez avec Eclair, puis combattez au corps à corps.", es = "Mantén Arma comerrocas en tu arma; en Forever los imbuir de arma duran 60 min. Atrae con Descarga de relámpagos y luego lucha cuerpo a cuerpo.", pt = "Mantenha Arma Trinca-pedra na arma; no Forever os imbuir de arma duram 60 min. Puxe com Raio e depois lute corpo a corpo.", ru = "Держите «Оружие Камнедробителя» на оружии; в Forever оружейные чары длятся 60 мин. Выманивайте «Молния», затем деритесь в ближнем бою." }
    },
    {
      level = 4,
      text = { de = "Erdschock ist Schaden, Unterbrechung und erzeugt viel Bedrohung. Mach jetzt die Klassenquest der Erde und behalte ihr Totem in der Tasche.", en = "Earth Shock is damage and an interrupt and causes a lot of threat. Do the earth class quest now and keep its totem in your bags.", fr = "Horion de terre inflige des dégâts, interrompt et génère beaucoup de menace. Faites maintenant la quête de classe de la terre et gardez son totem dans vos sacs.", es = "Choque de tierra hace daño, interrumpe y genera mucha amenaza. Haz ya la misión de clase de tierra y guarda su tótem en la bolsa.", pt = "Choque Terreno causa dano, interrompe e gera muita ameaça. Faça agora a missão de classe da terra e guarde o totem dela na bolsa.", ru = "«Земной шок» наносит урон, прерывает и создает много угрозы. Сейчас выполните классовое задание земли и держите его тотем в сумке." }
    },
    {
      level = 6,
      text = { de = "Mit Totem der Erdbindung hältst du fliehende Gegner auf oder bremst Verfolger.", en = "With Earthbind Totem you stop fleeing enemies or slow down pursuers.", fr = "Avec Totem de lien terrestre, vous retenez les ennemis en fuite ou ralentissez vos poursuivants.", es = "Con Tótem Nexo Terrestre detienes a los enemigos que huyen o frenas a quienes te persiguen.", pt = "Com Totem de Prisão Terrena você segura inimigos fugindo ou freia perseguidores.", ru = "«Тотем оков земли» останавливает убегающих врагов или замедляет преследователей." }
    },
    {
      level = 8,
      text = { de = "Blitzschlagschild hält 10 Min. und sollte immer aktiv sein.", en = "Lightning Shield lasts 10 min; keep it up at all times.", fr = "Bouclier de foudre dure 10 min ; gardez-le toujours actif.", es = "Escudo de relámpagos dura 10 min; mantenlo siempre activo.", pt = "Escudo de Raios dura 10 min; mantenha-o sempre ativo.", ru = "«Щит молний» длится 10 мин.; держите его всегда." }
    },
    {
      level = 10,
      text = { de = "Ab jetzt vor jedem Nahkampf Flammenschock und Totem der Verbrennung. Totems haben in Forever nur 1 Sek. globale Abklingzeit, Stärkungstotems halten 5 Min. Mach jetzt die Klassenquest des Feuers.", en = "From now on Flame Shock and Searing Totem before each melee fight. In Forever totems have only a 1 sec global cooldown, buff totems last 5 min. Do the fire class quest now.", fr = "Désormais, Horion de flammes et Totem incendiaire avant chaque combat. Dans Forever, les totems n’ont qu’1 s de temps de recharge global et les totems de renforcement durent 5 min. Faites maintenant la quête de classe du feu.", es = "Desde ahora, Choque de llamas y Tótem abrasador antes de cada combate. En Forever los tótems solo tienen 1 s de tiempo global y los tótems de mejora duran 5 min. Haz ya la misión de clase de fuego.", pt = "A partir de agora, Choque Flamejante e Totem Calcinante antes de cada luta. No Forever os totens têm só 1 s de recarga global e os totens de bônus duram 5 min. Faça agora a missão de classe do fogo.", ru = "Отныне перед каждым боем «Огненный шок» и «Опаляющий тотем». В Forever у тотемов глобальное восстановление всего 1 сек., тотемы усиления действуют 5 мин. Сейчас выполните классовое задание огня." }
    },
    {
      level = 10,
      text = { de = "Lederverarbeitung und Kürschnerei passen laut einem Guide gut: Dunkle Lederstiefel ab 10, Lederkapuze des Grubenkämpfers ab 20.", en = "According to one guide Leatherworking and Skinning fit well: Dark Leather Boots from 10, Brawler's Leather Hood from 20.", fr = "Selon un guide, Travail du cuir et Dépeçage conviennent bien : Bottes noires en cuir dès 10, Chaperon de bagarreur en cuir dès 20.", es = "Según una guía, Peletería y Desuello encajan bien: Botas de cuero oscuro desde el 10, Caperuza de cuero de camorrista desde el 20.", pt = "Segundo um guia, Couraria e Esfolamento combinam bem: Botas de Couro Escuro a partir do 10, Capuz de Couro do Brigão a partir do 20.", ru = "По одному гайду хорошо подходят кожевничество и снятие шкур: «Темные кожаные сапоги» с 10-го, «Кожаный капюшон бойца» с 20-го." }
    },
    {
      level = 12,
      text = { de = "Feuernova trifft alle Gegner im Umkreis von 10 m um dein aktives Feuertotem. Ohne Feuertotem wirkt sie nicht.", en = "Fire Nova hits all enemies within 10 yd of your active Fire totem. Without a Fire totem it does nothing.", fr = "Nova de feu touche tous les ennemis à 10 m de votre totem de feu actif. Sans totem de feu, il ne fait rien.", es = "Nova de Fuego golpea a todos los enemigos a 10 m de tu tótem de fuego activo. Sin tótem de fuego no hace nada.", pt = "Nova de Fogo atinge todos os inimigos a até 10 m do seu totem de fogo ativo. Sem totem de fogo não faz nada.", ru = "«Кольцо огня» бьет всех врагов в 10 м от вашего активного тотема огня. Без тотема огня она не действует." }
    },
    {
      level = 16,
      text = { de = "Für Zweihand-Streitkolben und -Äxte brauchst du kein Talent mehr; die Waffenfertigkeit lernst du beim Waffenlehrer (Streitkolben in Ironforge und Thunder Bluff, Äxte in Ironforge und Orgrimmar).", en = "Two-handed maces and axes no longer need a talent; you learn the weapon skill at the weapon master (maces in Ironforge and Thunder Bluff, axes in Ironforge and Orgrimmar).", fr = "Les masses et haches à deux mains ne demandent plus de talent ; la compétence s’apprend chez le maître d’armes (masses à Forgefer et Thunder Bluff, haches à Forgefer et Orgrimmar).", es = "Las mazas y hachas de dos manos ya no necesitan talento; la habilidad se aprende con el maestro de armas (mazas en Forjaz y Cima del Trueno, hachas en Forjaz y Orgrimmar).", pt = "Maças e machados de duas mãos não precisam mais de talento; a perícia se aprende com o mestre de armas (maças em Altaforja e Penhasco do Trovão, machados em Altaforja e Orgrimmar).", ru = "Двуручным булавам и топорам больше не нужен талант; навык изучается у мастера оружия (булавы — в «Стальгорн» и «Громовой Утес», топоры — в «Стальгорн» и «Оргриммар»)." }
    },
    {
      level = 20,
      text = { de = "Geisterwolf gibt 40 % Tempo, nur im Freien. Lege deine Totems auf die Totemleiste: Ruf der Elemente setzt bis zu vier auf einmal, Totemischer Rückruf holt sie zurück und erstattet 25 % ihres Manas. Mach jetzt die Klassenquest des Wassers.", en = "Ghost Wolf gives 40% speed, outdoors only. Put your totems on the totem bar: Call of the Elements places up to four at once, Totemic Recall recalls them and refunds 25% of their Mana. Do the water class quest now.", fr = "Loup fantôme donne 40 % de vitesse, en extérieur seulement. Placez vos totems dans la barre de totems : Appel des éléments en pose jusqu’à quatre d’un coup, Rappel totémique les rappelle et rend 25 % de leur mana. Faites maintenant la quête de classe de l’eau.", es = "Lobo fantasmal da un 40 % de velocidad, solo al aire libre. Pon tus tótems en la barra de tótems: Llamada de los elementos coloca hasta cuatro a la vez, Regreso totémico los retira y devuelve el 25 % de su maná. Haz ya la misión de clase de agua.", pt = "Lobo Fantasma dá 40% de velocidade, só ao ar livre. Ponha seus totens na barra de totens: Chamado dos Elementos põe até quatro de uma vez, Revocação Totêmica os recolhe e devolve 25% da mana deles. Faça agora a missão de classe da água.", ru = "«Призрачный волк» дает 40% скорости, только на открытом воздухе. Разместите тотемы на панели тотемов: «Зов Стихий» ставит до четырех сразу, «Возвращение тотемов» убирает их и возвращает 25% их маны. Сейчас выполните классовое задание воды." }
    },
    {
      level = 22,
      text = { de = "Totemischer Ruf versetzt deine aktiven Totems zu dir (seit 2. Nov., vorher hieß der Zauber anders und zielte auf den Boden).", en = "Totemic Call moves your active totems to you (since 2 Nov; before, the spell had another name and targeted the ground).", fr = "Appel totémique déplace vos totems actifs jusqu’à vous (depuis le 2 nov. ; avant, le sort avait un autre nom et ciblait le sol).", es = "Llamada totémica lleva tus tótems activos hasta ti (desde el 2 nov.; antes el hechizo tenía otro nombre y apuntaba al suelo).", pt = "Chamado Totêmico leva seus totens ativos até você (desde 2 nov.; antes o feitiço tinha outro nome e mirava o chão).", ru = "«Зов тотемов» переносит ваши активные тотемы к вам (с 2 нояб.; раньше заклинание называлось иначе и наводилось на землю)." }
    },
    {
      level = 25,
      text = { de = "Sturmschlag: direkt danach Erdschock oder ab 35 einen Blitzschlag aus Waffe des Mahlstroms setzen, um die +20 % zu nutzen. Das Makro Sturmschlag startet dabei den Nahkampf.", en = "Stormstrike: follow it right away with Earth Shock or, from 35, a Lightning Bolt from Maelstrom Weapon to use the +20%. The Stormstrike macro also starts melee.", fr = "Courroux naturel : enchaînez aussitôt Horion de terre ou, dès 35, un Eclair de Arme du Maelström pour profiter des +20 %. La macro Courroux naturel lance aussi l’attaque.", es = "Golpe de tormenta: sigue enseguida con Choque de tierra o, desde el 35, con un Descarga de relámpagos de Arma vorágine para aprovechar el +20 %. La macro de golpe de tormenta también inicia el ataque.", pt = "Ataque da Tempestade: emende logo Choque Terreno ou, a partir do 35, um Raio de Arma da Voragem para aproveitar os +20%. A macro do ataque também inicia o combate corpo a corpo.", ru = "«Удар бури»: сразу за ним «Земной шок» или с 35-го «Молния» от «Оружие Водоворота», чтобы использовать +20%. Макрос удара бури заодно включает автоатаку." }
    },
    {
      level = 27,
      text = { de = "Mit Verbesserter Geisterwolf 2/2 ist Geisterwolf ein Sofortzauber und geht auch drinnen; laut Guide bist du damit bis 39 eine der schnellsten Klassen.", en = "With Improved Ghost Wolf 2/2 Ghost Wolf is instant and works indoors too; according to a guide that makes you one of the fastest classes until 39.", fr = "Avec Loup fantôme amélioré 2/2, Loup fantôme est instantané et marche aussi en intérieur ; selon un guide, vous êtes alors l’une des classes les plus rapides jusqu’à 39.", es = "Con Lobo fantasmal mejorado 2/2, Lobo fantasmal es instantáneo y funciona también en interiores; según una guía eres así una de las clases más rápidas hasta el 39.", pt = "Com Lobo Fantasma Aprimorado 2/2, Lobo Fantasma é instantâneo e funciona em interiores; segundo um guia, você é uma das classes mais rápidas até o 39.", ru = "С «Улучшенный призрачный волк» 2/2 «Призрачный волк» мгновенный и работает в помещениях; по гайду вы так до 39-го один из самых быстрых классов." }
    },
    {
      level = 30,
      text = { de = "Wechsle auf eine langsame Zweihandwaffe mit Waffe des Windzorns: 20 % Chance pro Treffer auf zwei Zusatzangriffe. Astraler Rückruf bringt dich zu deinem Gasthaus; für Reinkarnation brauchst du ein Ankh als Reagenz. Mach jetzt die Klassenquest der Luft.", en = "Switch to a slow two-hander with Windfury Weapon: 20% chance per hit for two extra attacks. Astral Recall takes you to your inn; Reincarnation needs an Ankh as reagent. Do the air class quest now.", fr = "Passez à une arme à deux mains lente avec Arme Furie-des-vents : 20 % de chances par coup d’obtenir deux attaques supplémentaires. Rappel astral vous ramène à votre auberge ; Réincarnation demande un ankh comme composant. Faites maintenant la quête de classe de l’air.", es = "Cambia a un arma de dos manos lenta con Arma tótem Viento Furioso: 20 % de probabilidad por golpe de dos ataques extra. Viaje astral te lleva a tu posada; Reencarnación necesita un anj como componente. Haz ya la misión de clase de aire.", pt = "Troque para uma arma de duas mãos lenta com Arma de Fúria dos Ventos: 20% de chance por golpe de dois ataques extras. Revocação Astral leva você à sua estalagem; Reencarnação precisa de um ankh como reagente. Faça agora a missão de classe do ar.", ru = "Переходите на медленное двуручное оружие с «Оружие неистовства ветра»: 20% шанс за удар на две дополнительные атаки. «Астральное возвращение» переносит вас в вашу таверну; для «Восстание из мертвых» нужен анкх. Сейчас выполните классовое задание воздуха." }
    },
    {
      level = 32,
      text = { de = "Totem des Windzorns und Waffe des Windzorns wirken seit dem Hotfix vom 10. Nov. gleichzeitig. Das Totem gibt der ganzen Gruppe Zusatzangriffe mit der Haupthand.", en = "Since the 10 Nov hotfix Windfury Totem and Windfury Weapon work at the same time. The totem gives the whole group extra main-hand attacks.", fr = "Depuis le correctif du 10 nov., Totem Furie-des-vents et Arme Furie-des-vents fonctionnent en même temps. Le totem donne des attaques supplémentaires en main droite à tout le groupe.", es = "Desde la corrección del 10 nov., Tótem Viento Furioso y Arma tótem Viento Furioso funcionan a la vez. El tótem da ataques extra con la mano principal a todo el grupo.", pt = "Desde a correção de 10 nov., Totem de Fúria dos Ventos e Arma de Fúria dos Ventos funcionam ao mesmo tempo. O totem dá ataques extras com a mão principal ao grupo todo.", ru = "С исправления от 10 нояб. «Тотем неистовства ветра» и «Оружие неистовства ветра» работают одновременно. Тотем дает всей группе дополнительные атаки основной рукой." }
    },
    {
      level = 35,
      text = { de = "Achte auf die Stapel von Waffe des Mahlstroms: Bei 5 Stapeln ist Blitzschlag sofort und kostenlos.", en = "Watch the stacks of Maelstrom Weapon: at 5 stacks Lightning Bolt is instant and free.", fr = "Surveillez les charges de Arme du Maelström : à 5 charges, Eclair est instantané et gratuit.", es = "Vigila las cargas de Arma vorágine: con 5 cargas Descarga de relámpagos es instantáneo y gratis.", pt = "Fique de olho nas cargas de Arma da Voragem: com 5 cargas Raio é instantâneo e grátis.", ru = "Следите за зарядами «Оружие Водоворота»: при 5 зарядах «Молния» мгновенная и бесплатная." }
    },
    {
      level = 40,
      text = { de = "Zorn des Scharfsehers ist dein persönlicher Kampfrausch: in schweren Kämpfen, bei größeren Gruppen oder wenn es eng wird. Ab 40 kannst du eine zweite Talentverteilung lernen.", en = "Rage of the Farseer is your personal burst: in hard fights, bigger pulls or when things get tight. From 40 you can learn a second talent spec.", fr = "Rage long-voyante est votre accélération personnelle : dans les combats durs, les gros groupes ou quand ça se gâte. Dès 40, vous pouvez apprendre une seconde répartition de talents.", es = "Ira del clarividente es tu ráfaga personal: en combates duros, grupos grandes o cuando la cosa se pone fea. Desde el 40 puedes aprender una segunda especialización de talentos.", pt = "Fúria do Clarividente é seu surto pessoal: em lutas difíceis, grupos maiores ou quando a coisa aperta. A partir do 40 você pode aprender uma segunda distribuição de talentos.", ru = "«Ярость предсказателя» — ваше личное ускорение: в тяжелых боях, против больших групп или когда становится туго. С 40-го можно изучить второй набор талантов." }
    },
    {
      level = 40,
      text = { de = "Zünde Kochendes Blut zusammen mit Zorn des Scharfsehers; laut Guide glänzen Orcs damit in kurzen Kämpfen.", en = "Use Blood Fury together with Rage of the Farseer; according to a guide Orcs shine in short fights that way.", fr = "Déclenchez Fureur sanguinaire avec Rage long-voyante ; selon un guide, les Orcs brillent ainsi dans les combats courts.", es = "Activa Furia sangrienta junto con Ira del clarividente; según una guía, así los Orcos brillan en combates cortos.", pt = "Use Fúria Sangrenta junto com Fúria do Clarividente; segundo um guia, assim os Orcs brilham em lutas curtas.", ru = "Включайте «Кровавое неистовство» вместе с «Ярость предсказателя»; по гайду так орки блистают в коротких боях." },
      races = { "ORC" }
    },
    {
      level = 40,
      text = { de = "Zünde Berserker zusammen mit Zorn des Scharfsehers; laut Guide glänzen Trolle damit in kurzen Kämpfen.", en = "Use Berserking together with Rage of the Farseer; according to a guide Trolls shine in short fights that way.", fr = "Déclenchez Berserker avec Rage long-voyante ; selon un guide, les Trolls brillent ainsi dans les combats courts.", es = "Activa Iracundia junto con Ira del clarividente; según una guía, así los Trols brillan en combates cortos.", pt = "Use Berserk junto com Fúria do Clarividente; segundo um guia, assim os Trolls brilham em lutas curtas.", ru = "Включайте «Боевое исступление» вместе с «Ярость предсказателя»; по гайду так тролли блистают в коротких боях." },
      races = { "TROLL" }
    },
    {
      level = 42,
      text = { de = "Totem der luftgleichen Anmut gibt Beweglichkeit und wirkt seit Oktober auf den ganzen Schlachtzug, ebenso Totem der Erdstärke, Totem des Windzorns und Totem der Flammenzunge. Pro Element steht nur ein Totem.", en = "Grace of Air Totem gives Agility and since October affects the whole raid, as do Strength of Earth Totem, Windfury Totem and Flametongue Totem. Only one totem per element can stand.", fr = "Totem de Grâce aérienne donne de l’Agilité et agit depuis octobre sur tout le raid, comme Totem de Force de la Terre, Totem Furie-des-vents et Totem Langue de feu. Un seul totem par élément peut être posé.", es = "Tótem gracia del aire da Agilidad y desde octubre afecta a toda la banda, igual que Tótem Fuerza de la tierra, Tótem Viento Furioso y Tótem lengua de Fuego. Solo puede haber un tótem por elemento.", pt = "Totem da Graça do Ar dá Agilidade e desde outubro afeta a raide inteira, assim como Totem da Força da Terra, Totem de Fúria dos Ventos e Totem de Labaredas. Só pode haver um totem por elemento.", ru = "«Тотем легкости воздуха» дает ловкость и с октября действует на весь рейд, как и «Тотем силы земли», «Тотем неистовства ветра» и «Тотем языка пламени». На каждую стихию — только один тотем." }
    },
    {
      level = 50,
      text = { de = "Die Klassenquest-Reihe im Alteracgebirge führt dich bis Zul'Farrak; sammle die Elemente schon beim Leveln.", en = "The class quest chain in the Alterac Mountains takes you all the way to Zul'Farrak; gather the elements while you level.", fr = "La suite de quêtes de classe des Montagnes d'Alterac vous mène jusqu’à Zul'Farrak ; ramassez les éléments en montant de niveau.", es = "La cadena de misiones de clase de Montañas de Alterac te lleva hasta Zul'Farrak; reúne los elementos mientras subes.", pt = "A série de missões de classe em Montanhas de Alterac leva você até Zul'Farrak; junte os elementos enquanto sobe.", ru = "Цепочка классовых заданий в «Альтеракские горы» ведет вас до «Зул'Фаррак»; собирайте стихии по ходу прокачки." },
      races = { "ORC", "TAUREN", "TROLL", "SKYBORNE" }
    },
    {
      level = 58,
      text = { de = "Für den Schlachtzug brauchst du mindestens 8 % Trefferchance; sammle schon jetzt Ausrüstung mit Treffer. Präzision des Handwerkers gibt Zwergen 1 %.", en = "For raids you need at least 8% hit chance; start collecting gear with hit now. Artisan's Precision gives Dwarves 1%.", fr = "Pour les raids, il vous faut au moins 8 % de toucher ; commencez dès maintenant à réunir de l’équipement avec du toucher. Précision artisanale donne 1 % aux Nains.", es = "Para las bandas necesitas al menos un 8 % de golpe; empieza ya a juntar equipo con golpe. Precisión de artesano da un 1 % a los Enanos.", pt = "Para raides você precisa de pelo menos 8% de acerto; comece já a juntar equipamento com acerto. Precisão do Artífice dá 1% aos Anões.", ru = "Для рейдов нужно не меньше 8% меткости; уже сейчас собирайте снаряжение с меткостью. «Точность мастера» дает дворфам 1%." }
    },
    {
      level = 60,
      text = { de = "Auf 60 den Talentpfad für den Schlachtzug umstellen: siehe die Notiz „Endgame: Umskillen“.", en = "At 60 switch the talent path for raiding: see the note “Endgame: respeccing”.", fr = "Au niveau 60, adaptez la voie de talents pour le raid : voir la note « Endgame : changer de talents ».", es = "En el 60 cambia la ruta de talentos para bandas: mira la nota «Endgame: reasignar talentos».", pt = "No 60 mude a rota de talentos para raides: veja a nota “Endgame: redistribuir talentos”.", ru = "На 60-м перестройте таланты под рейд: см. заметку «Endgame: смена талантов»." }
    }
  },
  notes = {
    {
      title = { de = "Was in Forever anders ist", en = "What is different in Forever", fr = "Ce qui change dans Forever", es = "Qué cambia en Forever", pt = "O que muda no Forever", ru = "Что изменилось в Forever" },
      text = { de = "Totems haben 1 Sek. globale Abklingzeit, Stärkungstotems halten 5 Min., und eine Totemleiste setzt bis zu vier Totems auf einmal (Ruf der Elemente ab 20, zwei weitere Belegungen ab 30 und 40). Feuernova ist kein Totem mehr, sondern ein Zauber an deinem Feuertotem. Waffenverzauberungen halten 60 Min. Neue Talente sind u. a. Geistige Gewandtheit, Schamanistischer Fokus, Waffe des Mahlstroms, Zorn des Scharfsehers und Erdgebunden; Sturmschlag sitzt jetzt in Reihe 4. Talente gibt es ab Stufe 10.", en = "Totems have a 1 sec global cooldown, buff totems last 5 min, and a totem bar places up to four totems at once (Call of the Elements from 20, two more sets from 30 and 40). Fire Nova is no longer a totem but a spell at your Fire totem. Weapon imbues last 60 min. New talents include Mental Dexterity, Shamanistic Focus, Maelstrom Weapon, Rage of the Farseer and Earthbound; Stormstrike now sits in row 4. Talents start at level 10.", fr = "Les totems ont 1 s de temps de recharge global, les totems de renforcement durent 5 min et une barre de totems en pose jusqu’à quatre d’un coup (Appel des éléments dès 20, deux autres jeux dès 30 et 40). Nova de feu n’est plus un totem mais un sort lié à votre totem de feu. Les enchantements d’arme durent 60 min. Parmi les nouveaux talents : Dextérité mentale, Focalisation chamanique, Arme du Maelström, Rage long-voyante et Lien terrestre ; Courroux naturel est désormais en rangée 4. Les talents commencent au niveau 10.", es = "Los tótems tienen 1 s de tiempo global, los tótems de mejora duran 5 min y una barra de tótems coloca hasta cuatro a la vez (Llamada de los elementos desde el 20, dos juegos más desde el 30 y el 40). Nova de Fuego ya no es un tótem, sino un hechizo en tu tótem de fuego. Los imbuir de arma duran 60 min. Talentos nuevos son, entre otros, Maña mental, Enfoque chamanístico, Arma vorágine, Ira del clarividente y Vinculado a la tierra; Golpe de tormenta está ahora en la fila 4. Los talentos empiezan en el nivel 10.", pt = "Os totens têm 1 s de recarga global, os totens de bônus duram 5 min e uma barra de totens põe até quatro de uma vez (Chamado dos Elementos a partir do 20, mais dois conjuntos a partir do 30 e do 40). Nova de Fogo não é mais um totem, e sim um feitiço no seu totem de fogo. Imbuir de arma duram 60 min. Talentos novos incluem Destreza Mental, Concentração Xamanística, Arma da Voragem, Fúria do Clarividente e Prisão Terrena; Ataque da Tempestade agora fica na fileira 4. Os talentos começam no nível 10.", ru = "У тотемов глобальное восстановление 1 сек., тотемы усиления действуют 5 мин., а панель тотемов ставит до четырех тотемов сразу («Зов Стихий» с 20-го, еще два набора с 30-го и 40-го). «Кольцо огня» больше не тотем, а заклинание у вашего тотема огня. Оружейные чары длятся 60 мин. Среди новых талантов — «Гибкость разума», «Концентрация шамана», «Оружие Водоворота», «Ярость предсказателя» и «Узы земли»; «Удар бури» теперь в 4-м ряду. Таланты начинаются с 10-го уровня." }
    },
    {
      title = { de = "Änderungen im November", en = "Changes in November", fr = "Changements de novembre", es = "Cambios de noviembre", pt = "Mudanças de novembro", ru = "Изменения в ноябре" },
      text = { de = "Seit 2. Nov. holt Totemischer Ruf deine Totems zu dir, und Verbesserter Geisterwolf sitzt in Reihe 4. Der Hotfix vom 10. Nov. führte Verstärkung zurück zu Waffe des Windzorns: Sturmschlag 100 % Waffenschaden, Geistige Gewandtheit bis 100 % der Intelligenz, Waffe des Mahlstroms 20 % pro Stapel, und Waffenverzauberung plus Waffentotem wirken gleichzeitig. Seit 18. Nov. verbraucht Totem des Windzorns keine Stapel von Schlaghagel mehr.", en = "Since 2 Nov Totemic Call brings your totems to you, and Improved Ghost Wolf sits in row 4. The 10 Nov hotfix led Enhancement back to Windfury Weapon: Stormstrike 100% weapon damage, Mental Dexterity up to 100% of Intellect, Maelstrom Weapon 20% per stack, and a weapon imbue plus a weapon totem work at the same time. Since 18 Nov Windfury Totem no longer uses up stacks of Flurry.", fr = "Depuis le 2 nov., Appel totémique ramène vos totems jusqu’à vous et Loup fantôme amélioré est en rangée 4. Le correctif du 10 nov. a ramené l’Amélioration vers Arme Furie-des-vents : Courroux naturel à 100 % des dégâts de l’arme, Dextérité mentale jusqu’à 100 % de l’Intelligence, Arme du Maelström à 20 % par charge, et enchantement d’arme plus totem d’arme fonctionnent ensemble. Depuis le 18 nov., Totem Furie-des-vents ne consomme plus les charges de Rafale.", es = "Desde el 2 nov. Llamada totémica trae tus tótems hasta ti y Lobo fantasmal mejorado está en la fila 4. La corrección del 10 nov. devolvió Mejora a Arma tótem Viento Furioso: Golpe de tormenta 100 % del daño del arma, Maña mental hasta el 100 % del Intelecto, Arma vorágine 20 % por carga, e imbuir de arma y tótem de arma funcionan a la vez. Desde el 18 nov. Tótem Viento Furioso ya no gasta cargas de Aluvión.", pt = "Desde 2 nov. Chamado Totêmico traz seus totens até você e Lobo Fantasma Aprimorado fica na fileira 4. A correção de 10 nov. levou o Aperfeiçoamento de volta a Arma de Fúria dos Ventos: Ataque da Tempestade 100% do dano da arma, Destreza Mental até 100% do Intelecto, Arma da Voragem 20% por carga, e imbuir de arma mais totem de arma funcionam ao mesmo tempo. Desde 18 nov. Totem de Fúria dos Ventos não gasta mais cargas de Ímpeto.", ru = "С 2 нояб. «Зов тотемов» переносит тотемы к вам, а «Улучшенный призрачный волк» стоит в 4-м ряду. Исправление от 10 нояб. вернуло «Совершенствование» к «Оружие неистовства ветра»: «Удар бури» — 100% урона оружия, «Гибкость разума» — до 100% интеллекта, «Оружие Водоворота» — 20% за заряд, а оружейные чары и оружейный тотем работают одновременно. С 18 нояб. «Тотем неистовства ветра» больше не тратит заряды «Шквал»." }
    },
    {
      title = { de = "Totems aus den Klassenquests", en = "Totems from the class quests", fr = "Totems des quêtes de classe", es = "Tótems de las misiones de clase", pt = "Totens das missões de classe", ru = "Тотемы из классовых заданий" },
      text = { de = "Die vier Klassenquests der Elemente (Stufe 4, 10, 20 und 30) geben je einen Totemgegenstand: Erdtotem, Feuertotem, Wassertotem und Lufttotem. Laut Spieldaten verlangt jeder Totemzauber den Totemgegenstand seines Elements: Ohne ihn in der Tasche kannst du die Totems dieses Elements nicht setzen. Behalte sie also immer in der Tasche. Verlierst du die Sapta einer Quest, gibt dir der Questgeber eine neue.", en = "The four element class quests (levels 4, 10, 20 and 30) each give a totem item: Earth Totem, Fire Totem, Water Totem and Air Totem. According to the game data every totem spell requires the totem item of its element: without it in your bags you cannot place that element’s totems. So always keep them in your bags. If you lose a quest’s sapta, the quest giver hands you a new one.", fr = "Les quatre quêtes de classe des éléments (niveaux 4, 10, 20 et 30) donnent chacune un totem : Totem de terre, Totem de feu, Totem d'eau et Totem d'air. Selon les données du jeu, chaque sort de totem exige le totem de son élément : sans lui dans vos sacs, vous ne pouvez pas poser les totems de cet élément. Gardez-les donc toujours dans vos sacs. Si vous perdez la sapta d’une quête, le donneur de quête vous en donne une nouvelle.", es = "Las cuatro misiones de clase de los elementos (niveles 4, 10, 20 y 30) dan cada una un tótem: Tótem de tierra, Tótem de Fuego, Tótem de agua y Tótem de aire. Según los datos del juego, cada hechizo de tótem exige el tótem de su elemento: sin él en la bolsa no puedes colocar los tótems de ese elemento. Así que guárdalos siempre en la bolsa. Si pierdes la sapta de una misión, el que la da te entrega otra.", pt = "As quatro missões de classe dos elementos (níveis 4, 10, 20 e 30) dão cada uma um totem: Totem da Terra, Totem do Fogo, Totem da Água e Totem do Ar. Segundo os dados do jogo, cada feitiço de totem exige o totem do seu elemento: sem ele na bolsa você não consegue pôr os totens desse elemento. Por isso guarde-os sempre na bolsa. Se perder a sapta de uma missão, quem a dá entrega outra.", ru = "Четыре классовых задания стихий (4-й, 10-й, 20-й и 30-й уровни) дают по предмету-тотему: «Тотем земли», «Тотем огня», «Тотем воды» и «Тотем воздуха». По игровым данным каждое заклинание тотема требует предмет-тотем своей стихии: без него в сумке тотемы этой стихии не поставить. Поэтому всегда держите их в сумке. Потеряли сапту задания — квестодатель выдаст новую." }
    },
    {
      title = { de = "Talentpfad und Alternative", en = "Talent path and alternative", fr = "Voie de talents et variante", es = "Ruta de talentos y alternativa", pt = "Rota de talentos e alternativa", ru = "Путь талантов и вариант" },
      text = { de = "Bis 43 gehen alle Punkte in Verstärkung: Sturmschlag auf 25, Waffe des Mahlstroms ab 35, Zorn des Scharfsehers auf 40. Danach Elementar für Schockschaden und Mana; am Ende 17/34/0. Ein zweiter Guide ist bis 34 gleich, setzt danach aber Waffe des Mahlstroms etwas später und endet mit 12/34/5 (Gezeitenfokus statt Konvektion).", en = "Until 43 every point goes into Enhancement: Stormstrike at 25, Maelstrom Weapon from 35, Rage of the Farseer at 40. Then Elemental for shock damage and Mana; it ends at 17/34/0. A second guide is the same until 34, then puts Maelstrom Weapon a bit later and ends at 12/34/5 (Tidal Focus instead of Convection).", fr = "Jusqu’à 43, tous les points vont en Amélioration : Courroux naturel à 25, Arme du Maelström dès 35, Rage long-voyante à 40. Ensuite Élémentaire pour les dégâts des horions et le mana ; on finit à 17/34/0. Un second guide est identique jusqu’à 34, place ensuite Arme du Maelström un peu plus tard et finit à 12/34/5 (Focalisation des flots au lieu de Convection).", es = "Hasta el 43 todos los puntos van a Mejora: Golpe de tormenta en el 25, Arma vorágine desde el 35, Ira del clarividente en el 40. Después Elemental para daño de choques y maná; termina en 17/34/0. Una segunda guía es igual hasta el 34, luego pone Arma vorágine algo más tarde y termina en 12/34/5 (Enfoque de las mareas en vez de Convección).", pt = "Até o 43 todos os pontos vão para Aperfeiçoamento: Ataque da Tempestade no 25, Arma da Voragem a partir do 35, Fúria do Clarividente no 40. Depois Elemental para dano de choques e mana; termina em 17/34/0. Um segundo guia é igual até o 34, depois põe Arma da Voragem um pouco mais tarde e termina em 12/34/5 (Concentração das Marés no lugar de Convecção).", ru = "До 43-го все очки идут в «Совершенствование»: «Удар бури» на 25-м, «Оружие Водоворота» с 35-го, «Ярость предсказателя» на 40-м. Затем «Стихии» ради урона шоков и маны; итог 17/34/0. Второй гайд совпадает до 34-го, затем берет «Оружие Водоворота» чуть позже и заканчивает на 12/34/5 («Приливная концентрация» вместо «Конвекция»)." }
    },
    {
      title = { de = "Tanken in Dungeons", en = "Tanking in dungeons", fr = "Tanker en donjon", es = "Tanquear en mazmorras", pt = "Tanque em masmorras", ru = "Танкование в подземельях" },
      text = { de = "Laut einem Guide kannst du beim Leveln Dungeons tanken, wenn du Einhandwaffe und Schild dabeihast: Waffe des Felsbeißers und Erdschock erzeugen viel Bedrohung, und Feuernova erzeugt in Forever die Bedrohung bei dir statt beim Totem. Mit Waffen der Geister steigt die Bedrohung mit Waffe des Felsbeißers um 30 %.", en = "According to one guide you can tank dungeons while levelling if you carry a one-hander and shield: Rockbiter Weapon and Earth Shock cause a lot of threat, and in Forever Fire Nova puts the threat on you instead of the totem. With Spirit Weapons threat with Rockbiter Weapon rises by 30%.", fr = "Selon un guide, vous pouvez tanker des donjons en montant si vous avez une arme à une main et un bouclier : Arme Croque-roc et Horion de terre génèrent beaucoup de menace, et dans Forever Nova de feu génère la menace sur vous plutôt que sur le totem. Avec Armes spirituelles, la menace sous Arme Croque-roc augmente de 30 %.", es = "Según una guía puedes tanquear mazmorras mientras subes si llevas arma de una mano y escudo: Arma comerrocas y Choque de tierra generan mucha amenaza, y en Forever Nova de Fuego genera la amenaza en ti y no en el tótem. Con Armas de espíritu la amenaza con Arma comerrocas sube un 30 %.", pt = "Segundo um guia você pode tanquear masmorras enquanto sobe se levar arma de uma mão e escudo: Arma Trinca-pedra e Choque Terreno geram muita ameaça, e no Forever Nova de Fogo gera a ameaça em você e não no totem. Com Armas Espirituais a ameaça com Arma Trinca-pedra sobe 30%.", ru = "По одному гайду при прокачке можно танковать подземелья, если при себе одноручное оружие и щит: «Оружие Камнедробителя» и «Земной шок» создают много угрозы, а «Кольцо огня» в Forever вешает угрозу на вас, а не на тотем. Со «Духовное оружие» угроза с «Оружие Камнедробителя» растет на 30%." }
    },
    {
      title = { de = "Volk: Zwerg", en = "Race: Dwarf", fr = "Race : Nain", es = "Raza: Enano", pt = "Raça: Anão", ru = "Раса: Дворф" },
      text = { de = "Zwerge sind die einzigen Schamanen der Allianz; ihre Klassenquests laufen über Dun Morogh, Loch Modan und Ironforge. Präzision des Handwerkers gibt +1 % Trefferchance für Zauber und Angriffe, Steingestalt senkt 8 Sek. lang erlittenen körperlichen Schaden um 10 % und entfernt Blutungen, Gifte und Krankheiten (3 Min.). Großwildjäger gibt +5 % Schaden gegen Wildtiere.", en = "Dwarves are the Alliance’s only shamans; their class quests run through Dun Morogh, Loch Modan and Ironforge. Artisan's Precision gives +1% hit chance for spells and attacks, Stoneform lowers physical damage taken by 10% for 8 sec and removes bleeds, poisons and diseases (3 min). Big Game Hunter gives +5% damage against beasts.", fr = "Les Nains sont les seuls chamans de l’Alliance ; leurs quêtes de classe passent par Dun Morogh, le Loch Modan et Forgefer. Précision artisanale donne +1 % de toucher pour les sorts et les attaques, Forme de pierre réduit de 10 % les dégâts physiques subis pendant 8 s et retire saignements, poisons et maladies (3 min). Chasseur de gros gibier donne +5 % de dégâts contre les bêtes.", es = "Los Enanos son los únicos chamanes de la Alianza; sus misiones de clase pasan por Dun Morogh, Loch Modan e Forjaz. Precisión de artesano da +1 % de golpe para hechizos y ataques, Petraforma reduce un 10 % el daño físico recibido durante 8 s y quita sangrados, venenos y enfermedades (3 min). Caza mayor da +5 % de daño contra bestias.", pt = "Os Anões são os únicos xamãs da Aliança; suas missões de classe passam por Dun Morogh, Loch Modan e Altaforja. Precisão do Artífice dá +1% de acerto para feitiços e ataques, Forma de Pedra reduz em 10% o dano físico sofrido por 8 s e remove sangramentos, venenos e doenças (3 min). A Grande Caçada dá +5% de dano contra feras.", ru = "Дворфы — единственные шаманы Альянса; их классовые задания проходят через «Дун Морог», «Лок Модан» и «Стальгорн». «Точность мастера» дает +1% меткости для заклинаний и атак, «Каменная форма» на 8 сек. снижает получаемый физический урон на 10% и снимает кровотечения, яды и болезни (3 мин.). «Охотник на крупную дичь» дает +5% урона по зверям." },
      races = { "DWARF" }
    },
    {
      title = { de = "Volk: Orc", en = "Race: Orc", fr = "Race : Orc", es = "Raza: Orco", pt = "Raça: Orc", ru = "Раса: Орк" },
      text = { de = "Kochendes Blut gibt 15 Sek. lang +10 % Angriffs- und Zaubermacht (2 Min.), Zähigkeit verkürzt Betäubungen um 20 %, Fluch brechen entfernt Flüche und senkt 8 Sek. lang erlittenen Magieschaden um 5 %; Befehlsgewalt bringt dir nichts. Guides sehen Orcs bei der Horde vorn, vor allem in kurzen Kämpfen und im PvP.", en = "Blood Fury gives +10% attack and spell power for 15 sec (2 min), Hardiness shortens stuns by 20%, Shatter Curse removes curses and lowers magic damage taken by 5% for 8 sec; Command does nothing for you. Guides rank Orcs at the top for the Horde, above all in short fights and PvP.", fr = "Fureur sanguinaire donne +10 % de puissance d’attaque et des sorts pendant 15 s (2 min), Solidité raccourcit les étourdissements de 20 %, Bris de malédictions retire les malédictions et réduit de 5 % les dégâts magiques subis pendant 8 s ; Ordre ne vous sert à rien. Les guides placent les Orcs en tête de la Horde, surtout en combat court et en JcJ.", es = "Furia sangrienta da +10 % de poder de ataque y de hechizos durante 15 s (2 min), Firmeza acorta los aturdimientos un 20 %, Trizar maldición quita maldiciones y reduce un 5 % el daño mágico recibido durante 8 s; Ordenar no te sirve. Las guías ponen a los Orcos arriba en la Horda, sobre todo en combates cortos y JcJ.", pt = "Fúria Sangrenta dá +10% de poder de ataque e mágico por 15 s (2 min), Robustez encurta atordoamentos em 20%, Estilhaçar Maldição remove maldições e reduz em 5% o dano mágico sofrido por 8 s; Comando não serve para você. Os guias põem os Orcs no topo da Horda, sobretudo em lutas curtas e JxJ.", ru = "«Кровавое неистовство» на 15 сек. дает +10% к силе атаки и заклинаний (2 мин.), «Твердость» сокращает оглушения на 20%, «Разбивание проклятий» снимает проклятия и на 8 сек. снижает получаемый магический урон на 5%; «Властность» вам ничего не дает. Гайды ставят орков в Орде наверх, особенно в коротких боях и PvP." },
      races = { "ORC" }
    },
    {
      title = { de = "Volk: Troll", en = "Race: Troll", fr = "Race : Troll", es = "Raza: Trol", pt = "Raça: Troll", ru = "Раса: Тролль" },
      text = { de = "Berserker gibt 15 Sek. lang +10 % Zauber- und Angriffstempo (3 Min.), Regeneration lässt 20 % deiner Gesundheitsregeneration im Kampf weiterlaufen, Rasche Regeneration heilt in 6 Sek. 50 % Gesundheit (kanalisiert). Wildtierschlächter gibt +5 % Schaden gegen Wildtiere. Guides sehen Trolle knapp hinter Orcs.", en = "Berserking gives +10% casting and attack speed for 15 sec (3 min), Regeneration keeps 20% of your health regeneration going in combat, Rapid Regeneration heals 50% health over 6 sec (channelled). Beast Slaying gives +5% damage against beasts. Guides see Trolls just behind Orcs.", fr = "Berserker donne +10 % de vitesse d’incantation et d’attaque pendant 15 s (3 min), Régénération maintient 20 % de votre régénération de vie en combat, Régénération rapide rend 50 % de vie en 6 s (canalisé). Tueur de bêtes donne +5 % de dégâts contre les bêtes. Les guides placent les Trolls juste derrière les Orcs.", es = "Iracundia da +10 % de velocidad de lanzamiento y de ataque durante 15 s (3 min), Regeneración mantiene el 20 % de tu regeneración de salud en combate, Regeneración rápida cura un 50 % de salud en 6 s (canalizado). Matanza de bestias da +5 % de daño contra bestias. Las guías ven a los Trols justo detrás de los Orcos.", pt = "Berserk dá +10% de velocidade de conjuração e de ataque por 15 s (3 min), Regeneração mantém 20% da sua regeneração de vida em combate, Regeneração Rápida cura 50% da vida em 6 s (canalizado). Matança de Feras dá +5% de dano contra feras. Os guias veem os Trolls logo atrás dos Orcs.", ru = "«Боевое исступление» на 15 сек. дает +10% к скорости заклинаний и атаки (3 мин.), «Регенерация» сохраняет 20% восполнения здоровья в бою, «Быстрая регенерация» восстанавливает 50% здоровья за 6 сек. (поддерживаемое). «Убийство животных» дает +5% урона по зверям. Гайды ставят троллей сразу за орками." },
      races = { "TROLL" }
    },
    {
      title = { de = "Volk: Tauren", en = "Race: Tauren", fr = "Race : Tauren", es = "Raza: Tauren", pt = "Raça: Tauren", ru = "Раса: Таурен" },
      text = { de = "Kriegsdonner betäubt bis zu 5 Gegner 2 Sek. lang, Durchhaltevermögen gibt +5 % Gesundheit, Ebenenlaufen steigert dein Lauftempo beim Laufen bis +60 %. Guides nennen Tauren die defensive Wahl mit etwas weniger Schaden.", en = "War Stomp stuns up to 5 enemies for 2 sec, Endurance gives +5% health, Plainsrunning raises your run speed while moving up to +60%. Guides call Tauren the defensive choice with a little less damage.", fr = "Choc martial étourdit jusqu’à 5 ennemis pendant 2 s, Endurance donne +5 % de vie, Course dans les plaines augmente votre vitesse de course en mouvement jusqu’à +60 %. Les guides font des Taurens le choix défensif, avec un peu moins de dégâts.", es = "Pisotón de guerra aturde hasta a 5 enemigos durante 2 s, Aguante da +5 % de salud, Correr planicies sube tu velocidad al moverte hasta un +60 %. Las guías llaman a los Tauren la opción defensiva, con algo menos de daño.", pt = "Pisada de Guerra atordoa até 5 inimigos por 2 s, Resistência dá +5% de vida, Vencer Planícies aumenta sua velocidade em movimento até +60%. Os guias chamam os Taurens de escolha defensiva, com um pouco menos de dano.", ru = "«Громовая поступь» оглушает до 5 врагов на 2 сек., «Закалка» дает +5% здоровья, «Бег по равнинам» на бегу повышает скорость до +60%. Гайды называют тауренов защитным выбором с чуть меньшим уроном." },
      races = { "TAUREN" }
    },
    {
      title = { de = "Volk: Himmelsgeborener der Windformer", en = "Race: Windshaper Skyborne", fr = "Race : Éolide sculpte-vents", es = "Raza: Cielonato Formavientos", pt = "Raça: Celonato Moldavento", ru = "Раса: Небеснорожденный из Ваятелей ветра" },
      text = { de = "Nur die Himmelsgeborenen der Windformer (Horde) können Schamanen sein. Windgesegnet gibt +2 % Tempo, Elementareinblick +5 % Schaden gegen Elementare, Himmelssicht 15 Sek. lang +15 % Lauftempo (an einer Elementarkonvergenz 30 %), Luftwandeln lässt dich gleiten. Ein Guide empfiehlt sie für PvE, vor allem für lange Kämpfe. Spätere Ausbildung führt dich nach Orgrimmar.", en = "Only Windshaper Skyborne (Horde) can be shamans. Wind Blessed gives +2% haste, Elemental Insight +5% damage against elementals, Skysight +15% run speed for 15 sec (30% at an elemental convergence), Walk on Air lets you glide. One guide recommends them for PvE, above all for long fights. Later training takes you to Orgrimmar.", fr = "Seuls les Éolides sculpte-vents (Horde) peuvent être chamans. Bénédiction du vent donne +2 % de hâte, Connaissance élémentaire +5 % de dégâts contre les élémentaires, Vue céleste +15 % de vitesse de course pendant 15 s (30 % à une convergence élémentaire), Marche sur l’air vous fait planer. Un guide les conseille en JcE, surtout pour les combats longs. La suite de la formation vous mène à Orgrimmar.", es = "Solo los cielonatos Formavientos (Horda) pueden ser chamanes. Bendición del viento da +2 % de celeridad, Perspicacia elemental +5 % de daño contra elementales, Visión cielonata +15 % de velocidad durante 15 s (30 % en una convergencia elemental), Caminar sobre el aire te deja planear. Una guía los recomienda para JcE, sobre todo en combates largos. La formación posterior te lleva a Orgrimmar.", pt = "Só os celonatos Moldavento (Horda) podem ser xamãs. Benção do Vento dá +2% de aceleração, Percepção Elemental +5% de dano contra elementais, Visão do Céu +15% de velocidade por 15 s (30% numa convergência elemental), Andar no Ar deixa você planar. Um guia os recomenda para JxA, sobretudo em lutas longas. O treino posterior leva você a Orgrimmar.", ru = "Шаманами могут быть только небеснорожденные из Ваятелей ветра (Орда). «Благословение ветра» дает +2% скорости, «Знание элементалей» +5% урона по элементалям, «Небесный взор» +15% скорости бега на 15 сек. (30% у стихийной конвергенции), «Левитация» позволяет планировать. Один гайд советует их для PvE, особенно для долгих боев. Дальнейшее обучение приведет вас в «Оргриммар»." },
      races = { "SKYBORNE" }
    },
    {
      title = { de = "Endgame: Schlachtzüge in Forever", en = "Endgame: raids in Forever", fr = "Endgame : raids dans Forever", es = "Endgame: bandas en Forever", pt = "Endgame: raides no Forever", ru = "Endgame: рейды в Forever" },
      text = { de = "Ab 9. Dezember öffnen drei Schlachtzüge der Stufe 60 mit wöchentlicher Sperre: „Barrow Deeps“ (10 Spieler, 8 Bosse) im Hyjal, „Hyjal Summit“ (20 Spieler, 13 Bosse) und Onyxias Hort (40 Spieler) in den Marschen von Dustwallow; die beiden neuen Namen stehen noch nicht im Client (zu prüfen). Für Onyxia braucht jedes Mitglied Drachenfeueramulett im Inventar, und Feuerwiderstand hilft. Geschmolzener Kern ist zum Start nicht dabei.", en = "From 9 December three level 60 raids open with a weekly lockout: “Barrow Deeps” (10 players, 8 bosses) inside Mount Hyjal, “Hyjal Summit” (20 players, 13 bosses) and Onyxia's Lair (40 players) in Dustwallow Marsh; the two new names are not in the client yet (to verify). For Onyxia every member needs Drakefire Amulet in their bags, and Fire resistance helps. Molten Core is not part of the start.", fr = "Dès le 9 décembre, trois raids de niveau 60 ouvrent avec un verrouillage hebdomadaire : « Barrow Deeps » (10 joueurs, 8 boss) dans Mont Hyjal, « Hyjal Summit » (20 joueurs, 13 boss) et Repaire d'Onyxia (40 joueurs) dans le Marécage d'Âprefange ; les deux nouveaux noms ne sont pas encore dans le client (à vérifier). Pour Onyxia, chaque membre doit avoir Amulette drakefeu dans ses sacs, et la résistance au Feu aide. Cœur du Magma ne fait pas partie du lancement.", es = "Desde el 9 de diciembre abren tres bandas de nivel 60 con bloqueo semanal: «Barrow Deeps» (10 jugadores, 8 jefes) en Monte Hyjal, «Hyjal Summit» (20 jugadores, 13 jefes) y Guarida de Onyxia (40 jugadores) en Marjal Revolcafango; los dos nombres nuevos aún no están en el cliente (por comprobar). Para Onyxia cada miembro necesita Amuleto Pirodraco en las bolsas, y la resistencia al Fuego ayuda. Núcleo de Magma no forma parte del inicio.", pt = "A partir de 9 de dezembro abrem três raides de nível 60 com bloqueio semanal: “Barrow Deeps” (10 jogadores, 8 chefes) em Monte Hyjal, “Hyjal Summit” (20 jogadores, 13 chefes) e Covil de Onyxia (40 jogadores) em Pântano Vadeoso; os dois nomes novos ainda não estão no cliente (a verificar). Para Onyxia cada membro precisa de Amuleto da Chama Dracônica na bolsa, e resistência a Fogo ajuda. Núcleo Derretido não faz parte do início.", ru = "С 9 декабря открываются три рейда 60-го уровня с еженедельным сохранением: «Barrow Deeps» (10 игроков, 8 боссов) внутри «Гора Хиджал», «Hyjal Summit» (20 игроков, 13 боссов) и «Логово Ониксии» (40 игроков) в «Пылевые топи»; двух новых названий еще нет в клиенте (требует проверки). Для Ониксии каждому участнику нужен «Амулет Пламени дракона» в сумке, помогает сопротивление огню. «Огненные Недра» к старту не входит." }
    },
    {
      title = { de = "Endgame: Aufgabe des Verstärkungsschamanen", en = "Endgame: the Enhancement shaman’s job", fr = "Endgame : rôle du chaman Amélioration", es = "Endgame: tarea del chamán de Mejora", pt = "Endgame: papel do xamã Aperfeiçoamento", ru = "Endgame: задача шамана «Совершенствования»" },
      text = { de = "Im Schlachtzug machst du Nahkampfschaden und stärkst mit deinen Totems den ganzen Schlachtzug: Totem der Erdstärke, Totem der luftgleichen Anmut, Totem des Windzorns, Totem der Flammenzunge und Widerstandstotems wirken in Forever auf alle. Dazu kommen Erdschock als Unterbrechung und Reinigen. Waffen der Geister senkt deine Bedrohung um 30 %, solange Waffe des Felsbeißers nicht aktiv ist.", en = "In raids you deal melee damage and strengthen the whole raid with your totems: in Forever Strength of Earth Totem, Grace of Air Totem, Windfury Totem, Flametongue Totem and resistance totems affect everyone. On top come Earth Shock as an interrupt and Purge. Spirit Weapons lowers your threat by 30% as long as Rockbiter Weapon is not active.", fr = "En raid, vous infligez des dégâts en mêlée et renforcez tout le raid avec vos totems : dans Forever, Totem de Force de la Terre, Totem de Grâce aérienne, Totem Furie-des-vents, Totem Langue de feu et les totems de résistance agissent sur tous. S’y ajoutent Horion de terre pour interrompre et Expiation. Armes spirituelles réduit votre menace de 30 % tant que Arme Croque-roc n’est pas actif.", es = "En banda haces daño cuerpo a cuerpo y refuerzas a toda la banda con tus tótems: en Forever Tótem Fuerza de la tierra, Tótem gracia del aire, Tótem Viento Furioso, Tótem lengua de Fuego y los tótems de resistencia afectan a todos. Además, Choque de tierra para interrumpir y Purgar. Armas de espíritu reduce tu amenaza un 30 % mientras Arma comerrocas no esté activo.", pt = "Na raide você causa dano corpo a corpo e fortalece a raide inteira com seus totens: no Forever Totem da Força da Terra, Totem da Graça do Ar, Totem de Fúria dos Ventos, Totem de Labaredas e os totens de resistência afetam todos. Somam-se Choque Terreno para interromper e Expurgar. Armas Espirituais reduz sua ameaça em 30% enquanto Arma Trinca-pedra não estiver ativo.", ru = "В рейде вы наносите урон в ближнем бою и усиливаете тотемами весь рейд: в Forever «Тотем силы земли», «Тотем легкости воздуха», «Тотем неистовства ветра», «Тотем языка пламени» и тотемы сопротивления действуют на всех. Плюс «Земной шок» для прерывания и «Развеяние магии». «Духовное оружие» снижает угрозу на 30%, пока не активен «Оружие Камнедробителя»." }
    },
    {
      title = { de = "Endgame: Verstärkungs-Talente für Schlachtzüge (17/34/0)", en = "Endgame: Enhancement raid talents (17/34/0)", fr = "Endgame : talents Amélioration pour les raids (17/34/0)", es = "Endgame: talentos de Mejora para bandas (17/34/0)", pt = "Endgame: talentos de Aperfeiçoamento para raides (17/34/0)", ru = "Endgame: таланты «Совершенствования» для рейдов (17/34/0)" },
      text = { de = "Verstärkung 34: Donnernde Stöße 5, Geistige Gewandtheit 3, Wissen der Ahnen 5, Schamanistischer Fokus 1, Elementarwaffen 3, Sturmschlag 1, Schlaghagel 5, Verbesserter Sturmschlag 2, Waffen der Geister 1, Geistige Schnelligkeit 2, Waffe des Mahlstroms 5, Zorn des Scharfsehers 1. Elementar 17: Erschütterung 5, Elementarverwüstung 3, Ruf der Flamme 3, Elementarfokus 1, Nachklingen 3, Feuerprobe 2.", en = "Enhancement 34: Thundering Strikes 5, Mental Dexterity 3, Ancestral Knowledge 5, Shamanistic Focus 1, Elemental Weapons 3, Stormstrike 1, Flurry 5, Improved Stormstrike 2, Spirit Weapons 1, Mental Quickness 2, Maelstrom Weapon 5, Rage of the Farseer 1. Elemental 17: Concussion 5, Elemental Devastation 3, Call of Flame 3, Elemental Focus 1, Reverberation 3, Trial by Fire 2.", fr = "Amélioration 34 : Frappe foudroyante 5, Dextérité mentale 3, Connaissance ancestrale 5, Focalisation chamanique 1, Armes élémentaires 3, Courroux naturel 1, Rafale 5, Frappe-tempête amélioré 2, Armes spirituelles 1, Rapidité mentale 2, Arme du Maelström 5, Rage long-voyante 1. Élémentaire 17 : Commotion 5, Dévastation élémentaire 3, Appel des flammes 3, Focalisation élémentaire 1, Réverbération 3, Épreuve du feu 2.", es = "Mejora 34: Golpes de trueno 5, Maña mental 3, Conocimiento ancestral 5, Enfoque chamanístico 1, Armas elementales 3, Golpe de tormenta 1, Aluvión 5, Golpe de tormenta mejorado 2, Armas de espíritu 1, Presura mental 2, Arma vorágine 5, Ira del clarividente 1. Elemental 17: Concusión 5, Devastación elemental 3, Llamada de la llama 3, Enfoque elemental 1, Reverberación 3, Prueba de fuego 2.", pt = "Aperfeiçoamento 34: Golpes Trovejantes 5, Destreza Mental 3, Conhecimento Ancestral 5, Concentração Xamanística 1, Armas Elementais 3, Ataque da Tempestade 1, Ímpeto 5, Ataque da Tempestade Aprimorado 2, Armas Espirituais 1, Rapidez Mental 2, Arma da Voragem 5, Fúria do Clarividente 1. Elemental 17: Concussão 5, Devastação Elemental 3, Clamor da Chama 3, Concentração Elemental 1, Reverberação 3, Prova de Fogo 2.", ru = "«Совершенствование» 34: «Грохочущие удары» 5, «Гибкость разума» 3, «Знания предков» 5, «Концентрация шамана» 1, «Оружие стихий» 3, «Удар бури» 1, «Шквал» 5, «Улучшенный удар бури» 2, «Духовное оружие» 1, «Ментальная скорость» 2, «Оружие Водоворота» 5, «Ярость предсказателя» 1. «Стихии» 17: «Сотрясение мозга» 5, «Опустошение Духов стихии» 3, «Зов пламени» 3, «Концентрация стихий» 1, «Отзвук» 3, «Испытание огнем» 2." }
    },
    {
      title = { de = "Endgame: Alternativen", en = "Endgame: alternatives", fr = "Endgame : alternatives", es = "Endgame: alternativas", pt = "Endgame: alternativas", ru = "Endgame: альтернативы" },
      text = { de = "Ein zweiter Guide spielt 12/35/4 oder 12/34/5 mit Gezeitenfokus für Trefferchance; für mehr Mana gibt es 11/32/8 mit Gezeitenfokus 5 und Achtsamkeit 3 oder 0/36/15. Elementar spielt auf 60 etwa 31/9/11 mit Blitzbeherrschung, Blitzschlag-Überladung und Elementarfuror, Wiederherstellung 0/5/46 mit Springflut, Totem der Manaflut und Schnelligkeit der Natur.", en = "A second guide plays 12/35/4 or 12/34/5 with Tidal Focus for hit chance; for more Mana there is 11/32/8 with Tidal Focus 5 and Mindfulness 3, or 0/36/15. At 60 Elemental plays about 31/9/11 with Lightning Mastery, Lightning Overload and Elemental Fury, Restoration 0/5/46 with Riptide, Mana Tide Totem and Nature's Swiftness.", fr = "Un second guide joue 12/35/4 ou 12/34/5 avec Focalisation des flots pour le toucher ; pour plus de mana, il existe 11/32/8 avec Focalisation des flots 5 et Pleine conscience 3, ou 0/36/15. Au niveau 60, Élémentaire joue environ 31/9/11 avec Maîtrise de la foudre, Surcharge de foudre et Fureur élémentaire, Restauration 0/5/46 avec Remous, Totem de Vague de mana et Rapidité de la nature.", es = "Una segunda guía juega 12/35/4 o 12/34/5 con Enfoque de las mareas por el golpe; para más maná hay 11/32/8 con Enfoque de las mareas 5 y Conciencia 3, o 0/36/15. En el 60 Elemental juega más o menos 31/9/11 con Maestría de Relámpago, Sobrecarga de relámpagos y Furia elemental, Restauración 0/5/46 con Mareas vivas, Tótem de marea de maná y Rapidez de la Naturaleza.", pt = "Um segundo guia joga 12/35/4 ou 12/34/5 com Concentração das Marés pelo acerto; para mais mana existe 11/32/8 com Concentração das Marés 5 e Atenção Plena 3, ou 0/36/15. No 60 Elemental joga cerca de 31/9/11 com Maestria em Raio, Raios Sobrecarregados e Fúria Elemental, Restauração 0/5/46 com Contracorrente, Totem de Vagalhão de Mana e Rapidez da Natureza.", ru = "Второй гайд играет 12/35/4 или 12/34/5 с «Приливная концентрация» ради меткости; для маны есть 11/32/8 с «Приливная концентрация» 5 и «Вдумчивость» 3 или 0/36/15. На 60-м «Стихии» играют примерно 31/9/11 с «Власть над молнией», «Электрическая перегрузка» и «Неистовство стихий», «Исцеление» — 0/5/46 с «Быстрина», «Тотем прилива маны» и «Природная стремительность»." }
    },
    {
      title = { de = "Endgame: Vorbereitung", en = "Endgame: preparation", fr = "Endgame : préparation", es = "Endgame: preparación", pt = "Endgame: preparação", ru = "Endgame: подготовка" },
      text = { de = "Farme Die Schwarzschlundfeste und Die Terrasse des Formers, die beiden neuen Dungeons für die Höchststufe, dazu Stratholme, Blackrockspitze, Blackrocktiefen und Scholomance. Achte zuerst auf 8 % Trefferchance, dann auf Stärke. Für die Waffe nennt ein Guide die Verzauberung Kreuzfahrer. Waffenverzauberungen lassen sich in Forever mit Wetzsteinen kombinieren. Eine fertige Liste der besten Ausrüstung gibt es noch nicht.", en = "Farm Blackmaw Hold and The Shaper's Terrace, the two new dungeons for the level cap, plus Stratholme, Blackrock Spire, Blackrock Depths and Scholomance. Aim for 8% hit chance first, then Strength. For the weapon one guide names the Crusader enchant. In Forever weapon imbues can be combined with sharpening stones. There is no finished best-in-slot list yet.", fr = "Farmez Repaire des Noiregueules et La terrasse du Façonneur, les deux nouveaux donjons du niveau maximum, ainsi que Stratholme, Pic Rochenoire, Profondeurs de Rochenoire et Scholomance. Visez d’abord 8 % de toucher, puis la Force. Pour l’arme, un guide cite l’enchantement Croisé. Dans Forever, les enchantements d’arme se combinent avec les pierres à aiguiser. Il n’existe pas encore de liste finale du meilleur équipement.", es = "Farmea Bastión Faucenegra y El Bancal del Creador, las dos mazmorras nuevas del nivel máximo, además de Stratholme, Cumbre de Roca Negra, Profundidades de Roca Negra y Scholomance. Busca primero el 8 % de golpe y luego Fuerza. Para el arma, una guía cita el encantamiento Cruzado. En Forever los imbuir de arma se combinan con piedras de afilar. Aún no hay una lista definitiva del mejor equipo.", pt = "Farme Gruta Bocanera e O Terraço do Moldador, as duas masmorras novas do nível máximo, além de Stratholme, Pico da Rocha Negra, Abismo Rocha Negra e Scolomântia. Busque primeiro 8% de acerto, depois Força. Para a arma, um guia cita o encantamento Cruzado. No Forever os imbuir de arma se combinam com pedras de amolar. Ainda não há uma lista final do melhor equipamento.", ru = "Фармите «Крепость Черночревов» и «Терраса Создателя», два новых подземелья максимального уровня, а также «Стратхольм», «Вершина Черной горы», «Глубины Черной горы» и «Некроситет». Сначала добирайте 8% меткости, затем силу. Для оружия один гайд называет чары «Рыцарь». В Forever оружейные чары сочетаются с точильными камнями. Готового списка лучшего снаряжения пока нет." }
    },
    {
      title = { de = "Endgame: Umskillen", en = "Endgame: respeccing", fr = "Endgame : changer de talents", es = "Endgame: reasignar talentos", pt = "Endgame: redistribuir talentos", ru = "Endgame: смена талантов" },
      text = { de = "Vom Leveln zum Schlachtzug: Verbesserter Geisterwolf 2 wird zu Wissen der Ahnen 4 und 5; aus Konvektion 5, Nachklingen 1, Erdgebunden und Feuerprobe 1 werden Ruf der Flamme 3, Nachklingen 3 und Feuerprobe 2. Talente setzt du beim Klassenlehrer zurück; mit der zweiten Talentverteilung (ab 40) behältst du den Leveling-Pfad zum Questen.", en = "From levelling to raiding: Improved Ghost Wolf 2 becomes Ancestral Knowledge 4 and 5; Convection 5, Reverberation 1, Earthbound and Trial by Fire 1 become Call of Flame 3, Reverberation 3 and Trial by Fire 2. You reset talents at the class trainer; with the second spec (from 40) you keep the levelling path for questing.", fr = "De la montée au raid : Loup fantôme amélioré 2 devient Connaissance ancestrale 4 et 5 ; Convection 5, Réverbération 1, Lien terrestre et Épreuve du feu 1 deviennent Appel des flammes 3, Réverbération 3 et Épreuve du feu 2. Les talents se réinitialisent chez le maître de classe ; avec la seconde répartition (dès 40), vous gardez la voie de montée pour les quêtes.", es = "De la subida a la banda: Lobo fantasmal mejorado 2 pasa a Conocimiento ancestral 4 y 5; Convección 5, Reverberación 1, Vinculado a la tierra y Prueba de fuego 1 pasan a Llamada de la llama 3, Reverberación 3 y Prueba de fuego 2. Los talentos se reinician con el instructor de clase; con la segunda especialización (desde el 40) conservas la ruta de subida para las misiones.", pt = "Da subida à raide: Lobo Fantasma Aprimorado 2 vira Conhecimento Ancestral 4 e 5; Convecção 5, Reverberação 1, Prisão Terrena e Prova de Fogo 1 viram Clamor da Chama 3, Reverberação 3 e Prova de Fogo 2. Os talentos são reiniciados com o instrutor de classe; com a segunda distribuição (a partir do 40) você mantém a rota de subida para as missões.", ru = "От прокачки к рейду: «Улучшенный призрачный волк» 2 превращается в «Знания предков» 4 и 5; «Конвекция» 5, «Отзвук» 1, «Узы земли» и «Испытание огнем» 1 — в «Зов пламени» 3, «Отзвук» 3 и «Испытание огнем» 2. Таланты сбрасываются у учителя класса; со вторым набором (с 40-го) путь прокачки остается для заданий." }
    }
  },
  playstyle = {
    about = { de = "Dieser Guide levelt dich als Verstärkungsschamane im Nahkampf, ab 30 mit einer langsamen Zweihandwaffe. Bis 30 liegt Waffe des Felsbeißers auf der Waffe, danach Waffe des Windzorns. Vor jedem Kampf setzt du Flammenschock und ab 10 ein Totem der Verbrennung; Erdschock unterbricht Zauber. Ab 25 ist Sturmschlag dein stärkster Angriff, ab 35 sammelt Waffe des Mahlstroms Stapel für einen sofortigen Blitzschlag, ab 40 gibt Zorn des Scharfsehers 30 % Angriffstempo. Totems setzt du ab 20 über die Totemleiste. Auch auf Stufe 60 bleibt Verstärkung die empfohlene Spezialisierung; vor dem Schlachtzug verschiebst du nur einige Punkte.", en = "This guide levels you as an Enhancement shaman in melee, from 30 with a slow two-handed weapon. Until 30 Rockbiter Weapon sits on your weapon, then Windfury Weapon. Before each fight you apply Flame Shock and from 10 a Searing Totem; Earth Shock interrupts spells. From 25 Stormstrike is your strongest attack, from 35 Maelstrom Weapon builds stacks for an instant Lightning Bolt, from 40 Rage of the Farseer gives 30% attack speed. From 20 you place totems through the totem bar. Enhancement stays the recommended spec at level 60 too; before raiding you only move a few points.", fr = "Ce guide vous fait monter en chaman Amélioration au corps à corps, dès 30 avec une arme à deux mains lente. Jusqu’à 30, Arme Croque-roc est sur l’arme, ensuite Arme Furie-des-vents. Avant chaque combat, posez Horion de flammes et dès 10 un Totem incendiaire ; Horion de terre interrompt les sorts. Dès 25, Courroux naturel est votre attaque la plus forte, dès 35 Arme du Maelström cumule des charges pour un Eclair instantané, dès 40 Rage long-voyante donne 30 % de vitesse d’attaque. Dès 20, vous posez les totems via la barre de totems. Au niveau 60 aussi, l’Amélioration reste la spécialisation conseillée ; avant le raid, vous ne déplacez que quelques points.", es = "Esta guía te sube como chamán de Mejora cuerpo a cuerpo, desde el 30 con un arma de dos manos lenta. Hasta el 30 llevas Arma comerrocas en el arma, después Arma tótem Viento Furioso. Antes de cada combate aplicas Choque de llamas y desde el 10 un Tótem abrasador; Choque de tierra interrumpe hechizos. Desde el 25 Golpe de tormenta es tu ataque más fuerte, desde el 35 Arma vorágine acumula cargas para un Descarga de relámpagos instantáneo, desde el 40 Ira del clarividente da un 30 % de velocidad de ataque. Desde el 20 colocas los tótems con la barra de tótems. También en el nivel 60 Mejora sigue siendo la especialización recomendada; antes de la banda solo mueves unos pocos puntos.", pt = "Este guia sobe você como xamã Aperfeiçoamento no corpo a corpo, a partir do 30 com uma arma de duas mãos lenta. Até o 30 Arma Trinca-pedra fica na arma, depois Arma de Fúria dos Ventos. Antes de cada luta aplique Choque Flamejante e a partir do 10 um Totem Calcinante; Choque Terreno interrompe feitiços. A partir do 25 Ataque da Tempestade é seu ataque mais forte, a partir do 35 Arma da Voragem acumula cargas para um Raio instantâneo, a partir do 40 Fúria do Clarividente dá 30% de velocidade de ataque. A partir do 20 você põe os totens pela barra de totens. No nível 60 o Aperfeiçoamento continua sendo a especialização recomendada; antes da raide você só move alguns pontos.", ru = "Этот гайд прокачивает вас как шамана «Совершенствования» в ближнем бою, с 30-го с медленным двуручным оружием. До 30-го на оружии «Оружие Камнедробителя», затем «Оружие неистовства ветра». Перед каждым боем — «Огненный шок», с 10-го еще «Опаляющий тотем»; «Земной шок» прерывает заклинания. С 25-го «Удар бури» — ваша сильнейшая атака, с 35-го «Оружие Водоворота» копит заряды для мгновенной «Молния», с 40-го «Ярость предсказателя» дает 30% скорости атаки. С 20-го тотемы ставятся через панель тотемов. И на 60-м рекомендуемой специализацией остается «Совершенствование»; перед рейдом переносится лишь несколько очков." },
    phases = {
      {
        level = 1,
        title = { de = "Stufe 1–9", en = "Levels 1–9", fr = "Niveaux 1–9", es = "Niveles 1–9", pt = "Níveis 1–9", ru = "Уровни 1–9" },
        text = { de = "Waffe des Felsbeißers immer auf der Waffe, ab 8 auch Blitzschlagschild.\n1. Blitzschlag zum Anziehen.\n2. Nahkampf.\n3. Erdschock ab 4, wenn bereit; er unterbricht auch Zauber.\nZwischen den Kämpfen mit Welle der Heilung heilen. Bis 30 trägst du eine Zweihandwaffe oder Einhandwaffe mit Schild.", en = "Keep Rockbiter Weapon on your weapon, from 8 also Lightning Shield.\n1. Lightning Bolt to pull.\n2. Melee.\n3. Earth Shock from 4 when ready; it also interrupts spells.\nHeal with Healing Wave between fights. Until 30 you use a two-hander or a one-hander with shield.", fr = "Gardez Arme Croque-roc sur l’arme, dès 8 aussi Bouclier de foudre.\n1. Eclair pour attirer.\n2. Corps à corps.\n3. Horion de terre dès 4 quand il est prêt ; il interrompt aussi les sorts.\nSoignez-vous avec Vague de soins entre les combats. Jusqu’à 30, arme à deux mains ou arme à une main et bouclier.", es = "Mantén Arma comerrocas en el arma, desde el 8 también Escudo de relámpagos.\n1. Descarga de relámpagos para atraer.\n2. Cuerpo a cuerpo.\n3. Choque de tierra desde el 4 cuando esté listo; también interrumpe hechizos.\nCúrate con Onda de curación entre combates. Hasta el 30 usas arma de dos manos o de una mano con escudo.", pt = "Mantenha Arma Trinca-pedra na arma, a partir do 8 também Escudo de Raios.\n1. Raio para puxar.\n2. Corpo a corpo.\n3. Choque Terreno a partir do 4 quando estiver pronto; também interrompe feitiços.\nCure-se com Onda Curativa entre as lutas. Até o 30 use arma de duas mãos ou de uma mão com escudo.", ru = "«Оружие Камнедробителя» всегда на оружии, с 8-го еще «Щит молний».\n1. «Молния», чтобы выманить врага.\n2. Ближний бой.\n3. «Земной шок» с 4-го, когда готов; он же прерывает заклинания.\nМежду боями лечитесь «Волна исцеления». До 30-го — двуручное оружие или одноручное со щитом." },
        spells = { 8017, 324, 403, 8042, 331 }
      },
      {
        level = 10,
        title = { de = "Stufe 10–24 (Flammenschock, Totems)", en = "Levels 10–24 (Flame Shock, totems)", fr = "Niveaux 10–24 (Horion de flammes, totems)", es = "Niveles 10–24 (Choque de llamas, tótems)", pt = "Níveis 10–24 (Choque Flamejante, totens)", ru = "Уровни 10–24 (Огненный шок, тотемы)" },
        text = { de = "1. Flammenschock auf das Ziel.\n2. Totem der Verbrennung setzen.\n3. Nahkampf.\n4. Erdschock oder Frostschock, sobald sie bereit sind; Flammenschock erneuern, wenn er ausläuft.\nTotem der Erdstärke bei längeren Kämpfen. Ab 12 trifft Feuernova alle Gegner nahe deinem Feuertotem. Ab 20 bringt dich Geisterwolf schneller voran.", en = "1. Flame Shock on the target.\n2. Place Searing Totem.\n3. Melee.\n4. Earth Shock or Frost Shock whenever ready; renew Flame Shock when it runs out.\nStrength of Earth Totem in longer fights. From 12 Fire Nova hits all enemies near your Fire totem. From 20 Ghost Wolf speeds you up.", fr = "1. Horion de flammes sur la cible.\n2. Posez Totem incendiaire.\n3. Corps à corps.\n4. Horion de terre ou Horion de givre dès qu’ils sont prêts ; renouvelez Horion de flammes quand il expire.\nTotem de Force de la Terre pour les combats longs. Dès 12, Nova de feu touche tous les ennemis près de votre totem de feu. Dès 20, Loup fantôme vous fait avancer plus vite.", es = "1. Choque de llamas al objetivo.\n2. Coloca Tótem abrasador.\n3. Cuerpo a cuerpo.\n4. Choque de tierra o Choque de Escarcha en cuanto estén listos; renueva Choque de llamas cuando termine.\nTótem Fuerza de la tierra en combates largos. Desde el 12 Nova de Fuego golpea a todos los enemigos cerca de tu tótem de fuego. Desde el 20 Lobo fantasmal te hace ir más rápido.", pt = "1. Choque Flamejante no alvo.\n2. Ponha Totem Calcinante.\n3. Corpo a corpo.\n4. Choque Terreno ou Choque Gélido assim que estiverem prontos; renove Choque Flamejante quando acabar.\nTotem da Força da Terra em lutas longas. A partir do 12 Nova de Fogo atinge todos os inimigos perto do seu totem de fogo. A partir do 20 Lobo Fantasma acelera você.", ru = "1. «Огненный шок» на цель.\n2. Поставьте «Опаляющий тотем».\n3. Ближний бой.\n4. «Земной шок» или «Ледяной шок», как только готовы; обновляйте «Огненный шок», когда он спадает.\n«Тотем силы земли» в долгих боях. С 12-го «Кольцо огня» бьет всех врагов рядом с вашим тотемом огня. С 20-го вас ускоряет «Призрачный волк»." },
        spells = { 8050, 3599, 8042, 8056, 8075, 408341, 2645 }
      },
      {
        level = 25,
        title = { de = "Stufe 25–34 (Sturmschlag, Waffe des Windzorns)", en = "Levels 25–34 (Stormstrike, Windfury Weapon)", fr = "Niveaux 25–34 (Courroux naturel, Arme Furie-des-vents)", es = "Niveles 25–34 (Golpe de tormenta, Arma tótem Viento Furioso)", pt = "Níveis 25–34 (Ataque da Tempestade, Arma de Fúria dos Ventos)", ru = "Уровни 25–34 (Удар бури, Оружие неистовства ветра)" },
        text = { de = "1. Flammenschock und Totem der Verbrennung wie bisher.\n2. Sturmschlag, sobald bereit.\n3. Erdschock direkt danach: Er profitiert von den +20 % aus Sturmschlag.\n4. Nahkampf, Flammenschock erneuern.\nAb 30 Zweihandwaffe mit Waffe des Windzorns. Ab 27 ist Geisterwolf ein Sofortzauber. Mehrere Gegner: Totem der glühenden Magma (ab 26) und Feuernova.", en = "1. Flame Shock and Searing Totem as before.\n2. Stormstrike whenever ready.\n3. Earth Shock right after: it gains the +20% from Stormstrike.\n4. Melee, renew Flame Shock.\nFrom 30 a two-hander with Windfury Weapon. From 27 Ghost Wolf is instant. Several enemies: Magma Totem (from 26) and Fire Nova.", fr = "1. Horion de flammes et Totem incendiaire comme avant.\n2. Courroux naturel dès qu’il est prêt.\n3. Horion de terre juste après : il profite des +20 % de Courroux naturel.\n4. Corps à corps, renouvelez Horion de flammes.\nDès 30, arme à deux mains avec Arme Furie-des-vents. Dès 27, Loup fantôme est instantané. Plusieurs ennemis : Totem de Magma (dès 26) et Nova de feu.", es = "1. Choque de llamas y Tótem abrasador como antes.\n2. Golpe de tormenta en cuanto esté listo.\n3. Choque de tierra justo después: aprovecha el +20 % de Golpe de tormenta.\n4. Cuerpo a cuerpo, renueva Choque de llamas.\nDesde el 30 arma de dos manos con Arma tótem Viento Furioso. Desde el 27 Lobo fantasmal es instantáneo. Varios enemigos: Tótem de magma (desde el 26) y Nova de Fuego.", pt = "1. Choque Flamejante e Totem Calcinante como antes.\n2. Ataque da Tempestade assim que estiver pronto.\n3. Choque Terreno logo depois: ele aproveita os +20% de Ataque da Tempestade.\n4. Corpo a corpo, renove Choque Flamejante.\nA partir do 30 arma de duas mãos com Arma de Fúria dos Ventos. A partir do 27 Lobo Fantasma é instantâneo. Vários inimigos: Totem de Magma (a partir do 26) e Nova de Fogo.", ru = "1. «Огненный шок» и «Опаляющий тотем», как раньше.\n2. «Удар бури», как только готов.\n3. Сразу за ним «Земной шок»: он получает +20% от «Удар бури».\n4. Ближний бой, обновляйте «Огненный шок».\nС 30-го двуручное оружие с «Оружие неистовства ветра». С 27-го «Призрачный волк» — мгновенный. Несколько врагов: «Тотем магмы» (с 26-го) и «Кольцо огня»." },
        spells = { 8050, 3599, 17364, 8042, 8232, 2645, 8190, 408341 }
      },
      {
        level = 35,
        title = { de = "Stufe 35–39 (Waffe des Mahlstroms)", en = "Levels 35–39 (Maelstrom Weapon)", fr = "Niveaux 35–39 (Arme du Maelström)", es = "Niveles 35–39 (Arma vorágine)", pt = "Níveis 35–39 (Arma da Voragem)", ru = "Уровни 35–39 (Оружие Водоворота)" },
        text = { de = "1. Flammenschock und Totem der Verbrennung.\n2. Sturmschlag, sobald bereit.\n3. Blitzschlag bei 5 Stapeln Waffe des Mahlstroms: dann ohne Zauberzeit und Manakosten, möglichst in die +20 % von Sturmschlag.\n4. Erdschock als Füller.\nDie Stapel halten 30 Sek.; mit wenigen Stapeln lohnt der Blitz nur gegen fliehende Gegner.", en = "1. Flame Shock and Searing Totem.\n2. Stormstrike whenever ready.\n3. Lightning Bolt at 5 stacks of Maelstrom Weapon: then with no cast time and no Mana cost, ideally into the +20% from Stormstrike.\n4. Earth Shock as filler.\nThe stacks last 30 sec; with few stacks the bolt is only worth it against fleeing enemies.", fr = "1. Horion de flammes et Totem incendiaire.\n2. Courroux naturel dès qu’il est prêt.\n3. Eclair à 5 charges de Arme du Maelström : alors sans temps d’incantation ni coût en mana, si possible dans les +20 % de Courroux naturel.\n4. Horion de terre en remplissage.\nLes charges durent 30 s ; avec peu de charges, l’éclair ne vaut que contre des ennemis en fuite.", es = "1. Choque de llamas y Tótem abrasador.\n2. Golpe de tormenta en cuanto esté listo.\n3. Descarga de relámpagos con 5 cargas de Arma vorágine: entonces sin tiempo de lanzamiento ni coste de maná, a ser posible dentro del +20 % de Golpe de tormenta.\n4. Choque de tierra de relleno.\nLas cargas duran 30 s; con pocas cargas el rayo solo compensa contra enemigos que huyen.", pt = "1. Choque Flamejante e Totem Calcinante.\n2. Ataque da Tempestade assim que estiver pronto.\n3. Raio com 5 cargas de Arma da Voragem: aí sem tempo de conjuração e sem custo de mana, de preferência dentro dos +20% de Ataque da Tempestade.\n4. Choque Terreno como preenchimento.\nAs cargas duram 30 s; com poucas cargas o raio só vale contra inimigos fugindo.", ru = "1. «Огненный шок» и «Опаляющий тотем».\n2. «Удар бури», как только готов.\n3. «Молния» при 5 зарядах «Оружие Водоворота»: тогда без времени произнесения и без затрат маны, лучше в окно +20% от «Удар бури».\n4. «Земной шок» как заполнитель.\nЗаряды держатся 30 сек.; с малым числом зарядов молния выгодна лишь против убегающих врагов." },
        spells = { 8050, 3599, 17364, 403, 408498, 8042 }
      },
      {
        level = 40,
        title = { de = "Stufe 40–59 (Zorn des Scharfsehers)", en = "Levels 40–59 (Rage of the Farseer)", fr = "Niveaux 40–59 (Rage long-voyante)", es = "Niveles 40–59 (Ira del clarividente)", pt = "Níveis 40–59 (Fúria do Clarividente)", ru = "Уровни 40–59 (Ярость предсказателя)" },
        text = { de = "1. Zorn des Scharfsehers in schweren Kämpfen oder bei größeren Gruppen (30 % Angriffstempo für 25 Sek.).\n2. Flammenschock und Totem der Verbrennung.\n3. Sturmschlag.\n4. Blitzschlag bei 5 Stapeln Waffe des Mahlstroms.\n5. Erdschock.\nAb 32 gibt Totem des Windzorns der Gruppe Zusatzangriffe; ab 42 steht Totem der luftgleichen Anmut zur Wahl. Mehrere Gegner: Totem der glühenden Magma, dann Feuernova.", en = "1. Rage of the Farseer in hard fights or bigger pulls (30% attack speed for 25 sec).\n2. Flame Shock and Searing Totem.\n3. Stormstrike.\n4. Lightning Bolt at 5 stacks of Maelstrom Weapon.\n5. Earth Shock.\nFrom 32 Windfury Totem gives the group extra attacks; from 42 Grace of Air Totem is the alternative. Several enemies: Magma Totem, then Fire Nova.", fr = "1. Rage long-voyante dans les combats durs ou les gros groupes (30 % de vitesse d’attaque pendant 25 s).\n2. Horion de flammes et Totem incendiaire.\n3. Courroux naturel.\n4. Eclair à 5 charges de Arme du Maelström.\n5. Horion de terre.\nDès 32, Totem Furie-des-vents donne des attaques supplémentaires au groupe ; dès 42, Totem de Grâce aérienne est l’alternative. Plusieurs ennemis : Totem de Magma, puis Nova de feu.", es = "1. Ira del clarividente en combates duros o grupos grandes (30 % de velocidad de ataque durante 25 s).\n2. Choque de llamas y Tótem abrasador.\n3. Golpe de tormenta.\n4. Descarga de relámpagos con 5 cargas de Arma vorágine.\n5. Choque de tierra.\nDesde el 32 Tótem Viento Furioso da ataques extra al grupo; desde el 42 Tótem gracia del aire es la alternativa. Varios enemigos: Tótem de magma y luego Nova de Fuego.", pt = "1. Fúria do Clarividente em lutas difíceis ou grupos maiores (30% de velocidade de ataque por 25 s).\n2. Choque Flamejante e Totem Calcinante.\n3. Ataque da Tempestade.\n4. Raio com 5 cargas de Arma da Voragem.\n5. Choque Terreno.\nA partir do 32 Totem de Fúria dos Ventos dá ataques extras ao grupo; a partir do 42 Totem da Graça do Ar é a alternativa. Vários inimigos: Totem de Magma, depois Nova de Fogo.", ru = "1. «Ярость предсказателя» в тяжелых боях или против больших групп (30% скорости атаки на 25 сек.).\n2. «Огненный шок» и «Опаляющий тотем».\n3. «Удар бури».\n4. «Молния» при 5 зарядах «Оружие Водоворота».\n5. «Земной шок».\nС 32-го «Тотем неистовства ветра» дает группе дополнительные атаки; с 42-го альтернатива — «Тотем легкости воздуха». Несколько врагов: «Тотем магмы», затем «Кольцо огня»." },
        spells = { 425336, 8050, 3599, 17364, 403, 408498, 8042, 8512 }
      },
      {
        level = 60,
        title = { de = "Stufe 60: Schlachtzug (Verstärkung)", en = "Level 60: raid (Enhancement)", fr = "Niveau 60 : raid (Amélioration)", es = "Nivel 60: banda (Mejora)", pt = "Nível 60: raide (Aperfeiçoamento)", ru = "Уровень 60: рейд (совершенствование)" },
        text = { de = "Vor dem Kampf Blitzschlagschild und Waffe des Windzorns; Totems: Totem der Verbrennung (bei mehreren Gegnern Totem der glühenden Magma), Totem der Erdstärke und ein Lufttotem (Totem der luftgleichen Anmut oder Totem des Windzorns, je nach Guide).\n1. Flammenschock aufrechterhalten.\n2. Sturmschlag, sobald bereit.\n3. Blitzschlag bei 5 Stapeln Waffe des Mahlstroms.\n4. Erdschock.\n5. Feuernova.\nZorn des Scharfsehers zu Beginn. Bei mehreren Zielen Feuernova vor Sturmschlag.", en = "Before the pull Lightning Shield and Windfury Weapon; totems: Searing Totem (Magma Totem against several enemies), Strength of Earth Totem and an Air totem (Grace of Air Totem or Windfury Totem, depending on the guide).\n1. Keep Flame Shock up.\n2. Stormstrike whenever ready.\n3. Lightning Bolt at 5 stacks of Maelstrom Weapon.\n4. Earth Shock.\n5. Fire Nova.\nRage of the Farseer at the start. On several targets Fire Nova before Stormstrike.", fr = "Avant le combat Bouclier de foudre et Arme Furie-des-vents ; totems : Totem incendiaire (Totem de Magma contre plusieurs ennemis), Totem de Force de la Terre et un totem d’air (Totem de Grâce aérienne ou Totem Furie-des-vents selon le guide).\n1. Maintenez Horion de flammes.\n2. Courroux naturel dès qu’il est prêt.\n3. Eclair à 5 charges de Arme du Maelström.\n4. Horion de terre.\n5. Nova de feu.\nRage long-voyante au début. Sur plusieurs cibles, Nova de feu avant Courroux naturel.", es = "Antes del combate Escudo de relámpagos y Arma tótem Viento Furioso; tótems: Tótem abrasador (Tótem de magma contra varios enemigos), Tótem Fuerza de la tierra y un tótem de aire (Tótem gracia del aire o Tótem Viento Furioso, según la guía).\n1. Mantén Choque de llamas.\n2. Golpe de tormenta en cuanto esté listo.\n3. Descarga de relámpagos con 5 cargas de Arma vorágine.\n4. Choque de tierra.\n5. Nova de Fuego.\nIra del clarividente al inicio. Con varios objetivos, Nova de Fuego antes de Golpe de tormenta.", pt = "Antes da luta Escudo de Raios e Arma de Fúria dos Ventos; totens: Totem Calcinante (Totem de Magma contra vários inimigos), Totem da Força da Terra e um totem de ar (Totem da Graça do Ar ou Totem de Fúria dos Ventos, conforme o guia).\n1. Mantenha Choque Flamejante.\n2. Ataque da Tempestade assim que estiver pronto.\n3. Raio com 5 cargas de Arma da Voragem.\n4. Choque Terreno.\n5. Nova de Fogo.\nFúria do Clarividente no início. Com vários alvos, Nova de Fogo antes de Ataque da Tempestade.", ru = "Перед боем «Щит молний» и «Оружие неистовства ветра»; тотемы: «Опаляющий тотем» («Тотем магмы» против нескольких врагов), «Тотем силы земли» и тотем воздуха («Тотем легкости воздуха» или «Тотем неистовства ветра», по гайду).\n1. Держите «Огненный шок».\n2. «Удар бури», как только готов.\n3. «Молния» при 5 зарядах «Оружие Водоворота».\n4. «Земной шок».\n5. «Кольцо огня».\n«Ярость предсказателя» в начале. На несколько целей «Кольцо огня» раньше «Удар бури»." },
        spells = { 324, 8232, 3599, 8190, 8075, 8835, 8512, 8050 }
      }
    },
    stats = {
      {
        level = 1,
        order = { "AGI", "STR", "STA", "INT" },
        note = { de = "Ein anderer, älterer Guide setzt Waffenschaden an die Spitze, dann Stärke, Intelligenz, Willenskraft, Beweglichkeit und Ausdauer. Langsame Zweihandwaffen lohnen sich für Sturmschlag und Waffe des Windzorns.", en = "Another, older guide puts weapon damage first, then Strength, Intellect, Spirit, Agility and Stamina. Slow two-handers pay off for Stormstrike and Windfury Weapon.", fr = "Un autre guide, plus ancien, place les dégâts de l’arme en tête, puis Force, Intelligence, Esprit, Agilité et Endurance. Les armes à deux mains lentes rapportent avec Courroux naturel et Arme Furie-des-vents.", es = "Otra guía, más antigua, pone primero el daño del arma, luego Fuerza, Intelecto, Espíritu, Agilidad y Aguante. Las armas de dos manos lentas rinden con Golpe de tormenta y Arma tótem Viento Furioso.", pt = "Outro guia, mais antigo, põe o dano da arma em primeiro, depois Força, Intelecto, Espírito, Agilidade e Vigor. Armas de duas mãos lentas compensam com Ataque da Tempestade e Arma de Fúria dos Ventos.", ru = "Другой, более старый гайд ставит первым урон оружия, затем силу, интеллект, дух, ловкость и выносливость. Медленное двуручное оружие окупается со «Удар бури» и «Оружие неистовства ветра»." },
        title = { de = "Verstärkung (Leveln)", en = "Enhancement (levelling)", fr = "Amélioration (montée de niveau)", es = "Mejora (subida)", pt = "Aperfeiçoamento (subida)", ru = "Совершенствование (прокачка)" }
      },
      {
        level = 60,
        order = { "HIT", "STR", "INT", "CRIT", "AGI", "SPI", "MP5" },
        note = { de = "Trefferchance mindestens 8 %, laut Guide höchstens 17 %. Kritische Treffer und Beweglichkeit sind etwa gleich viel wert. Ein zweiter Guide setzt Waffenschaden vor die Trefferchance und Zauberschaden zwischen Intelligenz und Willenskraft.", en = "Hit chance at least 8%, according to the guide at most 17%. Critical strikes and Agility are worth about the same. A second guide puts weapon damage above hit chance and Spell Damage between Intellect and Spirit.", fr = "Toucher d’au moins 8 %, selon le guide 17 % au plus. Coups critiques et Agilité valent à peu près autant. Un second guide place les dégâts de l’arme avant le toucher et les dégâts des sorts entre Intelligence et Esprit.", es = "Índice de golpe de al menos el 8 %, según la guía como mucho el 17 %. Golpes críticos y Agilidad valen más o menos lo mismo. Una segunda guía pone el daño del arma por delante del golpe y el daño de hechizos entre Intelecto y Espíritu.", pt = "Acerto de pelo menos 8%, segundo o guia no máximo 17%. Acertos críticos e Agilidade valem mais ou menos o mesmo. Um segundo guia põe o dano da arma antes do acerto e o dano mágico entre Intelecto e Espírito.", ru = "Меткость не ниже 8%, по гайду не выше 17%. Критический удар и ловкость примерно равноценны. Второй гайд ставит урон оружия выше меткости, а урон заклинаний — между интеллектом и духом." },
        title = { de = "Verstärkung (Schlachtzug)", en = "Enhancement (raid)", fr = "Amélioration (raid)", es = "Mejora (banda)", pt = "Aperfeiçoamento (raide)", ru = "Совершенствование (рейд)" }
      }
    },
    gear = {
      {
        level = 10,
        title = { de = "Leveln ab Stufe 10", en = "Levelling from level 10", fr = "Montée de niveau dès le niveau 10", es = "Subida desde el nivel 10", pt = "Subida a partir do nível 10", ru = "Прокачка с 10-го уровня" },
        items = {
          {
            slot = "RELIC",
            item = 263412,
            how = "quest",
            note = { de = "Belohnung der Feuer-Klassenquest ab Stufe 10, für jedes Volk. Senkt die Manakosten von Flammenschock und Blitzschlag.", en = "Reward of the fire class quest from level 10, for every race. Lowers the Mana cost of Flame Shock and Lightning Bolt.", fr = "Récompense de la quête de classe du feu dès le niveau 10, pour toutes les races. Réduit le coût en mana de Horion de flammes et Eclair.", es = "Recompensa de la misión de clase de fuego desde el nivel 10, para todas las razas. Reduce el coste de maná de Choque de llamas y Descarga de relámpagos.", pt = "Recompensa da missão de classe do fogo a partir do nível 10, para todas as raças. Reduz o custo de mana de Choque Flamejante e Raio.", ru = "Награда классового задания огня с 10-го уровня, для всех рас. Снижает затраты маны на «Огненный шок» и «Молния»." }
          },
          {
            slot = "FEET",
            item = 252425,
            how = "craft",
            note = { de = "Lederverarbeitung oder Auktionshaus, ab Stufe 10. Nur ein Guide nennt das (zu prüfen).", en = "Leatherworking or the auction house, from level 10. Only one guide names this (to verify).", fr = "Travail du cuir ou hôtel des ventes, dès le niveau 10. Un seul guide le cite (à vérifier).", es = "Peletería o casa de subastas, desde el nivel 10. Solo una guía lo cita (por comprobar).", pt = "Couraria ou casa de leilões, a partir do nível 10. Só um guia cita isso (a verificar).", ru = "Кожевничество или аукцион, с 10-го уровня. Это называет лишь один гайд (требует проверки)." }
          }
        }
      },
      {
        level = 16,
        title = { de = "Leveln ab Stufe 16", en = "Levelling from level 16", fr = "Montée de niveau dès le niveau 16", es = "Subida desde el nivel 16", pt = "Subida a partir do nível 16", ru = "Прокачка с 16-го уровня" },
        items = {
          {
            slot = "TWOHAND",
            item = 279895,
            place = { de = "Die Halle der Thanen", en = "The Hall of Thanes", fr = "La salle des Thanes", es = "El Salón de los Feudales", pt = "Salão dos Thanes", ru = "Чертоги танов" },
            how = "quest",
            note = { de = "Questbelohnung aus dem Dungeon, um Stufe 16, nur für die Allianz: Die Quest gibt es laut Questdaten nur dort.", en = "Quest reward from the dungeon, around level 16, Alliance only: according to the quest data the quest exists only there.", fr = "Récompense de quête du donjon, vers le niveau 16, Alliance uniquement : selon les données de quête, la quête n’existe que de ce côté.", es = "Recompensa de misión de la mazmorra, hacia el nivel 16, solo para la Alianza: según los datos de misiones, la misión solo existe allí.", pt = "Recompensa de missão da masmorra, por volta do nível 16, só para a Aliança: segundo os dados de missões, a missão só existe lá.", ru = "Награда за задание из подземелья, около 16-го уровня, только для Альянса: по данным заданий оно есть только там." }
          },
          {
            slot = "TWOHAND",
            item = 7230,
            place = { de = "Todesminen", en = "Deadmines", fr = "Mortemines", es = "Minas de la Muerte", pt = "Minas Mortas", ru = "Мертвые копи" },
            how = "drop",
            note = { de = "Beute eines Bosses, ab Stufe 18.", en = "Boss loot, from level 18.", fr = "Butin d’un boss, dès le niveau 18.", es = "Botín de un jefe, desde el nivel 18.", pt = "Saque de um chefe, a partir do nível 18.", ru = "Добыча с босса, с 18-го уровня." }
          },
          {
            slot = "TWOHAND",
            item = 872,
            place = { de = "Todesminen", en = "Deadmines", fr = "Mortemines", es = "Minas de la Muerte", pt = "Minas Mortas", ru = "Мертвые копи" },
            how = "drop",
            note = { de = "Ersatz, wenn der Hammer nicht fällt; Beute eines Bosses, ab Stufe 16. Nur ein Guide nennt das (zu prüfen).", en = "Fallback if the hammer does not drop; boss loot, from level 16. Only one guide names this (to verify).", fr = "Solution de repli si le marteau ne tombe pas ; butin d’un boss, dès le niveau 16. Un seul guide le cite (à vérifier).", es = "Alternativa si no cae el martillo; botín de un jefe, desde el nivel 16. Solo una guía lo cita (por comprobar).", pt = "Alternativa se o martelo não cair; saque de um chefe, a partir do nível 16. Só um guia cita isso (a verificar).", ru = "Замена, если молот не выпал; добыча с босса, с 16-го уровня. Это называет лишь один гайд (требует проверки)." }
          },
          {
            slot = "HEAD",
            item = 252504,
            how = "craft",
            note = { de = "Lederverarbeitung oder Auktionshaus, ab Stufe 20. Nur ein Guide nennt das (zu prüfen).", en = "Leatherworking or the auction house, from level 20. Only one guide names this (to verify).", fr = "Travail du cuir ou hôtel des ventes, dès le niveau 20. Un seul guide le cite (à vérifier).", es = "Peletería o casa de subastas, desde el nivel 20. Solo una guía lo cita (por comprobar).", pt = "Couraria ou casa de leilões, a partir do nível 20. Só um guia cita isso (a verificar).", ru = "Кожевничество или аукцион, с 20-го уровня. Это называет лишь один гайд (требует проверки)." }
          }
        }
      },
      {
        level = 29,
        title = { de = "Leveln ab Stufe 29", en = "Levelling from level 29", fr = "Montée de niveau dès le niveau 29", es = "Subida desde el nivel 29", pt = "Subida a partir do nível 29", ru = "Прокачка с 29-го уровня" },
        items = {
          {
            slot = "TWOHAND",
            item = 6687,
            place = { de = "Kral von Razorfen", en = "Razorfen Kraul", fr = "Kraal de Tranchebauge", es = "Horado Rajacieno", pt = "Urzal dos Tuscos", ru = "Лабиринты Иглошкурых" },
            how = "drop",
            note = { de = "Beute eines Bosses, ab Stufe 29.", en = "Boss loot, from level 29.", fr = "Butin d’un boss, dès le niveau 29.", es = "Botín de un jefe, desde el nivel 29.", pt = "Saque de um chefe, a partir do nível 29.", ru = "Добыча с босса, с 29-го уровня." }
          },
          {
            slot = "TWOHAND",
            item = 280604,
            alt = { 280607, 280605 },
            how = "quest",
            note = { de = "Klassenquest-Reihe ab Stufe 30 mit Dungeon und Elitegegnern; die Alternativen sind Einhandwaffen für Elementar und Wiederherstellung. Der Schild Schutz des Elementaristen kommt in jedem Fall dazu. Die Reihe gibt es für beide Fraktionen.", en = "Class quest chain from level 30 with a dungeon and elite enemies; the alternatives are one-handers for Elemental and Restoration. The shield Elementalist's Guard comes on top in any case. The chain exists for both factions.", fr = "Suite de quêtes de classe dès le niveau 30, avec donjon et ennemis élites ; les alternatives sont des armes à une main pour Élémentaire et Restauration. Le bouclier Garde d’élémentaliste s’y ajoute dans tous les cas. La suite existe pour les deux factions.", es = "Cadena de misiones de clase desde el nivel 30 con mazmorra y enemigos élite; las alternativas son armas de una mano para Elemental y Restauración. El escudo Guardia de elementalista se suma en cualquier caso. La cadena existe para ambas facciones.", pt = "Série de missões de classe a partir do nível 30 com masmorra e inimigos elite; as alternativas são armas de uma mão para Elemental e Restauração. O escudo Guarda do Elementalista vem junto em qualquer caso. A série existe para as duas facções.", ru = "Цепочка классовых заданий с 30-го уровня с подземельем и элитными врагами; альтернативы — одноручное оружие для «Стихий» и «Исцеления». Щит «Бастион повелителя стихий» дается в любом случае. Цепочка есть у обеих фракций." }
          }
        }
      },
      {
        level = 37,
        title = { de = "Leveln ab Stufe 37", en = "Levelling from level 37", fr = "Montée de niveau dès le niveau 37", es = "Subida desde el nivel 37", pt = "Subida a partir do nível 37", ru = "Прокачка с 37-го уровня" },
        items = {
          {
            slot = "TWOHAND",
            item = 7717,
            place = { de = "Scharlachrotes Kloster", en = "Scarlet Monastery", fr = "Monastère écarlate", es = "Monasterio Escarlata", pt = "Monastério Escarlate", ru = "Монастырь Алого ордена" },
            how = "drop",
            note = { de = "Beute in der Waffenkammer, ab Stufe 37. Nur ein Guide nennt das (zu prüfen).", en = "Loot in the Armory, from level 37. Only one guide names this (to verify).", fr = "Butin dans l’Armurerie, dès le niveau 37. Un seul guide le cite (à vérifier).", es = "Botín en la Armería, desde el nivel 37. Solo una guía lo cita (por comprobar).", pt = "Saque em o Arsenal, a partir do nível 37. Só um guia cita isso (a verificar).", ru = "Добыча в «Оружейная», с 37-го уровня. Это называет лишь один гайд (требует проверки)." }
          },
          {
            slot = "TWOHAND",
            item = 9413,
            place = { de = "Uldaman", en = "Uldaman", fr = "Uldaman", es = "Uldaman", pt = "Uldaman", ru = "Ульдаман" },
            how = "drop",
            note = { de = "Beute des Endbosses, ab Stufe 44. Nur ein Guide nennt das (zu prüfen).", en = "Loot of the last boss, from level 44. Only one guide names this (to verify).", fr = "Butin du dernier boss, dès le niveau 44. Un seul guide le cite (à vérifier).", es = "Botín del último jefe, desde el nivel 44. Solo una guía lo cita (por comprobar).", pt = "Saque do último chefe, a partir do nível 44. Só um guia cita isso (a verificar).", ru = "Добыча с последнего босса, с 44-го уровня. Это называет лишь один гайд (требует проверки)." }
          },
          {
            slot = "TWOHAND",
            item = 9477,
            place = { de = "Zul'Farrak", en = "Zul'Farrak", fr = "Zul'Farrak", es = "Zul'Farrak", pt = "Zul'Farrak", ru = "Зул'Фаррак" },
            how = "drop",
            note = { de = "Beute eines Bosses, ab Stufe 45. Nur ein Guide nennt das (zu prüfen).", en = "Boss loot, from level 45. Only one guide names this (to verify).", fr = "Butin d’un boss, dès le niveau 45. Un seul guide le cite (à vérifier).", es = "Botín de un jefe, desde el nivel 45. Solo una guía lo cita (por comprobar).", pt = "Saque de um chefe, a partir do nível 45. Só um guia cita isso (a verificar).", ru = "Добыча с босса, с 45-го уровня. Это называет лишь один гайд (требует проверки)." }
          }
        }
      },
      {
        level = 50,
        title = { de = "Klassenquests der Horde ab Stufe 50", en = "Horde class quests from level 50", fr = "Quêtes de classe de la Horde dès le niveau 50", es = "Misiones de clase de la Horda desde el nivel 50", pt = "Missões de classe da Horda a partir do nível 50", ru = "Классовые задания Орды с 50-го уровня" },
        items = {
          {
            slot = "HANDS",
            item = 20369,
            alt = { 20503, 20556 },
            place = { de = "Zul'Farrak", en = "Zul'Farrak", fr = "Zul'Farrak", es = "Zul'Farrak", pt = "Zul'Farrak", ru = "Зул'Фаррак" },
            how = "quest",
            note = { de = "Ende einer Klassenquest-Reihe ab Stufe 50 mit Federn aus dem Dungeon; die Alternativen sind ein Schmuckstück und ein Stab. Die Questdaten kennen nur die Fassung der Horde; ob es eine für die Allianz gibt, ist offen (zu prüfen).", en = "End of a class quest chain from level 50 with feathers from the dungeon; the alternatives are a trinket and a staff. The quest data knows only the Horde version; whether an Alliance one exists is open (to verify).", fr = "Fin d’une suite de quêtes de classe dès le niveau 50 avec des plumes du donjon ; les alternatives sont un bijou et un bâton. Les données de quête ne connaissent que la version de la Horde ; on ignore s’il en existe une pour l’Alliance (à vérifier).", es = "Final de una cadena de misiones de clase desde el nivel 50 con plumas de la mazmorra; las alternativas son un abalorio y un bastón. Los datos de misiones solo conocen la versión de la Horda; no se sabe si hay una de la Alianza (por comprobar).", pt = "Fim de uma série de missões de classe a partir do nível 50 com penas da masmorra; as alternativas são um berloque e um cajado. Os dados de missões só conhecem a versão da Horda; não se sabe se há uma da Aliança (a verificar).", ru = "Финал цепочки классовых заданий с 50-го уровня с перьями из подземелья; альтернативы — аксессуар и посох. В данных заданий есть только версия Орды; есть ли версия для Альянса, неясно (требует проверки)." }
          },
          {
            slot = "HEAD",
            item = 18807,
            alt = { 20134 },
            place = { de = "Scholomance", en = "Scholomance", fr = "Scholomance", es = "Scholomance", pt = "Scolomântia", ru = "Некроситет" },
            how = "quest",
            note = { de = "Klassenquest ab Stufe 58: Zwei Edelsteine abgeben, dann im Dungeon einen Todesritter besiegen. Die Alternative gibt eine zweite Fassung derselben Quest.", en = "Class quest from level 58: hand in two gems, then defeat a death knight in the dungeon. The alternative comes from a second version of the same quest.", fr = "Quête de classe dès le niveau 58 : remettez deux gemmes, puis vainquez un chevalier de la mort dans le donjon. L’alternative vient d’une seconde version de la même quête.", es = "Misión de clase desde el nivel 58: entrega dos gemas y luego derrota a un caballero de la muerte en la mazmorra. La alternativa sale de una segunda versión de la misma misión.", pt = "Missão de classe a partir do nível 58: entregue duas gemas e depois derrote um cavaleiro da morte na masmorra. A alternativa vem de uma segunda versão da mesma missão.", ru = "Классовое задание с 58-го уровня: сдайте два камня, затем победите рыцаря смерти в подземелье. Альтернатива — из второй версии того же задания." }
          }
        }
      }
    },
    sources = { "Method", "Warcraft Tavern", "Icy Veins", "Mobalytics", "Blizzard", "talentsforever.com", "ForeverChanges" }
  }
})
