-- Mentor Forever: edition 3 of the built-in guide paladin-ret-standard, kept so players can stay on it.
-- Written by tools/guides/archive_guide.py from MentorForever_Paladin/Guide.lua; do not edit by hand.
MentorForever.RegisterArchivedGuide({
  format = "mentor-guide",
  version = 1,
  id = "paladin-ret-standard",
  class = "PALADIN",
  title = { de = "Paladin: Vergeltung 1–60", en = "Paladin: Retribution 1–60", fr = "Paladin : Vindicte 1–60", es = "Paladín: Reprensión 1–60", pt = "Paladino: Retribuição 1–60", ru = "Паладин: Воздаяние 1–60" },
  author = "Mentor Forever",
  updated = "2026-12-08",
  game = "1.60.1.71139", -- rule W2: game version this guide is based on
  edition = 3,
  talents = {
    {
      key = "def",
      tree = 3,
      row = 1,
      col = 2,
      max = 5,
      name = { de = "Abwehr", en = "Deflection", fr = "Déviation", es = "Desvío", pt = "Deflexão", ru = "Отражение" },
      spell = 20060,
      note = { de = "+1 % Parieren pro Rang (5/5: +5 %). Weniger erlittener Schaden, solange du allein levelst.", en = "+1% Parry per rank (5/5: +5%). Less damage taken while you level solo.", fr = "+1 % de parade par rang (5/5 : +5 %). Moins de dégâts subis en montée de niveau en solo.", es = "+1 % de parada por rango (5/5: +5 %). Menos daño recibido al subir de nivel en solitario.", pt = "+1% de Aparo por grau (5/5: +5%). Menos dano sofrido ao subir de nível sozinho.", ru = "+1% к парированию за ранг (5/5: +5%). Меньше получаемого урона при одиночной прокачке." }
    },
    {
      key = "conv",
      tree = 3,
      row = 2,
      col = 2,
      max = 3,
      name = { de = "Überzeugung", en = "Conviction", fr = "Conviction", es = "Convicción", pt = "Convicção", ru = "Приговор" },
      spell = 20117,
      note = { de = "+2 % kritische Trefferchance mit allen Zaubern und Angriffen pro Rang (3/3: +6 %). Mehr Krits speisen später Rache.", en = "+2% critical strike chance with all spells and attacks per rank (3/3: +6%). More crits feed Vengeance later.", fr = "+2 % de chances de coup critique avec tous les sorts et attaques par rang (3/3 : +6 %). Plus de critiques alimentent Vengeance ensuite.", es = "+2 % de prob. de crítico con todos los hechizos y ataques por rango (3/3: +6 %). Más críticos alimentan luego Venganza.", pt = "+2% de chance de crítico com todos os feitiços e ataques por grau (3/3: +6%). Mais críticos alimentam Vingança depois.", ru = "+2% к шансу крит. удара всеми заклинаниями и атаками за ранг (3/3: +6%). Больше критов позже питают «Отмщение»." }
    },
    {
      key = "ij",
      tree = 3,
      row = 2,
      col = 1,
      max = 2,
      name = { de = "Verbessertes Richturteil", en = "Improved Judgement", fr = "Jugement amélioré", es = "Sentencia mejorada", pt = "Julgamento Aprimorado", ru = "Улучшенное провосудие" },
      spell = 25956,
      note = { de = "-1 Sek. Abklingzeit für Richturteil pro Rang (2/2: -2 Sek., also 8 statt 10 Sek.).", en = "-1 sec cooldown on Judgement per rank (2/2: -2 sec, so 8 instead of 10 sec).", fr = "-1 s de recharge pour Jugement par rang (2/2 : -2 s, soit 8 s au lieu de 10).", es = "-1 s de reutilización de Sentencia por rango (2/2: -2 s, es decir 8 en vez de 10 s).", pt = "-1 s de recarga em Julgamento por grau (2/2: -2 s, ou seja 8 em vez de 10 s).", ru = "-1 сек. к восстановлению «Правосудие» за ранг (2/2: -2 сек., то есть 8 вместо 10 сек.)." }
    },
    {
      key = "poj",
      tree = 3,
      row = 3,
      col = 4,
      max = 2,
      name = { de = "Streben nach Gerechtigkeit", en = "Pursuit of Justice", fr = "Poursuite de la justice", es = "Búsqueda de justicia", pt = "Busca de Justiça", ru = "Погоня за справедливостью" },
      spell = 26022,
      note = { de = "+8 % Lauf- und Reittempo mit Rang 1, +15 % mit 2/2. Stapelt nicht mit anderen Tempoeffekten. Spart auf jedem Questweg Zeit.", en = "+8% movement and mounted speed at rank 1, +15% at 2/2. Does not stack with other speed effects. Saves time on every quest route.", fr = "+8 % de vitesse de déplacement, monté ou non, au rang 1, +15 % à 2/2. Ne se cumule pas avec d’autres effets de vitesse. Fait gagner du temps sur chaque trajet.", es = "+8 % de velocidad de movimiento y montado en el rango 1, +15 % con 2/2. No se acumula con otros efectos de velocidad. Ahorra tiempo en cada ruta.", pt = "+8% de velocidade de movimento e montado no grau 1, +15% com 2/2. Não acumula com outros efeitos de velocidade. Economiza tempo em toda rota.", ru = "+8% к скорости передвижения, в том числе верхом, на 1-м ранге, +15% на 2/2. Не суммируется с другими эффектами скорости. Экономит время в пути." }
    },
    {
      key = "soc",
      tree = 3,
      row = 3,
      col = 3,
      max = 1,
      name = { de = "Siegel des Befehls", en = "Seal of Command", fr = "Sceau d'autorité", es = "Sello de orden", pt = "Selo de Comando", ru = "Печать повиновения" },
      spell = 20375,
      note = { de = "Siegel mit Chance auf zusätzlichen Heiligschaden in Höhe von 70 % des Waffenschadens: je langsamer die Waffe, desto härter der Treffer. Sein Richturteil trifft betäubte oder kampfunfähige Ziele etwa doppelt so hart.", en = "Seal with a chance to deal extra Holy damage equal to 70% of weapon damage: the slower the weapon, the harder the hit. Its Judgement hits stunned or incapacitated targets about twice as hard.", fr = "Sceau qui a une chance d’infliger des dégâts du Sacré supplémentaires égaux à 70 % des dégâts de l’arme : plus l’arme est lente, plus le coup est fort. Son Jugement frappe environ deux fois plus fort une cible étourdie ou neutralisée.", es = "Sello con probabilidad de infligir daño Sagrado adicional igual al 70 % del daño del arma: cuanto más lenta el arma, más fuerte el golpe. Su Sentencia golpea casi el doble a objetivos aturdidos o incapacitados.", pt = "Selo com chance de causar dano Sagrado extra igual a 70% do dano da arma: quanto mais lenta a arma, mais forte o golpe. O Julgamento dele acerta alvos atordoados ou incapacitados com cerca do dobro de força.", ru = "Печать с шансом нанести доп. урон от магии Света, равный 70% урона оружия: чем медленнее оружие, тем сильнее удар. Её «Правосудие» бьет оглушенные или выведенные из строя цели примерно вдвое сильнее." }
    },
    {
      key = "sj",
      tree = 3,
      row = 2,
      col = 3,
      max = 3,
      name = { de = "Gesegnetes Richturteil", en = "Sanctified Judgement", fr = "Jugement sanctifié", es = "Sentencia santificada", pt = "Julgamento Santificado", ru = "Священное правосудие" },
      spell = 1311074,
      note = { de = "Richturteil gibt mit 33/66/100 % Chance 20/40/60 % der Manakosten des Siegels zurück (3/3: immer 60 %). Dein wichtigstes Mana-Talent.", en = "Judgement has a 33/66/100% chance to return 20/40/60% of the seal’s Mana cost (3/3: always 60%). Your most important Mana talent.", fr = "Jugement a 33/66/100 % de chances de rendre 20/40/60 % du coût en mana du sceau (3/3 : toujours 60 %). Votre talent de mana le plus important.", es = "Sentencia tiene un 33/66/100 % de prob. de devolver el 20/40/60 % del coste de maná del sello (3/3: siempre el 60 %). Tu talento de maná más importante.", pt = "Julgamento tem 33/66/100% de chance de devolver 20/40/60% do custo de mana do selo (3/3: sempre 60%). Seu talento de mana mais importante.", ru = "«Правосудие» с шансом 33/66/100% возвращает 20/40/60% стоимости печати в мане (3/3: всегда 60%). Ваш главный талант для маны." }
    },
    {
      key = "thws",
      tree = 3,
      row = 4,
      col = 4,
      max = 3,
      name = { de = "Zweihandwaffen-Spezialisierung", en = "Two-Handed Weapon Specialization", fr = "Spécialisation Arme 2M", es = "Especialización en armas de dos manos", pt = "Especialização em Arma de Duas Mãos", ru = "Специализация на двуручном оружии" },
      spell = 20111,
      note = { de = "+2 % körperlichen und Heiligschaden pro Rang mit Zweihandwaffe (3/3: +6 %), dazu bis -20 % Bedrohung.", en = "+2% Physical and Holy damage per rank with a two-handed weapon (3/3: +6%), plus up to -20% threat.", fr = "+2 % de dégâts physiques et du Sacré par rang avec une arme à deux mains (3/3 : +6 %), et jusqu’à -20 % de menace.", es = "+2 % de daño físico y Sagrado por rango con arma de dos manos (3/3: +6 %), además de hasta -20 % de amenaza.", pt = "+2% de dano Físico e Sagrado por grau com arma de duas mãos (3/3: +6%), além de até -20% de ameaça.", ru = "+2% к физическому урону и урону от магии Света за ранг с двуручным оружием (3/3: +6%) и до -20% угрозы." }
    },
    {
      key = "sa",
      tree = 3,
      row = 4,
      col = 2,
      max = 1,
      name = { de = "Heiliger Richter", en = "Sacred Arbiter", fr = "Sentence sacrée", es = "Enjuiciador Sagrado", pt = "Arbítrio Sagrado", ru = "Священный вершитель" },
      spell = 1311087,
      note = { de = "Heiliger Stoß macht 20 % mehr Schaden und erneuert alle Richturteil-Effekte auf dem Ziel, im Schlachtzug auch die anderer Paladine.", en = "Holy Strike deals 20% more damage and refreshes all Judgement effects on the target, in a raid also those of other Paladins.", fr = "Frappe sacrée inflige 20 % de dégâts en plus et renouvelle tous les effets de Jugement sur la cible, en raid aussi ceux des autres paladins.", es = "Golpe Sagrado inflige un 20 % más de daño y renueva todos los efectos de Sentencia del objetivo, en banda también los de otros paladines.", pt = "Golpe Sagrado causa 20% a mais de dano e renova todos os efeitos de Julgamento no alvo, no raide também os de outros paladinos.", ru = "«Священный удар» наносит на 20% больше урона и обновляет все эффекты Правосудия на цели, в рейде и чужих паладинов." }
    },
    {
      key = "veng",
      tree = 3,
      row = 5,
      col = 3,
      max = 3,
      name = { de = "Rache", en = "Vengeance", fr = "Vengeance", es = "Venganza", pt = "Vingança", ru = "Отмщение" },
      spell = 20049,
      note = { de = "Nach einem direkten kritischen Treffer +1 % körperlichen und Heiligschaden pro Rang für 30 Sek., bis zu 5-mal stapelbar (3/3: +3 % je Stapel).", en = "After a non-periodic critical strike +1% Physical and Holy damage per rank for 30 sec, stacking up to 5 times (3/3: +3% per stack).", fr = "Après un coup critique non périodique, +1 % de dégâts physiques et du Sacré par rang pendant 30 s, cumulable 5 fois (3/3 : +3 % par cumul).", es = "Tras un crítico no periódico, +1 % de daño físico y Sagrado por rango durante 30 s, acumulable hasta 5 veces (3/3: +3 % por acumulación).", pt = "Após um crítico não periódico, +1% de dano Físico e Sagrado por grau por 30 s, acumulando até 5 vezes (3/3: +3% por acúmulo).", ru = "После непериодического крит. удара +1% к физическому урону и урону от магии Света за ранг на 30 сек., до 5 раз (3/3: +3% за стак)." }
    },
    {
      key = "rep",
      tree = 3,
      row = 5,
      col = 2,
      max = 1,
      name = { de = "Buße", en = "Repentance", fr = "Repentir", es = "Arrepentimiento", pt = "Contrição", ru = "Покаяние" },
      spell = 20066,
      note = { de = "Macht einen Humanoiden bis zu 6 Sek. kampfunfähig, Schaden weckt ihn. Mit Siegel des Befehls trifft das Richturteil danach doppelt (Makro M02). Voraussetzung für Entfesselter Zorn.", en = "Incapacitates a Humanoid for up to 6 sec, damage wakes it. With Seal of Command the Judgement that follows hits twice as hard (macro M02). Required for Unsealed Wrath.", fr = "Neutralise un humanoïde jusqu’à 6 s, les dégâts le réveillent. Avec Sceau d'autorité, le Jugement qui suit frappe deux fois plus fort (macro M02). Requis pour Courroux descellé.", es = "Incapacita a un humanoide hasta 6 s; el daño lo despierta. Con Sello de orden, la Sentencia siguiente golpea el doble (macro M02). Requisito de Cólera desellada.", pt = "Incapacita um humanoide por até 6 s; dano o desperta. Com Selo de Comando, o Julgamento seguinte bate o dobro (macro M02). Requisito de Ira Desatada.", ru = "Выводит гуманоида из строя до 6 сек., урон его будит. С «Печать повиновения» следующее «Правосудие» бьет вдвое сильнее (макрос M02). Нужно для «Освобожденный гнев»." }
    },
    {
      key = "ben",
      tree = 3,
      row = 1,
      col = 3,
      max = 5,
      name = { de = "Segnung", en = "Benediction", fr = "Bénédiction", es = "Oración", pt = "Bênção", ru = "Благодарение" },
      spell = 20101,
      note = { de = "-2 % Manakosten für Spontanzauber und -fähigkeiten pro Rang. Hier 1 Punkt, damit 25 Punkte im Baum für Champion des Lichts stehen.", en = "-2% Mana cost of instant spells and abilities per rank. One point here so the tree has the 25 points Champion of the Light needs.", fr = "-2 % du coût en mana des sorts et techniques instantanés par rang. Un point ici pour atteindre les 25 points requis par Champion de la lumière.", es = "-2 % del coste de maná de hechizos y facultades instantáneos por rango. Un punto aquí para llegar a los 25 que pide Campeón de la Luz.", pt = "-2% do custo de mana de feitiços e habilidades instantâneos por grau. Um ponto aqui para chegar aos 25 pontos que Campeão da Luz exige.", ru = "-2% к стоимости мгновенных заклинаний и способностей за ранг. Одно очко, чтобы набрать 25 очков для «Воитель Света»." }
    },
    {
      key = "cotl",
      tree = 3,
      row = 6,
      col = 3,
      max = 5,
      name = { de = "Champion des Lichts", en = "Champion of the Light", fr = "Champion de la lumière", es = "Campeón de la Luz", pt = "Campeão da Luz", ru = "Воитель Света" },
      spell = 1311084,
      note = { de = "+12 % deiner Intelligenz als Zauberschaden pro Rang (5/5: 60 %) und -0,2 Sek. Zauberzeit für Hammer des Zorns pro Rang (5/5: -1,0 Sek., der Hammer wird zum Spontanzauber).", en = "+12% of your Intellect as spell damage per rank (5/5: 60%) and -0.2 sec cast time on Hammer of Wrath per rank (5/5: -1.0 sec, the hammer becomes instant).", fr = "+12 % de votre Intelligence en dégâts des sorts par rang (5/5 : 60 %) et -0,2 s d’incantation pour Marteau de courroux par rang (5/5 : -1,0 s, le marteau devient instantané).", es = "+12 % de tu Inteligencia como daño con hechizos por rango (5/5: 60 %) y -0,2 s de lanzamiento de Martillo de cólera por rango (5/5: -1,0 s, el martillo pasa a ser instantáneo).", pt = "+12% do seu Intelecto como dano mágico por grau (5/5: 60%) e -0,2 s de conjuração em Martelo da Ira por grau (5/5: -1,0 s, o martelo fica instantâneo).", ru = "+12% вашего интеллекта к урону от заклинаний за ранг (5/5: 60%) и -0,2 сек. к применению «Молот гнева» за ранг (5/5: -1,0 сек., молот становится мгновенным)." }
    },
    {
      key = "uw",
      tree = 3,
      row = 7,
      col = 2,
      max = 1,
      name = { de = "Entfesselter Zorn", en = "Unsealed Wrath", fr = "Courroux descellé", es = "Cólera desellada", pt = "Ira Desatada", ru = "Освобожденный гнев" },
      spell = 1310735,
      note = { de = "Deine Nahkampftreffer speichern 15 Sek. lang eine Kopie des aktiven Siegels, bis zu 3-mal. Triffst du mit einem anderen Siegel, darf jede gespeicherte Kopie einmal auslösen. Grundlage des Siegelwechsels mit 60.", en = "Your melee hits store a copy of your active Seal for 15 sec, up to 3 times. When you hit with a different Seal, each stored copy gets one chance to trigger. The basis of seal swapping at 60.", fr = "Vos coups de mêlée stockent une copie du sceau actif pendant 15 s, jusqu’à 3 fois. Quand vous frappez avec un autre sceau, chaque copie a une chance de se déclencher. La base de l’alternance des sceaux au niveau 60.", es = "Tus golpes cuerpo a cuerpo guardan una copia del sello activo durante 15 s, hasta 3 veces. Al golpear con otro sello, cada copia guardada puede activarse una vez. La base del cambio de sellos a nivel 60.", pt = "Seus golpes corpo a corpo guardam uma cópia do selo ativo por 15 s, até 3 vezes. Ao acertar com outro selo, cada cópia guardada tem uma chance de ativar. A base da troca de selos no 60.", ru = "Ваши удары ближнего боя сохраняют копию активной печати на 15 сек., до 3 раз. При ударе с другой печатью каждая копия получает шанс сработать. Основа смены печатей на 60-м." }
    },
    {
      key = "ds",
      tree = 1,
      row = 1,
      col = 3,
      max = 5,
      name = { de = "Göttliche Stärke", en = "Divine Strength", fr = "Force divine", es = "Fuerza divina", pt = "Força Divina", ru = "Божественная сила" },
      spell = 20262,
      note = { de = "+2 % Stärke pro Rang (5/5: +10 %). Mehr Angriffskraft für jeden Schlag.", en = "+2% Strength per rank (5/5: +10%). More Attack Power for every swing.", fr = "+2 % de Force par rang (5/5 : +10 %). Plus de puissance d’attaque à chaque coup.", es = "+2 % de Fuerza por rango (5/5: +10 %). Más poder de ataque en cada golpe.", pt = "+2% de Força por grau (5/5: +10%). Mais Poder de Ataque em cada golpe.", ru = "+2% к силе за ранг (5/5: +10%). Больше силы атаки для каждого удара." }
    },
    {
      key = "rev",
      tree = 1,
      row = 2,
      col = 2,
      max = 2,
      name = { de = "Andacht", en = "Reverence", fr = "Révérence", es = "Reverencia", pt = "Reverência", ru = "Благоговение" },
      spell = 1310899,
      note = { de = "15 % deiner Manaregeneration laufen beim Zaubern weiter, mit 2/2 30 %. Weniger Pausen zum Trinken.", en = "15% of your Mana regeneration continues while casting, 30% at 2/2. Fewer breaks to drink.", fr = "15 % de votre régénération de mana continue pendant l’incantation, 30 % à 2/2. Moins de pauses pour boire.", es = "El 15 % de tu regeneración de maná continúa al lanzar hechizos, el 30 % con 2/2. Menos pausas para beber.", pt = "15% da sua regeneração de mana continua ao conjurar, 30% com 2/2. Menos pausas para beber.", ru = "15% восполнения маны продолжается во время чтения заклинаний, 30% на 2/2. Меньше пауз на питье." }
    },
    {
      key = "is",
      tree = 1,
      row = 2,
      col = 3,
      max = 5,
      name = { de = "Verbesserte Siegel", en = "Improved Seals", fr = "Sceaux améliorés", es = "Sellos mejorados", pt = "Selos Aprimorados", ru = "Улучшенные печати" },
      spell = 20224,
      note = { de = "+3 % Schaden deiner Siegel und Richturteile pro Rang (5/5: +15 %).", en = "+3% damage from your Seals and Judgements per rank (5/5: +15%).", fr = "+3 % de dégâts de vos sceaux et jugements par rang (5/5 : +15 %).", es = "+3 % de daño de tus sellos y sentencias por rango (5/5: +15 %).", pt = "+3% de dano dos seus selos e julgamentos por grau (5/5: +15%).", ru = "+3% к урону ваших печатей и Правосудия за ранг (5/5: +15%)." }
    },
    {
      key = "di",
      tree = 2,
      row = 1,
      col = 2,
      max = 5,
      name = { de = "Göttliche Weisheit", en = "Divine Intellect", fr = "Intelligence divine", es = "Intelecto divino", pt = "Intelecto Divino", ru = "Божественный интеллект" },
      spell = 20257,
      note = { de = "+2 % Intelligenz pro Rang (5/5: +10 %): mehr Mana und über Champion des Lichts auch mehr Zauberschaden.", en = "+2% Intellect per rank (5/5: +10%): more Mana and, through Champion of the Light, more spell damage.", fr = "+2 % d’Intelligence par rang (5/5 : +10 %) : plus de mana et, via Champion de la lumière, plus de dégâts des sorts.", es = "+2 % de Inteligencia por rango (5/5: +10 %): más maná y, gracias a Campeón de la Luz, más daño con hechizos.", pt = "+2% de Intelecto por grau (5/5: +10%): mais mana e, via Campeão da Luz, mais dano mágico.", ru = "+2% к интеллекту за ранг (5/5: +10%): больше маны и через «Воитель Света» больше урона от заклинаний." }
    },
    {
      key = "prec",
      tree = 2,
      row = 2,
      col = 1,
      max = 3,
      name = { de = "Präzision", en = "Precision", fr = "Précision", es = "Precisión", pt = "Precisão", ru = "Точность" },
      spell = 20189,
      note = { de = "+1 % Trefferchance pro Rang (3/3: +3 %). Hilft, die 8 % Trefferchance gegen Schlachtzugsbosse zu erreichen.", en = "+1% hit chance per rank (3/3: +3%). Helps you reach the 8% hit chance needed against raid bosses.", fr = "+1 % de chances de toucher par rang (3/3 : +3 %). Aide à atteindre les 8 % de toucher nécessaires contre les boss de raid.", es = "+1 % de prob. de golpe por rango (3/3: +3 %). Ayuda a llegar al 8 % de golpe necesario contra jefes de banda.", pt = "+1% de chance de acerto por grau (3/3: +3%). Ajuda a chegar aos 8% de acerto necessários contra chefes de raide.", ru = "+1% к меткости за ранг (3/3: +3%). Помогает набрать 8% меткости, нужные против рейдовых боссов." }
    }
  },
  talentOrder = { "def", "def", "def", "def", "def", "conv", "conv", "conv", "ij", "ij", "poj", "poj", "soc", "sj", "sj", "sj", "thws", "thws", "thws", "sa", "veng", "veng", "veng", "rep", "ben", "cotl", "cotl", "cotl", "cotl", "cotl", "uw", "ds", "ds", "ds", "ds", "ds", "rev", "rev", "is", "is", "is", "is", "is", "di", "di", "di", "di", "di", "prec", "prec", "prec" },
  trainer = {
    {
      level = 1,
      items = {
        {
          ["do"] = "learn",
          spells = { 465 }
        },
        {
          ["do"] = "learn",
          spells = { 635 }
        },
        {
          ["do"] = "learn",
          spells = { 20154 }
        }
      }
    },
    {
      level = 4,
      items = {
        {
          ["do"] = "learn",
          spells = { 19740 }
        },
        {
          ["do"] = "learn",
          spells = { 20271 }
        }
      }
    },
    {
      level = 6,
      items = {
        {
          ["do"] = "learn",
          spells = { 498 }
        },
        {
          ["do"] = "learn",
          spells = { 639 }
        },
        {
          ["do"] = "learn",
          spells = { 679 }
        },
        {
          ["do"] = "learn",
          spells = { 21082 }
        }
      }
    },
    {
      level = 8,
      items = {
        {
          ["do"] = "learn",
          spells = { 853 }
        },
        {
          ["do"] = "learn",
          spells = { 1152 }
        }
      }
    },
    {
      level = 10,
      items = {
        {
          ["do"] = "learn",
          spells = { 1022 }
        },
        {
          ["do"] = "learn",
          spells = { 10290 }
        },
        {
          ["do"] = "learn",
          spells = { 633 }
        },
        {
          ["do"] = "optional",
          spells = { 25780 },
          note = { de = "+33 % Bedrohung, Heiligangriffe noch mehr: nur zum Tanken. Allein beim Leveln ohne Nutzen.", en = "+33% threat, even more for Holy attacks: for tanking only. No use while levelling solo.", fr = "+33 % de menace, plus encore pour les attaques du Sacré : uniquement pour tanker. Inutile en solo.", es = "+33 % de amenaza, aún más con ataques Sagrados: solo para tanquear. Sin uso al subir de nivel solo.", pt = "+33% de ameaça, ainda mais em ataques Sagrados: só para tanquear. Sem uso ao subir de nível sozinho.", ru = "+33% угрозы, для атак Света еще больше: только для танка. В одиночной прокачке бесполезно." }
        },
        {
          ["do"] = "optional",
          spells = { 1311649 },
          note = { de = "Das Tank-Siegel: Heiligschaden pro Schlag und mit Schild eine Absorption, sein Richturteil verspottet das Ziel. Für Vergeltung allein nicht nötig; lernen, wenn du in Dungeons tankst.", en = "The tank seal: Holy damage per swing and, with a shield, an absorb; its Judgement taunts. Not needed for solo Retribution; learn it if you tank dungeons.", fr = "Le sceau du tank : dégâts du Sacré à chaque coup et, avec un bouclier, une absorption ; son Jugement provoque. Inutile en Vindicte solo ; à apprendre si vous tankez en donjon.", es = "El sello de tanque: daño Sagrado por golpe y, con escudo, una absorción; su Sentencia provoca. Innecesario para Reprensión en solitario; apréndelo si tanqueas mazmorras.", pt = "O selo de tanque: dano Sagrado por golpe e, com escudo, uma absorção; o Julgamento dele provoca. Desnecessário para Retribuição solo; aprenda se for tanquear masmorras.", ru = "Печать танка: урон от магии Света за удар и со щитом поглощение, её «Правосудие» провоцирует. Для одиночного «Воздаяния» не нужна; изучайте, если танкуете в подземельях." }
        },
        {
          ["do"] = "learn",
          spells = { 20287 }
        }
      }
    },
    {
      level = 12,
      items = {
        {
          ["do"] = "learn",
          spells = { 19834 }
        },
        {
          ["do"] = "learn",
          spells = { 678 }
        },
        {
          ["do"] = "info",
          note = { de = "Erlösung lernst du über eine Klassenquest, nicht beim Lehrer. Die Questreihe für dein Volk steht ebenfalls auf dieser Stufe.", en = "Redemption is learned from a class quest, not from the trainer. The quest chain for your race is listed on this level too.", fr = "Rédemption s’apprend par une quête de classe, pas auprès du maître. La suite de quêtes de votre race figure aussi à ce niveau.", es = "Redención se aprende con una misión de clase, no con el instructor. La cadena de misiones de tu raza también aparece en este nivel.", pt = "Redenção é aprendido em uma missão de classe, não com o instrutor. A sequência de missões da sua raça também aparece neste nível.", ru = "Искупление изучается в классовом задании, а не у учителя. Цепочка заданий для вашей расы тоже указана на этом уровне." }
        },
        {
          ["do"] = "learn",
          spells = { 20162 }
        },
        {
          ["do"] = "info",
          note = { de = "Erlösung: Klassenquest „The Tome of Divinity“ bei Duthorian Rall in Sturmwind (zu prüfen). Du bringst 10 Leinenstoff und folgst der Spur nach Wald von Elwynn; am Ende lernst du Erlösung.", en = "Redemption: class quest “The Tome of Divinity” from Duthorian Rall in Stormwind City. You hand in 10 Linen Cloth and follow the trail into Elwynn Forest; at the end you learn Redemption.", fr = "Rédemption : quête de classe « The Tome of Divinity » auprès de Duthorian Rall à Hurlevent (à vérifier). Remettez 10 Etoffe de lin et suivez la piste jusqu’en Forêt d'Elwynn ; à la fin, vous apprenez Rédemption.", es = "Redención: misión de clase «The Tome of Divinity» de Duthorian Rall en Ciudad de Ventormenta (por comprobar). Entregas 10 Paño de lino y sigues la pista hasta Bosque de Elwynn; al final aprendes Redención.", pt = "Redenção: missão de classe “The Tome of Divinity” com Duthorian Rall em Ventobravo (a verificar). Você entrega 10 Linho e segue a pista até Floresta de Elwynn; no fim aprende Redenção.", ru = "«Искупление»: классовое задание «The Tome of Divinity» у Duthorian Rall в «Штормград» (требует проверки). Сдайте 10 «Льняной материал» и идите по следу в «Элвиннский лес»; в конце вы изучите «Искупление»." },
          races = { "HUMAN" }
        },
        {
          ["do"] = "info",
          note = { de = "Erlösung: Klassenquest „The Tome of Divinity“ bei Tiza Battleforge in Ironforge (zu prüfen). Du bringst 10 Leinenstoff und folgst der Spur nach Dun Morogh; am Ende lernst du Erlösung.", en = "Redemption: class quest “The Tome of Divinity” from Tiza Battleforge in Ironforge. You hand in 10 Linen Cloth and follow the trail into Dun Morogh; at the end you learn Redemption.", fr = "Rédemption : quête de classe « The Tome of Divinity » auprès de Tiza Battleforge à Forgefer (à vérifier). Remettez 10 Etoffe de lin et suivez la piste jusqu’en Dun Morogh ; à la fin, vous apprenez Rédemption.", es = "Redención: misión de clase «The Tome of Divinity» de Tiza Battleforge en Forjaz (por comprobar). Entregas 10 Paño de lino y sigues la pista hasta Dun Morogh; al final aprendes Redención.", pt = "Redenção: missão de classe “The Tome of Divinity” com Tiza Battleforge em Altaforja (a verificar). Você entrega 10 Linho e segue a pista até Dun Morogh; no fim aprende Redenção.", ru = "«Искупление»: классовое задание «The Tome of Divinity» у Tiza Battleforge в «Стальгорн» (требует проверки). Сдайте 10 «Льняной материал» и идите по следу в «Дун Морог»; в конце вы изучите «Искупление»." },
          races = { "DWARF" }
        },
        {
          ["do"] = "info",
          note = { de = "Erlösung: Klassenquest „Eine Lektion in Sachen Göttlichkeit“ bei Danitha Morr in der Bandarionfestung, Tirisfal. Die Reihe führt dich nach Undercity und zurück; am Ende lernst du Erlösung.", en = "Redemption: class quest “A Lesson in Divinity” from Danitha Morr at Bandarion Keep in Tirisfal Glades. The chain takes you to Undercity and back; at the end you learn Redemption.", fr = "Rédemption : quête de classe « Une leçon de divinité » auprès de Danitha Morr à la forteresse de Bandarion, Clairières de Tirisfal. La suite vous mène à Fossoyeuse et retour ; à la fin, vous apprenez Rédemption.", es = "Redención: misión de clase «A Lesson in Divinity» de Danitha Morr en el Castillo Bandarion, Claros de Tirisfal (nombres por comprobar). La cadena te lleva a Entrañas y de vuelta; al final aprendes Redención.", pt = "Redenção: missão de classe “A Lesson in Divinity” com Danitha Morr na Bastilha de Bandarion, Clareiras de Tirisfal (nomes a verificar). A sequência leva você a Cidade Baixa e de volta; no fim aprende Redenção.", ru = "«Искупление»: классовое задание «A Lesson in Divinity» у Danitha Morr в Крепости Бандариона, «Тирисфальские леса» (названия требуют проверки). Цепочка ведет в «Подгород» и обратно; в конце вы изучите «Искупление»." },
          races = { "UNDEAD" }
        }
      }
    },
    {
      level = 14,
      items = {
        {
          ["do"] = "learn",
          spells = { 19742 }
        },
        {
          ["do"] = "learn",
          spells = { 647 }
        }
      }
    },
    {
      level = 16,
      items = {
        {
          ["do"] = "learn",
          spells = { 7294 }
        }
      }
    },
    {
      level = 18,
      items = {
        {
          ["do"] = "learn",
          spells = { 1044 }
        },
        {
          ["do"] = "learn",
          spells = { 5573 }
        },
        {
          ["do"] = "optional",
          spells = { 1311656 },
          note = { de = "Das Tank-Siegel: Heiligschaden pro Schlag und mit Schild eine Absorption, sein Richturteil verspottet das Ziel. Für Vergeltung allein nicht nötig; lernen, wenn du in Dungeons tankst.", en = "The tank seal: Holy damage per swing and, with a shield, an absorb; its Judgement taunts. Not needed for solo Retribution; learn it if you tank dungeons.", fr = "Le sceau du tank : dégâts du Sacré à chaque coup et, avec un bouclier, une absorption ; son Jugement provoque. Inutile en Vindicte solo ; à apprendre si vous tankez en donjon.", es = "El sello de tanque: daño Sagrado por golpe y, con escudo, una absorción; su Sentencia provoca. Innecesario para Reprensión en solitario; apréndelo si tanqueas mazmorras.", pt = "O selo de tanque: dano Sagrado por golpe e, com escudo, uma absorção; o Julgamento dele provoca. Desnecessário para Retribuição solo; aprenda se for tanquear masmorras.", ru = "Печать танка: урон от магии Света за удар и со щитом поглощение, её «Правосудие» провоцирует. Для одиночного «Воздаяния» не нужна; изучайте, если танкуете в подземельях." }
        },
        {
          ["do"] = "learn",
          spells = { 20288 }
        },
        {
          ["do"] = "info",
          note = { de = "Waffenquest ab 18: Die Reihe beginnt mit „Diplomatischer Zwischenfall“ bei Danitha Morr in der Bandarionfestung. Gesucht sind Teile aus Todesminen, Burg Shadowfang und vom Eingang der Blackfathom-Tiefe; zum Schluss (ab 20) besiegst du den Elite-Worgen „Feuerauge der Alte“ (Stufe 25) in Silberwald. Lohn: das Zweihandschwert „Wolfsbann“.", en = "Weapon quest from 18: the chain starts with “Diplomatic Incident” from Danitha Morr at Bandarion Keep. You need parts from Deadmines, Shadowfang Keep and the entrance of Blackfathom Deeps; at the end (from 20) you defeat the elite worgen Old Fire-Eye (level 25) in Silverpine Forest. Reward: Wolfsbane, a slow two-handed sword.", fr = "Quête d’arme dès 18 : la suite commence par « Incident diplomatique » auprès de Danitha Morr à la forteresse de Bandarion. Il faut des pièces de Mortemines, de Donjon d'Ombrecroc et de l’entrée de Profondeurs de Brassenoire ; à la fin (dès 20), vous battez le worgen élite, le vieil Œil-de-feu (niveau 25), en Forêt des Pins argentés (Silverpine Forest). Récompense : l’épée à deux mains « Aconit ».", es = "Misión de arma desde el 18: la cadena empieza con «Diplomatic Incident» de Danitha Morr en el Castillo Bandarion (nombres por comprobar). Necesitas piezas de Minas de la Muerte, Castillo de Colmillo Oscuro y la entrada de Cavernas de Brazanegra; al final (desde el 20) derrotas al huargen élite «Old Fire-Eye» (nivel 25) en Bosque de Argénteos. Recompensa: la espada de dos manos «Aterralobos».", pt = "Missão de arma a partir do 18: a sequência começa com “Diplomatic Incident” com Danitha Morr na Bastilha de Bandarion (nomes a verificar). Você precisa de peças de Minas Mortas, Bastilha da Presa Negra e da entrada de Profundezas Negras; no fim (a partir do 20) derrota o worgen de elite “Old Fire-Eye” (nível 25) em Floresta de Pinhaprata. Recompensa: a espada de duas mãos “Wolfsbane” (a verificar).", ru = "Задание на оружие с 18-го: цепочка начинается с «Diplomatic Incident» у Danitha Morr в Крепости Бандариона (названия требуют проверки). Нужны предметы из «Мертвые копи», «Крепость Темного Клыка» и у входа в «Непроглядная Пучина»; в конце (с 20-го) вы побеждаете элитного воргена «Old Fire-Eye» (25-й уровень) в «Серебряный бор». Награда: двуручный меч «Аконит»." },
          races = { "UNDEAD" }
        }
      }
    },
    {
      level = 20,
      items = {
        {
          ["do"] = "learn",
          spells = { 20217 }
        },
        {
          ["do"] = "learn",
          spells = { 26573 }
        },
        {
          ["do"] = "learn",
          spells = { 643 }
        },
        {
          ["do"] = "learn",
          spells = { 879 }
        },
        {
          ["do"] = "learn",
          spells = { 19750 }
        },
        {
          ["do"] = "learn",
          spells = { 1866 }
        },
        {
          ["do"] = "info",
          note = { de = "Waffenquest: „The Tome of Valor“ beginnt beim Paladinlehrer, danach „The Test of Righteousness“ bei Jordan Stilwell vor Ironforge (zu prüfen). Gesucht sind Teile aus Todesminen, Burg Shadowfang und vom Eingang der Blackfathom-Tiefe. Lohn: Verigans Faust, eine langsame Zweihandwaffe.", en = "Weapon quest: “The Tome of Valor” starts at the Paladin trainer, then “The Test of Righteousness” with Jordan Stilwell outside Ironforge. You need parts from Deadmines, Shadowfang Keep and the entrance of Blackfathom Deeps. Reward: Verigan's Fist, a slow two-handed weapon.", fr = "Quête d’arme : « The Tome of Valor » commence chez le maître paladin, puis « The Test of Righteousness » avec Jordan Stilwell devant Forgefer (à vérifier). Il faut des pièces de Mortemines, de Donjon d'Ombrecroc et de l’entrée de Profondeurs de Brassenoire. Récompense : Poing de Verigan, une arme à deux mains lente.", es = "Misión de arma: «The Tome of Valor» empieza con el instructor de paladines y sigue con «The Test of Righteousness» de Jordan Stilwell a las puertas de Forjaz (por comprobar). Necesitas piezas de Minas de la Muerte, Castillo de Colmillo Oscuro y la entrada de Cavernas de Brazanegra. Recompensa: Puño de Verigan, un arma lenta de dos manos.", pt = "Missão de arma: “The Tome of Valor” começa no instrutor de paladinos e segue com “The Test of Righteousness” com Jordan Stilwell diante de Altaforja (a verificar). Você precisa de peças de Minas Mortas, Bastilha da Presa Negra e da entrada de Profundezas Negras. Recompensa: Punho de Verigan, uma arma lenta de duas mãos.", ru = "Задание на оружие: «The Tome of Valor» у учителя паладинов, затем «The Test of Righteousness» у Jordan Stilwell у ворот «Стальгорн» (требует проверки). Нужны предметы из «Мертвые копи», «Крепость Темного Клыка» и у входа в «Непроглядная Пучина». Награда: «Боевая перчатка Веригана», медленное двуручное оружие." },
          races = { "HUMAN", "DWARF" }
        }
      }
    },
    {
      level = 22,
      items = {
        {
          ["do"] = "learn",
          spells = { 19835 }
        },
        {
          ["do"] = "learn",
          spells = { 19746 }
        },
        {
          ["do"] = "learn",
          spells = { 1026 }
        },
        {
          ["do"] = "optional",
          spells = { 20164 },
          note = { de = "Gibt Schlägen eine Chance zu betäuben. Laut Guides vor allem für PvP und gegen fliehende Gegner, im PvE selten gebraucht.", en = "Gives swings a chance to stun. Guides see it mainly for PvP and fleeing enemies; rarely needed in PvE.", fr = "Donne aux coups une chance d’étourdir. Surtout utile en JcJ et contre les fuyards ; rarement nécessaire en JcE.", es = "Da a los golpes probabilidad de aturdir. Sobre todo para JcJ y enemigos que huyen; poco útil en JcE.", pt = "Dá aos golpes chance de atordoar. Útil sobretudo em JxJ e contra inimigos em fuga; raramente necessário em JxA.", ru = "Дает ударам шанс оглушить. Полезно в основном в PvP и против убегающих врагов, в PvE редко нужно." }
        },
        {
          ["do"] = "learn",
          spells = { 20305 }
        }
      }
    },
    {
      level = 24,
      items = {
        {
          ["do"] = "learn",
          spells = { 5599 }
        },
        {
          ["do"] = "learn",
          spells = { 19850 }
        },
        {
          ["do"] = "learn",
          spells = { 5588 }
        },
        {
          ["do"] = "learn",
          spells = { 10322 }
        },
        {
          ["do"] = "learn",
          spells = { 2878 }
        }
      }
    },
    {
      level = 26,
      items = {
        {
          ["do"] = "learn",
          spells = { 19939 }
        },
        {
          ["do"] = "learn",
          spells = { 10298 }
        },
        {
          ["do"] = "optional",
          spells = { 20163 },
          note = { de = "Das Tank-Siegel: Heiligschaden pro Schlag und mit Schild eine Absorption, sein Richturteil verspottet das Ziel. Für Vergeltung allein nicht nötig; lernen, wenn du in Dungeons tankst.", en = "The tank seal: Holy damage per swing and, with a shield, an absorb; its Judgement taunts. Not needed for solo Retribution; learn it if you tank dungeons.", fr = "Le sceau du tank : dégâts du Sacré à chaque coup et, avec un bouclier, une absorption ; son Jugement provoque. Inutile en Vindicte solo ; à apprendre si vous tankez en donjon.", es = "El sello de tanque: daño Sagrado por golpe y, con escudo, una absorción; su Sentencia provoca. Innecesario para Reprensión en solitario; apréndelo si tanqueas mazmorras.", pt = "O selo de tanque: dano Sagrado por golpe e, com escudo, uma absorção; o Julgamento dele provoca. Desnecessário para Retribuição solo; aprenda se for tanquear masmorras.", ru = "Печать танка: урон от магии Света за удар и со щитом поглощение, её «Правосудие» провоцирует. Для одиночного «Воздаяния» не нужна; изучайте, если танкуете в подземельях." }
        },
        {
          ["do"] = "learn",
          spells = { 20289 }
        }
      }
    },
    {
      level = 28,
      items = {
        {
          ["do"] = "learn",
          spells = { 5614 }
        },
        {
          ["do"] = "learn",
          spells = { 680 }
        },
        {
          ["do"] = "learn",
          spells = { 19876 }
        }
      }
    },
    {
      level = 30,
      items = {
        {
          ["do"] = "learn",
          spells = { 20116 }
        },
        {
          ["do"] = "learn",
          spells = { 10291 }
        },
        {
          ["do"] = "learn",
          spells = { 19752 }
        },
        {
          ["do"] = "learn",
          spells = { 1042 }
        },
        {
          ["do"] = "learn",
          spells = { 2800 }
        },
        {
          ["do"] = "learn",
          spells = { 20915 }
        },
        {
          ["do"] = "learn",
          spells = { 20165 }
        }
      }
    },
    {
      level = 32,
      items = {
        {
          ["do"] = "learn",
          spells = { 19836 }
        },
        {
          ["do"] = "learn",
          spells = { 19888 }
        },
        {
          ["do"] = "learn",
          spells = { 20306 }
        }
      }
    },
    {
      level = 34,
      items = {
        {
          ["do"] = "learn",
          spells = { 19852 }
        },
        {
          ["do"] = "learn",
          spells = { 642 }
        },
        {
          ["do"] = "learn",
          spells = { 19940 }
        },
        {
          ["do"] = "optional",
          spells = { 20419 },
          note = { de = "Das Tank-Siegel: Heiligschaden pro Schlag und mit Schild eine Absorption, sein Richturteil verspottet das Ziel. Für Vergeltung allein nicht nötig; lernen, wenn du in Dungeons tankst.", en = "The tank seal: Holy damage per swing and, with a shield, an absorb; its Judgement taunts. Not needed for solo Retribution; learn it if you tank dungeons.", fr = "Le sceau du tank : dégâts du Sacré à chaque coup et, avec un bouclier, une absorption ; son Jugement provoque. Inutile en Vindicte solo ; à apprendre si vous tankez en donjon.", es = "El sello de tanque: daño Sagrado por golpe y, con escudo, una absorción; su Sentencia provoca. Innecesario para Reprensión en solitario; apréndelo si tanqueas mazmorras.", pt = "O selo de tanque: dano Sagrado por golpe e, com escudo, uma absorção; o Julgamento dele provoca. Desnecessário para Retribuição solo; aprenda se for tanquear masmorras.", ru = "Печать танка: урон от магии Света за удар и со щитом поглощение, её «Правосудие» провоцирует. Для одиночного «Воздаяния» не нужна; изучайте, если танкуете в подземельях." }
        },
        {
          ["do"] = "learn",
          spells = { 20290 }
        }
      }
    },
    {
      level = 36,
      items = {
        {
          ["do"] = "learn",
          spells = { 5615 }
        },
        {
          ["do"] = "learn",
          spells = { 19891 }
        },
        {
          ["do"] = "learn",
          spells = { 2495 }
        },
        {
          ["do"] = "learn",
          spells = { 10324 }
        },
        {
          ["do"] = "learn",
          spells = { 10299 }
        }
      }
    },
    {
      level = 38,
      items = {
        {
          ["do"] = "learn",
          spells = { 10278 }
        },
        {
          ["do"] = "learn",
          spells = { 3472 }
        },
        {
          ["do"] = "learn",
          spells = { 20166 }
        },
        {
          ["do"] = "learn",
          spells = { 5627 }
        }
      }
    },
    {
      level = 40,
      items = {
        {
          ["do"] = "learn",
          spells = { 20922 }
        },
        {
          ["do"] = "learn",
          spells = { 1032 }
        },
        {
          ["do"] = "learn",
          spells = { 5589 }
        },
        {
          ["do"] = "learn",
          spells = { 20918 }
        },
        {
          ["do"] = "learn",
          spells = { 20347 }
        },
        {
          ["do"] = "learn",
          spells = { 19895 }
        },
        {
          ["do"] = "info",
          note = { de = "Ab 40 bekommst du dein Schlachtross über eine kurze Klassenquest, nicht beim Lehrer: Paladine der Allianz schickt der Lehrer in die Kathedrale von Sturmwind, Untote erhalten es in der Bandarionfestung.", en = "From 40 you get your warhorse from a short class quest, not from the trainer: the trainer sends Alliance Paladins to the cathedral in Stormwind City, Undead receive it at Bandarion Keep.", fr = "Dès 40, vous obtenez votre cheval de guerre par une courte quête de classe, pas chez le maître : le maître envoie les paladins de l’Alliance à la cathédrale de Hurlevent, les morts-vivants le reçoivent à la forteresse de Bandarion.", es = "Desde el 40 consigues tu corcel de guerra con una breve misión de clase, no con el instructor: el instructor envía a los paladines de la Alianza a la catedral de Ciudad de Ventormenta; los no-muertos lo reciben en el Castillo Bandarion.", pt = "A partir do 40 você ganha seu cavalo de guerra numa missão de classe curta, não no instrutor: o instrutor envia os paladinos da Aliança à catedral de Ventobravo; os mortos-vivos o recebem na Bastilha de Bandarion.", ru = "С 40-го боевого коня дают за короткое классовое задание, а не у учителя: паладинов Альянса учитель отправляет в собор «Штормград», нежить получает его в Крепости Бандариона." }
        }
      }
    },
    {
      level = 42,
      items = {
        {
          ["do"] = "learn",
          spells = { 19837 }
        },
        {
          ["do"] = "learn",
          spells = { 4987 }
        },
        {
          ["do"] = "learn",
          spells = { 19941 }
        },
        {
          ["do"] = "optional",
          spells = { 20421 },
          note = { de = "Das Tank-Siegel: Heiligschaden pro Schlag und mit Schild eine Absorption, sein Richturteil verspottet das Ziel. Für Vergeltung allein nicht nötig; lernen, wenn du in Dungeons tankst.", en = "The tank seal: Holy damage per swing and, with a shield, an absorb; its Judgement taunts. Not needed for solo Retribution; learn it if you tank dungeons.", fr = "Le sceau du tank : dégâts du Sacré à chaque coup et, avec un bouclier, une absorption ; son Jugement provoque. Inutile en Vindicte solo ; à apprendre si vous tankez en donjon.", es = "El sello de tanque: daño Sagrado por golpe y, con escudo, una absorción; su Sentencia provoca. Innecesario para Reprensión en solitario; apréndelo si tanqueas mazmorras.", pt = "O selo de tanque: dano Sagrado por golpe e, com escudo, uma absorção; o Julgamento dele provoca. Desnecessário para Retribuição solo; aprenda se for tanquear masmorras.", ru = "Печать танка: урон от магии Света за удар и со щитом поглощение, её «Правосудие» провоцирует. Для одиночного «Воздаяния» не нужна; изучайте, если танкуете в подземельях." }
        },
        {
          ["do"] = "learn",
          spells = { 20291 }
        },
        {
          ["do"] = "learn",
          spells = { 20307 }
        }
      }
    },
    {
      level = 44,
      items = {
        {
          ["do"] = "learn",
          spells = { 19853 }
        },
        {
          ["do"] = "learn",
          spells = { 10312 }
        },
        {
          ["do"] = "learn",
          spells = { 19897 }
        },
        {
          ["do"] = "learn",
          spells = { 24275 }
        },
        {
          ["do"] = "learn",
          spells = { 5569 }
        }
      }
    },
    {
      level = 46,
      items = {
        {
          ["do"] = "learn",
          spells = { 6940 }
        },
        {
          ["do"] = "learn",
          spells = { 10328 }
        },
        {
          ["do"] = "learn",
          spells = { 10300 }
        }
      }
    },
    {
      level = 48,
      items = {
        {
          ["do"] = "learn",
          spells = { 19899 }
        },
        {
          ["do"] = "learn",
          spells = { 20772 }
        },
        {
          ["do"] = "learn",
          spells = { 20356 }
        }
      }
    },
    {
      level = 50,
      items = {
        {
          ["do"] = "learn",
          spells = { 20923 }
        },
        {
          ["do"] = "learn",
          spells = { 10292 }
        },
        {
          ["do"] = "learn",
          spells = { 1020 }
        },
        {
          ["do"] = "learn",
          spells = { 19942 }
        },
        {
          ["do"] = "learn",
          spells = { 2812 }
        },
        {
          ["do"] = "learn",
          spells = { 10310 }
        },
        {
          ["do"] = "learn",
          spells = { 20919 }
        },
        {
          ["do"] = "optional",
          spells = { 20422 },
          note = { de = "Das Tank-Siegel: Heiligschaden pro Schlag und mit Schild eine Absorption, sein Richturteil verspottet das Ziel. Für Vergeltung allein nicht nötig; lernen, wenn du in Dungeons tankst.", en = "The tank seal: Holy damage per swing and, with a shield, an absorb; its Judgement taunts. Not needed for solo Retribution; learn it if you tank dungeons.", fr = "Le sceau du tank : dégâts du Sacré à chaque coup et, avec un bouclier, une absorption ; son Jugement provoque. Inutile en Vindicte solo ; à apprendre si vous tankez en donjon.", es = "El sello de tanque: daño Sagrado por golpe y, con escudo, una absorción; su Sentencia provoca. Innecesario para Reprensión en solitario; apréndelo si tanqueas mazmorras.", pt = "O selo de tanque: dano Sagrado por golpe e, com escudo, uma absorção; o Julgamento dele provoca. Desnecessário para Retribuição solo; aprenda se for tanquear masmorras.", ru = "Печать танка: урон от магии Света за удар и со щитом поглощение, её «Правосудие» провоцирует. Для одиночного «Воздаяния» не нужна; изучайте, если танкуете в подземельях." }
        },
        {
          ["do"] = "learn",
          spells = { 20348 }
        },
        {
          ["do"] = "learn",
          spells = { 20292 }
        }
      }
    },
    {
      level = 52,
      items = {
        {
          ["do"] = "learn",
          spells = { 19838 }
        },
        {
          ["do"] = "learn",
          spells = { 10313 }
        },
        {
          ["do"] = "optional",
          spells = { 25782 },
          note = { de = "Wirkt eine Stunde auf alle Mitglieder derselben Klasse in Gruppe oder Schlachtzug. Allein bringt er nichts mehr als Segen der Macht; für Schlachtzüge lernen.", en = "Lasts one hour on every member of the same class in your party or raid. Solo it gives nothing over Blessing of Might; learn it for raids.", fr = "Dure une heure sur tous les membres de la même classe du groupe ou du raid. En solo, rien de plus que Bénédiction de puissance ; à apprendre pour les raids.", es = "Dura una hora en todos los miembros de la misma clase del grupo o banda. En solitario no aporta más que Bendición del poderío; apréndela para bandas.", pt = "Dura uma hora em todos os membros da mesma classe do grupo ou raide. Sozinho não dá nada além de Bênção do Poder; aprenda para raides.", ru = "Действует час на всех членов группы или рейда того же класса. В одиночку не лучше «Благословение могущества»; изучайте для рейдов." }
        },
        {
          ["do"] = "learn",
          spells = { 24274 }
        },
        {
          ["do"] = "learn",
          spells = { 10332 }
        },
        {
          ["do"] = "learn",
          spells = { 20308 }
        },
        {
          ["do"] = "learn",
          spells = { 19896 }
        },
        {
          ["do"] = "learn",
          spells = { 10326 }
        }
      }
    },
    {
      level = 54,
      items = {
        {
          ["do"] = "learn",
          spells = { 20729 }
        },
        {
          ["do"] = "learn",
          spells = { 19854 }
        },
        {
          ["do"] = "optional",
          spells = { 25894 },
          note = { de = "Eine Stunde für alle Mitglieder derselben Klasse im Schlachtzug. Allein ohne Vorteil; für Schlachtzüge lernen.", en = "One hour for every member of the same class in the raid. No benefit solo; learn it for raids.", fr = "Une heure pour tous les membres de la même classe du raid. Aucun avantage en solo ; à apprendre pour les raids.", es = "Una hora para todos los miembros de la misma clase de la banda. Sin ventaja en solitario; apréndela para bandas.", pt = "Uma hora para todos os membros da mesma classe no raide. Sem vantagem sozinho; aprenda para raides.", ru = "Час для всех членов рейда того же класса. В одиночку без пользы; изучайте для рейдов." }
        },
        {
          ["do"] = "learn",
          spells = { 10308 }
        },
        {
          ["do"] = "learn",
          spells = { 10329 }
        }
      }
    },
    {
      level = 56,
      items = {
        {
          ["do"] = "learn",
          spells = { 19898 }
        },
        {
          ["do"] = "learn",
          spells = { 10301 }
        }
      }
    },
    {
      level = 58,
      items = {
        {
          ["do"] = "learn",
          spells = { 19943 }
        },
        {
          ["do"] = "optional",
          spells = { 20423 },
          note = { de = "Das Tank-Siegel: Heiligschaden pro Schlag und mit Schild eine Absorption, sein Richturteil verspottet das Ziel. Für Vergeltung allein nicht nötig; lernen, wenn du in Dungeons tankst.", en = "The tank seal: Holy damage per swing and, with a shield, an absorb; its Judgement taunts. Not needed for solo Retribution; learn it if you tank dungeons.", fr = "Le sceau du tank : dégâts du Sacré à chaque coup et, avec un bouclier, une absorption ; son Jugement provoque. Inutile en Vindicte solo ; à apprendre si vous tankez en donjon.", es = "El sello de tanque: daño Sagrado por golpe y, con escudo, una absorción; su Sentencia provoca. Innecesario para Reprensión en solitario; apréndelo si tanqueas mazmorras.", pt = "O selo de tanque: dano Sagrado por golpe e, com escudo, uma absorção; o Julgamento dele provoca. Desnecessário para Retribuição solo; aprenda se for tanquear masmorras.", ru = "Печать танка: урон от магии Света за удар и со щитом поглощение, её «Правосудие» провоцирует. Для одиночного «Воздаяния» не нужна; изучайте, если танкуете в подземельях." }
        },
        {
          ["do"] = "learn",
          spells = { 20293 }
        },
        {
          ["do"] = "learn",
          spells = { 20357 }
        }
      }
    },
    {
      level = 60,
      items = {
        {
          ["do"] = "learn",
          spells = { 25291 }
        },
        {
          ["do"] = "learn",
          spells = { 25290 }
        },
        {
          ["do"] = "learn",
          spells = { 20924 }
        },
        {
          ["do"] = "learn",
          spells = { 10293 }
        },
        {
          ["do"] = "learn",
          spells = { 10314 }
        },
        {
          ["do"] = "learn",
          spells = { 19900 }
        },
        {
          ["do"] = "optional",
          spells = { 25898 },
          note = { de = "+10 % Werte eine Stunde lang für alle Mitglieder derselben Klasse im Schlachtzug. Für Schlachtzüge lernen.", en = "+10% stats for one hour on every member of the same class in the raid. Learn it for raids.", fr = "+10 % de caractéristiques pendant une heure pour tous les membres de la même classe du raid. À apprendre pour les raids.", es = "+10 % de atributos durante una hora para todos los miembros de la misma clase de la banda. Apréndela para bandas.", pt = "+10% de atributos por uma hora para todos os membros da mesma classe no raide. Aprenda para raides.", ru = "+10% к характеристикам на час для всех членов рейда того же класса. Изучайте для рейдов." }
        },
        {
          ["do"] = "optional",
          spells = { 25916 },
          note = { de = "Wirkt eine Stunde auf alle Mitglieder derselben Klasse in Gruppe oder Schlachtzug. Allein bringt er nichts mehr als Segen der Macht; für Schlachtzüge lernen.", en = "Lasts one hour on every member of the same class in your party or raid. Solo it gives nothing over Blessing of Might; learn it for raids.", fr = "Dure une heure sur tous les membres de la même classe du groupe ou du raid. En solo, rien de plus que Bénédiction de puissance ; à apprendre pour les raids.", es = "Dura una hora en todos los miembros de la misma clase del grupo o banda. En solitario no aporta más que Bendición del poderío; apréndela para bandas.", pt = "Dura uma hora em todos os membros da mesma classe do grupo ou raide. Sozinho não dá nada além de Bênção do Poder; aprenda para raides.", ru = "Действует час на всех членов группы или рейда того же класса. В одиночку не лучше «Благословение могущества»; изучайте для рейдов." }
        },
        {
          ["do"] = "optional",
          spells = { 25918 },
          note = { de = "Eine Stunde für alle Mitglieder derselben Klasse im Schlachtzug. Allein ohne Vorteil; für Schlachtzüge lernen.", en = "One hour for every member of the same class in the raid. No benefit solo; learn it for raids.", fr = "Une heure pour tous les membres de la même classe du raid. Aucun avantage en solo ; à apprendre pour les raids.", es = "Una hora para todos los miembros de la misma clase de la banda. Sin ventaja en solitario; apréndela para bandas.", pt = "Uma hora para todos os membros da mesma classe no raide. Sem vantagem sozinho; aprenda para raides.", ru = "Час для всех членов рейда того же класса. В одиночку без пользы; изучайте для рейдов." }
        },
        {
          ["do"] = "learn",
          spells = { 24239 }
        },
        {
          ["do"] = "learn",
          spells = { 25292 }
        },
        {
          ["do"] = "learn",
          spells = { 10333 }
        },
        {
          ["do"] = "learn",
          spells = { 10318 }
        },
        {
          ["do"] = "learn",
          spells = { 20773 }
        },
        {
          ["do"] = "learn",
          spells = { 20920 }
        },
        {
          ["do"] = "learn",
          spells = { 20349 }
        },
        {
          ["do"] = "info",
          note = { de = "Episches Streitross: lange Klassenquestreihe bei Lord Grayson Shadowbreaker in der Kathedrale von Sturmwind. Unterwegs zahlst du insgesamt 350 Gold und bringst Material mit. Die letzte Quest „Judgment and Redemption“ spielt in Scholomance und gibt dir seit dem Hotfix vom 25. Nov auch die Reitfertigkeit „Geübtes Reiten“ (Quest- und NPC-Namen zu prüfen).", en = "Epic charger: a long class quest chain from Lord Grayson Shadowbreaker in the cathedral of Stormwind City. Along the way you pay 350 gold in total and bring materials. The final quest “Judgment and Redemption” takes place in Scholomance and, since the hotfix of 25 Nov, also grants Journeyman Riding.", fr = "Destrier épique : longue suite de quêtes de classe auprès de Lord Grayson Shadowbreaker, dans la cathédrale de Hurlevent. En chemin, vous payez 350 pièces d’or au total et apportez des composants. La dernière quête « Judgment and Redemption » se déroule à Scholomance et, depuis le correctif du 25 nov., apprend aussi la compétence « Compagnon cavalier » (noms de quête et de PNJ à vérifier).", es = "Destrero épico: larga cadena de misiones de clase con Lord Grayson Shadowbreaker en la catedral de Ciudad de Ventormenta. Por el camino pagas 350 de oro en total y aportas materiales. La última misión «Judgment and Redemption» transcurre en Scholomance y, desde la corrección del 25 de nov., también otorga la habilidad «Oficial jinete» (nombres de misión y PNJ por comprobar).", pt = "Corcel épico: longa sequência de missões de classe com Lord Grayson Shadowbreaker na catedral de Ventobravo. No caminho você paga 350 de ouro no total e leva materiais. A última missão, “Judgment and Redemption”, acontece em Scolomântia e, desde a correção de 25 nov., também concede a perícia “Profissional de Montaria” (nomes de missão e PNJ a verificar).", ru = "Эпический скакун: длинная цепочка классовых заданий у Lord Grayson Shadowbreaker в соборе «Штормград». По пути вы платите всего 350 золотых и приносите материалы. Последнее задание «Judgment and Redemption» проходит в «Некроситет» и после исправления от 25 ноября дает и навык «Верховая езда (подмастерье)» (названия заданий и имена требуют проверки)." },
          races = { "HUMAN", "DWARF" }
        },
        {
          ["do"] = "info",
          note = { de = "Episches Streitross der Verlassenen: lange Klassenquestreihe bei Danitha Morr in der Bandarionfestung. Unterwegs zahlst du zweimal 150 Gold und bringst Material mit. Die letzte Quest „Justice and Retribution“ gibt dir seit dem Hotfix vom 25. Nov auch die Reitfertigkeit „Geübtes Reiten“. Ob die Reihe wie bei der Allianz in Scholomance endet, ist noch nicht belegt (zu prüfen), ebenso der Questname.", en = "Forsaken epic charger: a long class quest chain from Danitha Morr at Bandarion Keep. Along the way you pay 150 gold twice and bring materials. Since the hotfix of 25 Nov its final quest “Justice and Retribution” also grants Journeyman Riding. Whether the chain ends in Scholomance like the Alliance one is not confirmed yet (to verify).", fr = "Destrier épique réprouvé : longue suite de quêtes de classe auprès de Danitha Morr à la forteresse de Bandarion. En chemin, vous payez deux fois 150 pièces d’or et apportez des composants. Depuis le correctif du 25 nov., sa dernière quête « Justice and Retribution » apprend aussi la compétence « Compagnon cavalier ». Qu’elle se termine à Scholomance comme pour l’Alliance n’est pas encore confirmé (à vérifier), pas plus que le nom de la quête.", es = "Destrero épico renegado: larga cadena de misiones de clase con Danitha Morr en el Castillo Bandarion. Por el camino pagas dos veces 150 de oro y aportas materiales. Desde la corrección del 25 de nov., su última misión «Justice and Retribution» también otorga la habilidad «Oficial jinete». Que termine en Scholomance como la de la Alianza aún no está confirmado (por comprobar), igual que los nombres.", pt = "Corcel épico renegado: longa sequência de missões de classe com Danitha Morr na Bastilha de Bandarion. No caminho você paga duas vezes 150 de ouro e leva materiais. Desde a correção de 25 nov., a última missão, “Justice and Retribution”, também concede a perícia “Profissional de Montaria”. Se termina em Scolomântia como a da Aliança ainda não está confirmado (a verificar), assim como os nomes.", ru = "Эпический скакун Отрекшихся: длинная цепочка классовых заданий у Danitha Morr в Крепости Бандариона. По пути вы дважды платите 150 золотых и приносите материалы. После исправления от 25 ноября последнее задание «Justice and Retribution» дает и навык «Верховая езда (подмастерье)». Завершается ли цепочка, как у Альянса, в «Некроситет», пока не подтверждено (требует проверки), как и названия." },
          races = { "UNDEAD" }
        }
      }
    }
  },
  macros = {
    {
      key = "M01",
      level = 6,
      name = { de = "Angriff", en = "Attack", fr = "Attaque", es = "Ataque", pt = "Ataque", ru = "Атака" },
      body = "#showtooltip\n/startattack\n/cast {spell:679}",
      icon = 626003,
      note = { de = "Startet den Nahkampfangriff und setzt Heiliger Stoß ein, sobald er bereit ist (10 Sek. Abklingzeit).", en = "Starts auto attack and uses Holy Strike whenever it is ready (10 sec cooldown).", fr = "Lance l’attaque automatique et utilise Frappe sacrée dès qu’elle est prête (10 s de recharge).", es = "Inicia el ataque automático y usa Golpe Sagrado en cuanto está listo (10 s de reutilización).", pt = "Inicia o ataque automático e usa Golpe Sagrado assim que estiver pronto (10 s de recarga).", ru = "Начинает автоатаку и применяет «Священный удар», как только он готов (10 сек. восстановления)." }
    },
    {
      key = "M02",
      level = 33,
      name = { de = "Buße+Urteil", en = "Repent+Judge", fr = "Repentir+Jug", es = "Arrep+Sent", pt = "Contr+Julg", ru = "Пок+Суд" },
      body = "#showtooltip {spell:20066}\n/cast {spell:20066}\n/cast {spell:20271}",
      icon = 135942,
      note = { de = "Buße und sofort Richturteil hinterher: Richturteil liegt nicht auf der globalen Abklingzeit, und mit Siegel des Befehls trifft es das kampfunfähige Ziel doppelt.", en = "Repentance followed at once by Judgement: Judgement is off the global cooldown, and with Seal of Command it hits the incapacitated target twice as hard.", fr = "Repentir suivi aussitôt de Jugement : Jugement ne déclenche pas le temps de recharge global et, avec Sceau d'autorité, frappe la cible neutralisée deux fois plus fort.", es = "Arrepentimiento seguido al instante de Sentencia: Sentencia no activa el tiempo de reutilización global y, con Sello de orden, golpea el doble al objetivo incapacitado.", pt = "Contrição seguido na hora de Julgamento: Julgamento fica fora da recarga global e, com Selo de Comando, acerta o alvo incapacitado com o dobro de força.", ru = "«Покаяние», а сразу за ним «Правосудие»: «Правосудие» не запускает общее восстановление и с «Печать повиновения» бьет выведенную из строя цель вдвое сильнее." }
    },
    {
      key = "M03",
      level = 34,
      name = { de = "Gottesschild", en = "Divine Shield", fr = "Bouclier div", es = "Escudo div", pt = "Escudo Div", ru = "Бож.щит" },
      body = "#showtooltip\n/cancelaura {spell:642}\n/cast {spell:642}",
      icon = 135896,
      note = { de = "Erster Druck: Gottesschild. Zweiter Druck: Schild abbrechen, denn solange er wirkt, machst du 50 % weniger Schaden.", en = "First press: Divine Shield. Second press: cancel the shield, because you deal 50% less damage while it is up.", fr = "Premier appui : Bouclier divin. Second appui : annule le bouclier, car vous infligez 50 % de dégâts en moins tant qu’il est actif.", es = "Primera pulsación: Escudo divino. Segunda: cancela el escudo, porque mientras dura infliges un 50 % menos de daño.", pt = "Primeiro toque: Escudo Divino. Segundo toque: cancela o escudo, pois enquanto ativo você causa 50% menos dano.", ru = "Первое нажатие: «Божественный щит». Второе: снимает щит, ведь пока он действует, вы наносите на 50% меньше урона." }
    }
  },
  tips = {
    {
      level = 1,
      text = { de = "Halte immer eine Aura und einen Segen aktiv. Vor jedem Kampf Siegel der Rechtschaffenheit, dann angreifen; Heiliges Licht heilt dich zwischen den Kämpfen.", en = "Always keep an aura and a blessing active. Cast Seal of Righteousness before every fight, then attack; Holy Light heals you between fights.", fr = "Gardez toujours une aura et une bénédiction actives. Lancez Sceau de piété avant chaque combat, puis attaquez ; Lumière sacrée vous soigne entre les combats.", es = "Mantén siempre activas un aura y una bendición. Lanza Sello de rectitud antes de cada combate y luego ataca; Luz Sagrada te cura entre combates.", pt = "Mantenha sempre uma aura e uma bênção ativas. Use Selo da Retidão antes de cada luta e ataque; Luz Sagrada cura você entre as lutas.", ru = "Всегда держите ауру и благословение. Перед каждым боем — «Печать праведности», затем атака; «Свет небес» лечит вас между боями." }
    },
    {
      level = 4,
      text = { de = "Richturteil verbraucht in Forever dein Siegel nicht mehr: 10 Meter Reichweite, 10 Sek. Abklingzeit. Setze es schon beim Heranlaufen ein und dann immer, wenn es bereit ist.", en = "In Forever Judgement no longer uses up your seal: 10 yard range, 10 sec cooldown. Use it while you close in, then whenever it is ready.", fr = "Dans Forever, Jugement ne consomme plus votre sceau : portée de 10 m, recharge de 10 s. Lancez-le en approchant, puis dès qu’il est prêt.", es = "En Forever, Sentencia ya no consume tu sello: 10 m de alcance, 10 s de reutilización. Úsala al acercarte y luego cada vez que esté lista.", pt = "No Forever, Julgamento não consome mais o seu selo: 10 m de alcance, 10 s de recarga. Use ao se aproximar e depois sempre que estiver pronto.", ru = "В Forever «Правосудие» больше не расходует печать: дальность 10 м, восстановление 10 сек. Применяйте при сближении и затем по готовности." }
    },
    {
      level = 6,
      text = { de = "Heiliger Stoß ist dein Kernangriff: Waffenschaden plus Heiligschaden, 10 Sek. Abklingzeit. Makro M01 startet zugleich den Nahkampf.", en = "Holy Strike is your core attack: weapon damage plus Holy damage, 10 sec cooldown. Macro M01 also starts melee.", fr = "Frappe sacrée est votre attaque principale : dégâts de l’arme plus dégâts du Sacré, 10 s de recharge. La macro M01 lance aussi la mêlée.", es = "Golpe Sagrado es tu ataque principal: daño de arma más daño Sagrado, 10 s de reutilización. La macro M01 también inicia el cuerpo a cuerpo.", pt = "Golpe Sagrado é seu ataque principal: dano da arma mais dano Sagrado, 10 s de recarga. O macro M01 também inicia o corpo a corpo.", ru = "«Священный удар» — основная атака: урон оружия плюс урон от магии Света, восстановление 10 сек. Макрос M01 заодно начинает ближний бой." }
    },
    {
      level = 6,
      text = { de = "Gegen zähe Gegner: erst Siegel des Kreuzfahrers und Richturteil für die Schwächung, dann zurück zu deinem Schadenssiegel.", en = "Against tough enemies: first Seal of the Crusader and Judgement for the debuff, then switch back to your damage seal.", fr = "Contre les ennemis coriaces : d’abord Sceau du Croisé et Jugement pour l’affaiblissement, puis revenez à votre sceau de dégâts.", es = "Contra enemigos duros: primero Sello del Cruzado y Sentencia para el perjuicio; luego vuelve a tu sello de daño.", pt = "Contra inimigos resistentes: primeiro Selo do Cruzado e Julgamento para a penalidade, depois volte ao seu selo de dano.", ru = "Против крепких врагов: сначала «Печать воина Cвета» и «Правосудие» ради ослабления, затем обратно на печать урона." }
    },
    {
      level = 8,
      text = { de = "Hammer der Gerechtigkeit betäubt: unterbricht so auch Zauber, denn Paladine haben keinen eigenen Unterbrecher.", en = "Hammer of Justice stuns, which also stops casts, since Paladins have no real interrupt.", fr = "Marteau de la justice étourdit et arrête ainsi les incantations, car le paladin n’a pas de vraie interruption.", es = "Martillo de justicia aturde y así también corta lanzamientos, ya que el paladín no tiene interrupción propia.", pt = "Martelo da Justiça atordoa e assim também corta conjurações, pois paladinos não têm interrupção própria.", ru = "«Молот правосудия» оглушает и так сбивает заклинания: своего прерывания у паладина нет." }
    },
    {
      level = 10,
      text = { de = "Erster Talentpunkt in Abwehr. Handauflegung hat in Forever nur 20 Min. Abklingzeit: nutze es, statt zu sterben.", en = "First talent point into Deflection. In Forever Lay on Hands has only a 20 min cooldown: use it instead of dying.", fr = "Premier point de talent dans Déviation. Dans Forever, Imposition des mains n’a que 20 min de recharge : utilisez-la plutôt que de mourir.", es = "Primer punto de talento en Desvío. En Forever, Imposición de manos solo tiene 20 min de reutilización: úsala antes que morir.", pt = "Primeiro ponto de talento em Deflexão. No Forever, Impor as Mãos tem só 20 min de recarga: use em vez de morrer.", ru = "Первое очко таланта в «Отражение». В Forever у «Возложение рук» всего 20 мин. восстановления: применяйте вместо смерти." }
    },
    {
      level = 12,
      text = { de = "Hol dir die Klassenquest für Erlösung: ohne sie kannst du keine Spieler wiederbeleben.", en = "Do the class quest for Redemption: without it you cannot resurrect players.", fr = "Faites la quête de classe pour Rédemption : sans elle, vous ne pouvez pas ressusciter les joueurs.", es = "Haz la misión de clase de Redención: sin ella no puedes resucitar a jugadores.", pt = "Faça a missão de classe de Redenção: sem ela você não ressuscita jogadores.", ru = "Выполните классовое задание на «Искупление»: без него вы не сможете воскрешать игроков." }
    },
    {
      level = 20,
      text = { de = "Segen der Könige und Weihe sind jetzt Lehrerzauber. Nimm Segen der Könige als Dauersegen. Weihe trifft die ersten 4 Gegner voll, kostet aber viel Mana: nur gegen Gruppen oder bei vollem Mana.", en = "Blessing of Kings and Consecration are trainer spells now. Use Blessing of Kings as your standing blessing. Consecration hits the first 4 enemies in full but costs a lot of Mana: use it against groups or at full Mana.", fr = "Bénédiction des rois et Consécration s’apprennent désormais chez le maître. Gardez Bénédiction des rois en permanence. Consécration touche pleinement les 4 premiers ennemis mais coûte cher : contre les groupes ou avec le mana plein.", es = "Bendición de los Reyes y Consagración ya se aprenden con el instructor. Usa Bendición de los Reyes como bendición fija. Consagración golpea de lleno a los 4 primeros enemigos pero cuesta mucho maná: contra grupos o con el maná lleno.", pt = "Bênção dos Reis e Consagração agora vêm do instrutor. Use Bênção dos Reis como bênção fixa. Consagração atinge em cheio os 4 primeiros inimigos, mas custa muita mana: contra grupos ou com mana cheia.", ru = "«Благословение королей» и «Освящение» теперь у учителя. Держите «Благословение королей» постоянно. «Освящение» в полную силу бьет первых 4 врагов, но дорого стоит: против групп или при полной мане." }
    },
    {
      level = 20,
      text = { de = "Exorzismus nur gegen Untote und Dämonen, dann aber stark und auf Distanz zum Anlocken.", en = "Exorcism works only on Undead and Demons, but there it is strong and good for pulling from range.", fr = "Exorcisme ne fonctionne que sur les morts-vivants et les démons, mais il est alors puissant et utile pour attirer à distance.", es = "Exorcismo solo funciona contra no-muertos y demonios, pero ahí es fuerte y sirve para atraer a distancia.", pt = "Exorcismo só funciona contra mortos-vivos e demônios, mas aí é forte e bom para puxar à distância.", ru = "«Экзорцизм» действует только на нежить и демонов, зато сильно и годится для пула издалека." }
    },
    {
      level = 22,
      text = { de = "Siegel des Befehls ist ab jetzt dein Siegel mit einer langsamen Zweihandwaffe. Mit sehr schneller Waffe oder viel Zaubermacht bleibt Siegel der Rechtschaffenheit die bessere Wahl.", en = "Seal of Command is now your seal with a slow two-handed weapon. With a very fast weapon or lots of Spell Power, Seal of Righteousness stays the better choice.", fr = "Sceau d'autorité devient votre sceau avec une arme à deux mains lente. Avec une arme très rapide ou beaucoup de puissance des sorts, Sceau de piété reste meilleur.", es = "Sello de orden es ahora tu sello con un arma lenta de dos manos. Con un arma muy rápida o mucho poder con hechizos, Sello de rectitud sigue siendo mejor.", pt = "Selo de Comando agora é seu selo com arma lenta de duas mãos. Com arma muito rápida ou muito Poder mágico, Selo da Retidão continua melhor.", ru = "Теперь с медленным двуручным оружием ваша печать — «Печать повиновения». С очень быстрым оружием или большой силой заклинаний лучше «Печать праведности»." }
    },
    {
      level = 30,
      text = { de = "Rache belohnt Krits: halte die Stapel mit Heiliger Stoß und Richturteil auf Abklingzeit am Leben.", en = "Vengeance rewards crits: keep the stacks going by using Holy Strike and Judgement on cooldown.", fr = "Vengeance récompense les critiques : entretenez les cumuls avec Frappe sacrée et Jugement dès qu’ils sont prêts.", es = "Venganza premia los críticos: mantén las acumulaciones con Golpe Sagrado y Sentencia en cuanto estén listos.", pt = "Vingança recompensa críticos: mantenha os acúmulos usando Golpe Sagrado e Julgamento sempre que prontos.", ru = "«Отмщение» вознаграждает криты: поддерживайте стаки «Священный удар» и «Правосудие» по готовности." }
    },
    {
      level = 33,
      text = { de = "Buße ist deine Kontrolle gegen einen zweiten Humanoiden. Mit Makro M02 kommt das verstärkte Richturteil sofort hinterher.", en = "Repentance is your control against a second Humanoid. With macro M02 the boosted Judgement follows at once.", fr = "Repentir contrôle un second humanoïde. Avec la macro M02, le Jugement renforcé suit aussitôt.", es = "Arrepentimiento es tu control contra un segundo humanoide. Con la macro M02, la Sentencia reforzada llega al instante.", pt = "Contrição é seu controle contra um segundo humanoide. Com o macro M02, o Julgamento reforçado vem na hora.", ru = "«Покаяние» — контроль второго гуманоида. Макрос M02 сразу добавляет усиленное «Правосудие»." }
    },
    {
      level = 34,
      text = { de = "Gottesschild schützt dich 10 Sek. vor allem Schaden, halbiert aber deinen eigenen: Makro M03 bricht ihn mit dem zweiten Druck ab. Danach kannst du eine Minute lang weder Gottesschild noch Göttlicher Schutz erneut wirken.", en = "Divine Shield protects you from all damage for 10 sec but halves your own: macro M03 cancels it with a second press. Afterwards you cannot cast Divine Shield or Divine Protection again for a minute.", fr = "Bouclier divin vous protège de tous les dégâts pendant 10 s mais réduit les vôtres de moitié : la macro M03 l’annule au second appui. Ensuite, impossible de relancer Bouclier divin ou Protection divine pendant une minute.", es = "Escudo divino te protege de todo daño durante 10 s, pero reduce el tuyo a la mitad: la macro M03 lo cancela con la segunda pulsación. Después no puedes volver a usar Escudo divino ni Protección divina durante un minuto.", pt = "Escudo Divino protege você de todo dano por 10 s, mas corta o seu pela metade: o macro M03 o cancela no segundo toque. Depois, você não pode usar Escudo Divino nem Proteção Divina de novo por um minuto.", ru = "«Божественный щит» на 10 сек. защищает от любого урона, но вдвое снижает ваш: макрос M03 снимает его вторым нажатием. После этого минуту нельзя снова применить «Божественный щит» или «Божественная защита»." }
    },
    {
      level = 39,
      text = { de = "Champion des Lichts ist voll: Intelligenz zählt jetzt als Zauberschaden, und Hammer des Zorns wird ab 44 zum Spontanzauber.", en = "Champion of the Light is complete: Intellect now counts as spell damage, and from 44 Hammer of Wrath is instant.", fr = "Champion de la lumière est complet : l’Intelligence compte désormais en dégâts des sorts, et dès 44 Marteau de courroux est instantané.", es = "Campeón de la Luz está completo: la Inteligencia cuenta ya como daño con hechizos y desde el 44 Martillo de cólera es instantáneo.", pt = "Campeão da Luz está completo: Intelecto agora conta como dano mágico e, a partir do 44, Martelo da Ira é instantâneo.", ru = "«Воитель Света» изучен полностью: интеллект теперь дает урон от заклинаний, а с 44-го «Молот гнева» мгновенный." }
    },
    {
      level = 40,
      text = { de = "Entfesselter Zorn: Kämpfe mit Siegel des Befehls, wechsle nach 3 gespeicherten Kopien kurz auf Siegel der Rechtschaffenheit und dann zurück. Ab 40 gibt es auch die zweite Talentverteilung beim Lehrer in der Hauptstadt.", en = "Unsealed Wrath: fight with Seal of Command, switch briefly to Seal of Righteousness after 3 stored copies, then back. From 40 a second talent spec is also available at the trainer in your capital.", fr = "Courroux descellé : combattez avec Sceau d'autorité, passez brièvement à Sceau de piété après 3 copies stockées, puis revenez. Dès 40, une seconde spécialisation est aussi disponible chez le maître de la capitale.", es = "Cólera desellada: lucha con Sello de orden, cambia un momento a Sello de rectitud tras 3 copias guardadas y luego vuelve. Desde el 40 también tienes una segunda especialización con el instructor de tu capital.", pt = "Ira Desatada: lute com Selo de Comando, troque por um momento para Selo da Retidão após 3 cópias guardadas e depois volte. A partir do 40 há também uma segunda especialização no instrutor da capital.", ru = "«Освобожденный гнев»: бейтесь с «Печать повиновения», после 3 сохраненных копий ненадолго ставьте «Печать праведности» и обратно. С 40-го у учителя в столице доступна и вторая специализация." }
    },
    {
      level = 44,
      text = { de = "Hammer des Zorns nur gegen Ziele unter 20 % Gesundheit: dein Finisher, gerade gegen fliehende Gegner.", en = "Hammer of Wrath works only on targets below 20% health: your finisher, especially against fleeing enemies.", fr = "Marteau de courroux ne fonctionne que sous 20 % de vie : votre coup de grâce, surtout contre les fuyards.", es = "Martillo de cólera solo funciona con objetivos por debajo del 20 % de salud: tu remate, sobre todo contra los que huyen.", pt = "Martelo da Ira só funciona em alvos abaixo de 20% de vida: sua finalização, sobretudo contra quem foge.", ru = "«Молот гнева» — только по целям ниже 20% здоровья: ваше добивание, особенно против убегающих." }
    },
    {
      level = 50,
      text = { de = "Heiliger Zorn trifft alle Untoten und Dämonen im Umkreis von 20 Metern und betäubt sie 2 Sek.: stark in Gebieten voller Untoter.", en = "Holy Wrath hits all Undead and Demons within 20 yards and stuns them for 2 sec: strong in zones full of Undead.", fr = "Colère divine frappe tous les morts-vivants et démons à 20 m et les étourdit 2 s : puissant dans les zones pleines de morts-vivants.", es = "Cólera sagrada golpea a todos los no-muertos y demonios a 20 m y los aturde 2 s: fuerte en zonas llenas de no-muertos.", pt = "Ira Sagrada atinge todos os mortos-vivos e demônios a 20 m e os atordoa por 2 s: forte em zonas cheias de mortos-vivos.", ru = "«Гнев небес» бьет всю нежить и демонов в радиусе 20 м и оглушает на 2 сек.: силен в зонах, полных нежити." }
    },
    {
      level = 58,
      text = { de = "Bereite den Schlachtzug vor: Die Zugangsquest für Onyxias Hort führt durch Blackrocktiefen und Blackrockspitze. Beginn für die Allianz in Brennende Steppe, für die Horde in Ödland.", en = "Prepare for raiding: the attunement for Onyxia's Lair leads through Blackrock Depths and Blackrock Spire. Alliance starts in Burning Steppes, Horde in Badlands.", fr = "Préparez le raid : l’accès à Repaire d'Onyxia passe par Profondeurs de Rochenoire et Pic Rochenoire. L’Alliance commence dans Steppes ardentes, la Horde dans Terres ingrates (Badlands).", es = "Prepárate para las bandas: el acceso a Guarida de Onyxia pasa por Profundidades de Roca Negra y Cumbre de Roca Negra. La Alianza empieza en Las Estepas Ardientes, la Horda en Tierras Inhóspitas.", pt = "Prepare-se para raides: a sintonização de Covil de Onyxia passa por Abismo Rocha Negra e Pico da Rocha Negra. A Aliança começa em Estepes Ardentes, a Horda em Ermos.", ru = "Готовьтесь к рейдам: допуск в «Логово Ониксии» ведет через «Глубины Черной горы» и «Вершина Черной горы». Альянс начинает в «Пылающие степи», Орда — в «Бесплодные земли»." }
    },
    {
      level = 59,
      text = { de = "Sammle Trefferchance: gegen Schlachtzugsbosse brauchst du 8 % im Nahkampf. Dafür sind Präzision und gute Dungeonausrüstung da.", en = "Collect hit chance: you need 8% melee hit against raid bosses. Precision and good dungeon gear get you there.", fr = "Accumulez des chances de toucher : il faut 8 % en mêlée contre les boss de raid. Précision et un bon équipement de donjon y mènent.", es = "Acumula probabilidad de golpe: necesitas un 8 % cuerpo a cuerpo contra jefes de banda. Precisión y buen equipo de mazmorra te llevan ahí.", pt = "Junte chance de acerto: você precisa de 8% corpo a corpo contra chefes de raide. Precisão e bom equipamento de masmorra levam você lá.", ru = "Набирайте меткость: против рейдовых боссов нужно 8% в ближнем бою. Этого помогут достичь «Точность» и хорошие вещи из подземелий." }
    },
    {
      level = 60,
      text = { de = "Mit 60: Notizen „Endgame“ lesen. Für Schlachtzüge beim Lehrer umskillen; mit der zweiten Talentverteilung kannst du Vergeltung und Heilig parallel halten.", en = "At 60: read the “Endgame” notes. Respec at the trainer for raids; with the second talent spec you can keep Retribution and Holy side by side.", fr = "Au niveau 60 : lisez les notes « Endgame ». Redistribuez vos talents chez le maître pour les raids ; avec la seconde spécialisation, gardez Vindicte et Sacré en parallèle.", es = "A nivel 60: lee las notas «Endgame». Reasigna talentos con el instructor para las bandas; con la segunda especialización puedes tener Reprensión y Sagrado a la vez.", pt = "No 60: leia as notas “Endgame”. Redistribua talentos no instrutor para raides; com a segunda especialização você mantém Retribuição e Sagrado lado a lado.", ru = "На 60-м: прочитайте заметки «Endgame». Перераспределите таланты у учителя для рейдов; со второй специализацией можно держать «Воздаяние» и «Свет» одновременно." }
    }
  },
  notes = {
    {
      title = { de = "Siegel", en = "Seals", fr = "Sceaux", es = "Sellos", pt = "Selos", ru = "Печати" },
      text = { de = "Siegel der Rechtschaffenheit: Heiligschaden pro Schlag, gut mit schneller Waffe und viel Zaubermacht. Siegel des Befehls: gelegentliche große Treffer, besser mit langsamer Waffe. Siegel des Kreuzfahrers: vor allem für seine Schwächung per Richturteil. Siegel des Furors: Tank-Siegel. Siegel des Lichts und Siegel der Weisheit: Gesundheit oder Mana pro Treffer in langen Kämpfen. Siegel der Gerechtigkeit: Betäubungschance, eher PvP. Pro Paladin wirkt nur eine Richturteil-Schwächung auf einem Ziel.", en = "Seal of Righteousness: Holy damage per swing, good with a fast weapon and lots of Spell Power. Seal of Command: occasional big hits, better with a slow weapon. Seal of the Crusader: mainly for the debuff its Judgement applies. Seal of Fury: tank seal. Seal of Light and Seal of Wisdom: health or Mana per hit in long fights. Seal of Justice: stun chance, mostly PvP. Each Paladin can keep only one Judgement debuff on a target.", fr = "Sceau de piété : dégâts du Sacré à chaque coup, bon avec une arme rapide et beaucoup de puissance des sorts. Sceau d'autorité : gros coups occasionnels, mieux avec une arme lente. Sceau du Croisé : surtout pour l’affaiblissement de son Jugement. Sceau de fureur : sceau de tank. Sceau de lumière et Sceau de sagesse : vie ou mana par coup dans les longs combats. Sceau de justice : chance d’étourdir, plutôt JcJ. Chaque paladin ne maintient qu’un affaiblissement de Jugement par cible.", es = "Sello de rectitud: daño Sagrado por golpe, bueno con arma rápida y mucho poder con hechizos. Sello de orden: golpes grandes ocasionales, mejor con arma lenta. Sello del Cruzado: sobre todo por el perjuicio de su Sentencia. Sello de furia: sello de tanque. Sello de luz y Sello de sabiduría: salud o maná por golpe en combates largos. Sello de justicia: prob. de aturdir, más bien JcJ. Cada paladín solo mantiene un perjuicio de Sentencia por objetivo.", pt = "Selo da Retidão: dano Sagrado por golpe, bom com arma rápida e muito Poder mágico. Selo de Comando: golpes grandes ocasionais, melhor com arma lenta. Selo do Cruzado: sobretudo pela penalidade do seu Julgamento. Selo da Fúria: selo de tanque. Selo da Luz e Selo da Sabedoria: vida ou mana por golpe em lutas longas. Selo da Justiça: chance de atordoar, mais JxJ. Cada paladino mantém só uma penalidade de Julgamento por alvo.", ru = "«Печать праведности»: урон от магии Света за удар, хороша с быстрым оружием и большой силой заклинаний. «Печать повиновения»: редкие сильные удары, лучше с медленным оружием. «Печать воина Cвета»: в основном ради ослабления от «Правосудие». «Печать ярости»: печать танка. «Печать Света» и «Печать мудрости»: здоровье или мана за удар в долгих боях. «Печать справедливости»: шанс оглушить, скорее PvP. Каждый паладин держит на цели только одно ослабление Правосудия." }
    },
    {
      title = { de = "Ausrüstung und Berufe", en = "Gear and professions", fr = "Équipement et métiers", es = "Equipo y profesiones", pt = "Equipamento e profissões", ru = "Снаряжение и профессии" },
      text = { de = "Die Klassen-Waffenquest ab 20 bringt eine langsame Zweihandwaffe, die lange trägt. Danach Waffen aus Dungeons und Quests, stets die langsamere bei ähnlichem Schaden. Bergbau und Schmiedekunst liefern Rüstung und Waffen für alle drei Talentbäume; Kochen gibt Essen mit Erfahrungsbonus.", en = "The class weapon quest from 20 gives a slow two-handed weapon that lasts a long time. After that, weapons from dungeons and quests, always the slower one at similar damage. Mining and Blacksmithing provide armor and weapons for all three trees; Cooking gives food with an experience bonus.", fr = "La quête d’arme de classe dès 20 donne une arme à deux mains lente qui dure longtemps. Ensuite, armes de donjons et de quêtes, toujours la plus lente à dégâts égaux. Minage et forge fournissent armures et armes pour les trois arbres ; la cuisine donne des plats avec bonus d’expérience.", es = "La misión de arma de clase desde el 20 da un arma lenta de dos manos que dura mucho. Luego, armas de mazmorras y misiones, siempre la más lenta a daño similar. Minería y herrería dan armaduras y armas para los tres árboles; la cocina da comida con bonificación de experiencia.", pt = "A missão de arma de classe a partir do 20 dá uma arma lenta de duas mãos que dura muito. Depois, armas de masmorras e missões, sempre a mais lenta com dano parecido. Mineração e ferraria fornecem armaduras e armas para as três árvores; culinária dá comida com bônus de experiência.", ru = "Классовое задание на оружие с 20-го дает медленное двуручное оружие надолго. Затем оружие из подземелий и заданий, при равном уроне всегда более медленное. Горное дело и кузнечное дело дают броню и оружие для всех трех веток; кулинария — еду с бонусом к опыту." }
    },
    {
      title = { de = "Segen und Auren", en = "Blessings and auras", fr = "Bénédictions et auras", es = "Bendiciones y auras", pt = "Bênçãos e auras", ru = "Благословения и ауры" },
      text = { de = "Segen halten in Forever eine Stunde. Allein: Segen der Macht bis 20, dann Segen der Könige. Nach Segen des Schutzes oder Segen der Freiheit den Dauersegen neu setzen, denn pro Paladin wirkt nur ein Segen auf einem Spieler. Aura allein: Aura der Hingabe; in Gruppen spricht man Auren ab, weil sie nicht stapeln.", en = "Blessings last one hour in Forever. Solo: Blessing of Might until 20, then Blessing of Kings. Recast your standing blessing after Blessing of Protection or Blessing of Freedom, since only one blessing per Paladin works on a player. Solo aura: Devotion Aura; in groups agree on auras, because they don’t stack.", fr = "Dans Forever, les bénédictions durent une heure. En solo : Bénédiction de puissance jusqu’à 20, puis Bénédiction des rois. Relancez votre bénédiction après Bénédiction de protection ou Bénédiction de liberté, car une seule bénédiction par paladin agit sur un joueur. Aura en solo : Aura de dévotion ; en groupe, répartissez les auras, elles ne se cumulent pas.", es = "En Forever las bendiciones duran una hora. En solitario: Bendición del poderío hasta el 20, luego Bendición de los Reyes. Vuelve a ponerla tras Bendición de Protección o Bendición de Libertad, porque cada paladín solo mantiene una bendición por jugador. Aura en solitario: Aura de devoción; en grupo, repartid las auras, ya que no se acumulan.", pt = "No Forever, bênçãos duram uma hora. Sozinho: Bênção do Poder até o 20, depois Bênção dos Reis. Reaplique após Bênção de Proteção ou Bênção da Liberdade, pois cada paladino mantém só uma bênção por jogador. Aura sozinho: Aura de Devoção; em grupo, combinem as auras, pois elas não acumulam.", ru = "В Forever благословения длятся час. В одиночку: «Благословение могущества» до 20-го, затем «Благословение королей». После «Благословение защиты» или «Благословение свободы» обновите основное, ведь от одного паладина на игроке действует только одно благословение. Аура в одиночку: «Аура благочестия»; в группе договаривайтесь об аурах, они не суммируются." }
    },
    {
      title = { de = "Was in Forever anders ist", en = "What is different in Forever", fr = "Ce qui change dans Forever", es = "Qué cambia en Forever", pt = "O que muda no Forever", ru = "Что нового в Forever" },
      text = { de = "Heiliger Stoß ab 6 und Siegel des Furors ab 10 sind neue Lehrerzauber, Weihe und Segen der Könige kommen ab 20 vom Lehrer. Richturteil verbraucht das Siegel nicht mehr und zählt seit einem Hotfix als Fernkampfangriff (Siegel des Befehls weiter als Nahkampf). Handauflegung hat 20 Min. Abklingzeit. Neu im Talentbaum: Entfesselter Zorn, Champion des Lichts, Heiliger Richter, Bollwerk des Templers, Lichtwacht, Eid des Lichts.", en = "Holy Strike at 6 and Seal of Fury at 10 are new trainer spells; Consecration and Blessing of Kings come from the trainer at 20. Judgement no longer consumes the seal and, since a hotfix, counts as a ranged attack (Seal of Command’s still counts as melee). Lay on Hands has a 20 min cooldown. New in the talent trees: Unsealed Wrath, Champion of the Light, Sacred Arbiter, Templar's Bulwark, Light's Vigil, Oath of Light.", fr = "Frappe sacrée au niveau 6 et Sceau de fureur au niveau 10 sont de nouveaux sorts de maître ; Consécration et Bénédiction des rois s’apprennent chez le maître dès 20. Jugement ne consomme plus le sceau et, depuis un correctif, compte comme attaque à distance (celui de Sceau d'autorité reste en mêlée). Imposition des mains a 20 min de recharge. Nouveaux talents : Courroux descellé, Champion de la lumière, Sentence sacrée, Rempart de templier, Vigile de Lumière, Serment de lumière.", es = "Golpe Sagrado al 6 y Sello de furia al 10 son hechizos nuevos del instructor; Consagración y Bendición de los Reyes se aprenden con el instructor desde el 20. Sentencia ya no consume el sello y, desde una corrección, cuenta como ataque a distancia (la de Sello de orden sigue siendo cuerpo a cuerpo). Imposición de manos tiene 20 min de reutilización. Talentos nuevos: Cólera desellada, Campeón de la Luz, Enjuiciador Sagrado, Baluarte de templario, Vigilia de la Luz, Juramento de luz.", pt = "Golpe Sagrado no 6 e Selo da Fúria no 10 são feitiços novos do instrutor; Consagração e Bênção dos Reis vêm do instrutor a partir do 20. Julgamento não consome mais o selo e, desde uma correção, conta como ataque à distância (o de Selo de Comando continua corpo a corpo). Impor as Mãos tem 20 min de recarga. Talentos novos: Ira Desatada, Campeão da Luz, Arbítrio Sagrado, Baluarte do Templário, Luz Zelosa, Juramento de Luz.", ru = "«Священный удар» с 6-го и «Печать ярости» с 10-го — новые заклинания учителя, «Освящение» и «Благословение королей» с 20-го у учителя. «Правосудие» больше не расходует печать и после исправления считается атакой дальнего боя (у «Печать повиновения» по-прежнему ближнего). У «Возложение рук» 20 мин. восстановления. Новые таланты: «Освобожденный гнев», «Воитель Света», «Священный вершитель», «Щит храмовника», «Дозор Света», «Клятва Света»." }
    },
    {
      title = { de = "Volk: Mensch", en = "Race: Human", fr = "Race : Humain", es = "Raza: Humano", pt = "Raça: Humano", ru = "Раса: Человек" },
      text = { de = "Gnadenlos gibt dauerhaft +1 % kritische Trefferchance, gut für Rache. Überlebenswille löst sofort jede Betäubung (3 Min.). Unbeugsamkeit gibt +10 % Willenskraft für mehr Manaregeneration, mit Andacht teils auch beim Zaubern. Wachsamkeit hilft gegen getarnte Gegner.", en = "Ruthless gives a permanent +1% critical strike chance, good for Vengeance. Will to Survive breaks any stun at once (3 min). The Human Spirit gives +10% Spirit for more Mana regeneration, partly while casting thanks to Reverence. Perception helps against stealthed enemies.", fr = "Impitoyabilité donne +1 % de chances de coup critique en permanence, utile pour Vengeance. Volonté de survie rompt aussitôt tout étourdissement (3 min). L'esprit humain donne +10 % d’Esprit pour plus de régénération de mana, en partie pendant l’incantation grâce à Révérence. Perception aide contre les ennemis camouflés.", es = "Crueldad da +1 % de prob. de crítico permanente, bueno para Venganza. Voluntad de supervivencia rompe al instante cualquier aturdimiento (3 min). El espíritu humano da +10 % de Espíritu para más regeneración de maná, en parte al lanzar gracias a Reverencia. Percepción ayuda contra enemigos en sigilo.", pt = "Impiedoso dá +1% de chance de crítico permanente, bom para Vingança. Desejo de Sobreviver quebra na hora qualquer atordoamento (3 min). O Espírito Humano dá +10% de Espírito para mais regeneração de mana, em parte ao conjurar graças a Reverência. Percepção ajuda contra inimigos furtivos.", ru = "«Беспощадность» навсегда дает +1% к шансу крит. удара, полезно для «Отмщение». «Воля к жизни» мгновенно снимает оглушение (3 мин.). «Человеческий дух» дает +10% к духу для восполнения маны, с «Благоговение» частично и при чтении заклинаний. «Внимательность» помогает против невидимых врагов." },
      races = { "HUMAN" }
    },
    {
      title = { de = "Volk: Zwerg", en = "Race: Dwarf", fr = "Race : Nain", es = "Raza: Enano", pt = "Raça: Anão", ru = "Раса: Дворф" },
      text = { de = "Präzision des Handwerkers gibt +1 % Trefferchance, ein Schritt zu den 8 % für Schlachtzüge. Steingestalt entfernt Blutung, Gift und Krankheit, macht dagegen immun und senkt körperlichen Schaden 8 Sek. um 10 % (3 Min.). Großwildjäger: +5 % Schaden gegen Wildtiere. Schatzsucher zeigt Schätze auf der Minikarte.", en = "Artisan's Precision gives +1% hit chance, a step toward the 8% for raids. Stoneform removes bleeds, poisons and diseases, makes you immune to them and cuts physical damage by 10% for 8 sec (3 min). Big Game Hunter: +5% damage against Beasts. Find Treasure shows treasure on the minimap.", fr = "Précision artisanale donne +1 % de chances de toucher, un pas vers les 8 % des raids. Forme de pierre retire saignements, poisons et maladies, vous en immunise et réduit les dégâts physiques de 10 % pendant 8 s (3 min). Chasseur de gros gibier : +5 % de dégâts contre les bêtes. Découverte de trésors montre les trésors sur la minicarte.", es = "Precisión de artesano da +1 % de prob. de golpe, un paso hacia el 8 % para bandas. Petraforma elimina sangrados, venenos y enfermedades, te hace inmune y reduce el daño físico un 10 % durante 8 s (3 min). Caza mayor: +5 % de daño contra bestias. Buscar tesoro muestra tesoros en el minimapa.", pt = "Precisão do Artífice dá +1% de chance de acerto, um passo rumo aos 8% de raide. Forma de Pedra remove sangramento, veneno e doença, deixa você imune e reduz o dano físico em 10% por 8 s (3 min). A Grande Caçada: +5% de dano contra feras. Localizar Tesouros mostra tesouros no minimapa.", ru = "«Точность мастера» дает +1% к меткости — шаг к 8% для рейдов. «Каменная форма» снимает кровотечения, яды и болезни, дает к ним невосприимчивость и на 8 сек. снижает физический урон на 10% (3 мин.). «Охотник на крупную дичь»: +5% урона по зверям. «Поиск сокровища» показывает сокровища на миникарте." },
      races = { "DWARF" }
    },
    {
      title = { de = "Volk: Untoter", en = "Race: Undead", fr = "Race : Mort-vivant", es = "Raza: No-muerto", pt = "Raça: Morto-vivo", ru = "Раса: Нежить" },
      text = { de = "Untote sind in Forever die einzigen Paladine der Horde; deine Klassenquests findest du in der Bandarionfestung in Tirisfal. Berührung des Grabes: Paladine haben 20 % Chance, mit Treffern bis zu 5 % ihrer Gesundheit zu entziehen (15 Sek. Abklingzeit). Kannibalismus an Leichen stellt Gesundheit und Mana her und spart Essen und Trinken. Wille der Verlassenen löst Furcht, Bezauberung und Schlaf.", en = "Undead are the only Horde Paladins in Forever; your class quests are at Bandarion Keep in Tirisfal Glades. Touch of the Grave: Paladins have a 20% chance to drain up to 5% of their health with hits (15 sec cooldown). Cannibalize on corpses restores health and Mana, saving food and drink. Will of the Forsaken breaks fear, charm and sleep.", fr = "Les morts-vivants sont les seuls paladins de la Horde dans Forever ; vos quêtes de classe sont à la forteresse de Bandarion, Clairières de Tirisfal. Toucher du tombeau : les paladins ont 20 % de chances de drainer jusqu’à 5 % de leur vie en frappant (15 s de recharge). Cannibalisme sur un cadavre rend vie et mana, et économise nourriture et boisson. Volonté des Réprouvés rompt peur, charme et sommeil.", es = "Los no-muertos son los únicos paladines de la Horda en Forever; tus misiones de clase están en el Castillo Bandarion, Claros de Tirisfal. Toque de la tumba: los paladines tienen un 20 % de prob. de drenar hasta un 5 % de su salud al golpear (15 s de reutilización). Canibalizar sobre cadáveres recupera salud y maná y ahorra comida y bebida. Voluntad de los Renegados rompe miedo, hechizo y sueño.", pt = "Mortos-vivos são os únicos paladinos da Horda no Forever; suas missões de classe ficam na Bastilha de Bandarion, Clareiras de Tirisfal. Toque do Túmulo: paladinos têm 20% de chance de drenar até 5% da vida com golpes (15 s de recarga). Canibalizar em cadáveres recupera vida e mana e poupa comida e bebida. Determinação dos Renegados quebra medo, encanto e sono.", ru = "Нежить — единственные паладины Орды в Forever; классовые задания — в Крепости Бандариона, «Тирисфальские леса». «Могильное касание»: у паладина 20% шанс похитить ударом до 5% здоровья (15 сек. восстановления). «Каннибализм» на трупах восполняет здоровье и ману, экономя еду и питье. «Воля Отрекшихся» снимает страх, подчинение и сон." },
      races = { "UNDEAD" }
    },
    {
      title = { de = "Endgame: Schlachtzüge in Forever", en = "Endgame: raids in Forever", fr = "Endgame : raids de Forever", es = "Endgame: bandas de Forever", pt = "Endgame: raides do Forever", ru = "Endgame: рейды Forever" },
      text = { de = "Ab dem 9. Dezember 2026 öffnen drei Schlachtzüge für Stufe 60: zwei neue am Hyjal für 10 und 20 Spieler und Onyxias Hort für 40. Für Onyxias Hort braucht jeder im Schlachtzug das Drachenfeueramulett im Inventar, und Feuerwiderstand ist Pflicht. Alle drei setzen wöchentlich zurück.", en = "From 9 December 2026 three raids open for level 60: two new ones on Mount Hyjal for 10 and 20 players, and Onyxia's Lair for 40. For Onyxia's Lair everyone in the raid needs the Drakefire Amulet in their bags, and fire resistance is a must. All three reset weekly.", fr = "À partir du 9 décembre 2026, trois raids ouvrent au niveau 60 : deux nouveaux sur Mont Hyjal pour 10 et 20 joueurs, et Repaire d'Onyxia pour 40. Pour Repaire d'Onyxia, chaque membre du raid doit avoir Amulette drakefeu dans ses sacs, et la résistance au feu est indispensable. Les trois sont réinitialisés chaque semaine.", es = "Desde el 9 de diciembre de 2026 abren tres bandas de nivel 60: dos nuevas en Monte Hyjal para 10 y 20 jugadores y Guarida de Onyxia para 40. Para Guarida de Onyxia, todos en la banda necesitan Amuleto Pirodraco en las bolsas y la resistencia al fuego es obligatoria. Las tres se reinician cada semana.", pt = "A partir de 9 de dezembro de 2026, três raides abrem para o nível 60: dois novos em Monte Hyjal para 10 e 20 jogadores e Covil de Onyxia para 40. Para Covil de Onyxia, todos no raide precisam de Amuleto da Chama Dracônica nas bolsas, e resistência a fogo é obrigatória. Os três reiniciam semanalmente.", ru = "С 9 декабря 2026 года для 60-го уровня открываются три рейда: два новых на «Гора Хиджал» на 10 и 20 игроков и «Логово Ониксии» на 40. Для «Логово Ониксии» каждому участнику нужен «Амулет Пламени дракона» в сумке, а сопротивление огню обязательно. Все три сбрасываются еженедельно." }
    },
    {
      title = { de = "Endgame: Rolle und Umskillen", en = "Endgame: role and respec", fr = "Endgame : rôle et respécialisation", es = "Endgame: rol y reasignación", pt = "Endgame: papel e redistribuição", ru = "Endgame: роль и смена талантов" },
      text = { de = "Im Schlachtzug kann der Paladin heilen (Heilig), tanken (Schutz) oder Schaden machen (Vergeltung). Blizzard nennt Heilig den stärksten Einzelziel-Heiler in Forever; Vergeltung bringt Schaden plus Gruppennutzen über Heiliger Richter. Deine Levelverteilung ist kein Raid-Build: Talente setzt du beim Lehrer in einer Hauptstadt zurück, und mit der zweiten Talentverteilung (ab 40) hältst du Vergeltung und Heilig gleichzeitig bereit.", en = "In a raid the Paladin can heal (Holy), tank (Protection) or deal damage (Retribution). Blizzard calls Holy the strongest single-target healer in Forever; Retribution brings damage plus group value through Sacred Arbiter. Your levelling build is not a raid build: reset talents at a trainer in a capital, and with the second talent spec (from 40) keep Retribution and Holy ready at the same time.", fr = "En raid, le paladin peut soigner (Sacré), tanker (Protection) ou infliger des dégâts (Vindicte). Blizzard présente Sacré comme le meilleur soigneur monocible de Forever ; Vindicte apporte des dégâts et un soutien via Sentence sacrée. Votre build de montée n’est pas un build de raid : réinitialisez vos talents chez un maître d’une capitale et, avec la seconde spécialisation (dès 40), gardez Vindicte et Sacré prêts.", es = "En banda, el paladín puede sanar (Sagrado), tanquear (Protección) o hacer daño (Reprensión). Blizzard presenta Sagrado como el mejor sanador de objetivo único de Forever; Reprensión aporta daño y apoyo con Enjuiciador Sagrado. Tu build de subida no es de banda: reinicia los talentos con un instructor de una capital y, con la segunda especialización (desde el 40), ten Reprensión y Sagrado listos a la vez.", pt = "No raide, o paladino pode curar (Sagrado), tanquear (Proteção) ou causar dano (Retribuição). A Blizzard chama Sagrado de melhor curador de alvo único do Forever; Retribuição traz dano e apoio via Arbítrio Sagrado. Seu build de nivelamento não é de raide: redefina talentos num instrutor da capital e, com a segunda especialização (a partir do 40), mantenha Retribuição e Sagrado prontos ao mesmo tempo.", ru = "В рейде паладин может лечить («Свет»), танковать («Защита») или наносить урон («Воздаяние»). Blizzard называет «Свет» сильнейшим лекарем одной цели в Forever; «Воздаяние» дает урон и пользу группе через «Священный вершитель». Билд для прокачки — не рейдовый: сбросьте таланты у учителя в столице, а со второй специализацией (с 40-го) держите «Воздаяние» и «Свет» наготове." }
    },
    {
      title = { de = "Endgame: Talente Vergeltung", en = "Endgame: Retribution talents", fr = "Endgame : talents Vindicte", es = "Endgame: talentos de Reprensión", pt = "Endgame: talentos de Retribuição", ru = "Endgame: таланты «Воздаяния»" },
      text = { de = "Beispiel 31/12/8 (Vergeltung/Heilig/Schutz, zu prüfen): Vergeltung mit Segnung 5, Verbessertes Richturteil 2, Überzeugung 3, Gesegnetes Richturteil 3, Siegel des Befehls, Streben nach Gerechtigkeit 2, Zweihandwaffen-Spezialisierung 3, Heiliger Richter, Rache 3, Buße, Rechtschaffene Schwächung 1, Champion des Lichts 5, Entfesselter Zorn. Heilig: Göttliche Stärke 5, Verbesserte Siegel 5, Heiliges Medium 2. Schutz: Göttliche Weisheit 5, Präzision 3. Gegenüber dem Levelbuild: Abwehr raus, Segnung und Heiliges Medium für Mana rein. Fehlt in der Gruppe ein Angriffskraft-Abzug, Rechtschaffene Schwächung auf 3.", en = "Example 31/12/8 (Retribution/Holy/Protection, to verify): Retribution with Benediction 5, Improved Judgement 2, Conviction 3, Sanctified Judgement 3, Seal of Command, Pursuit of Justice 2, Two-Handed Weapon Specialization 3, Sacred Arbiter, Vengeance 3, Repentance, Vindication 1, Champion of the Light 5, Unsealed Wrath. Holy: Divine Strength 5, Improved Seals 5, Holy Conduit 2. Protection: Divine Intellect 5, Precision 3. Compared with the levelling build: drop Deflection, add Benediction and Holy Conduit for Mana. If the raid lacks an Attack Power reduction, raise Vindication to 3.", fr = "Exemple 31/12/8 (Vindicte/Sacré/Protection, à vérifier) : Vindicte avec Bénédiction 5, Jugement amélioré 2, Conviction 3, Jugement sanctifié 3, Sceau d'autorité, Poursuite de la justice 2, Spécialisation Arme 2M 3, Sentence sacrée, Vengeance 3, Repentir, Justification 1, Champion de la lumière 5, Courroux descellé. Sacré : Force divine 5, Sceaux améliorés 5, Conduit sacré 2. Protection : Intelligence divine 5, Précision 3. Par rapport au build de montée : retirez Déviation, ajoutez Bénédiction et Conduit sacré pour le mana. S’il manque une réduction de puissance d’attaque au raid, montez Justification à 3.", es = "Ejemplo 31/12/8 (Reprensión/Sagrado/Protección, por comprobar): Reprensión con Oración 5, Sentencia mejorada 2, Convicción 3, Sentencia santificada 3, Sello de orden, Búsqueda de justicia 2, Especialización en armas de dos manos 3, Enjuiciador Sagrado, Venganza 3, Arrepentimiento, Reivindicación 1, Campeón de la Luz 5, Cólera desellada. Sagrado: Fuerza divina 5, Sellos mejorados 5, Conducto Sagrado 2. Protección: Intelecto divino 5, Precisión 3. Frente al build de subida: quita Desvío y añade Oración y Conducto Sagrado para el maná. Si a la banda le falta reducción de poder de ataque, sube Reivindicación a 3.", pt = "Exemplo 31/12/8 (Retribuição/Sagrado/Proteção, a verificar): Retribuição com Bênção 5, Julgamento Aprimorado 2, Convicção 3, Julgamento Santificado 3, Selo de Comando, Busca de Justiça 2, Especialização em Arma de Duas Mãos 3, Arbítrio Sagrado, Vingança 3, Contrição, Vindicação 1, Campeão da Luz 5, Ira Desatada. Sagrado: Força Divina 5, Selos Aprimorados 5, Conduíte Sagrado 2. Proteção: Intelecto Divino 5, Precisão 3. Em relação ao build de nivelamento: tire Deflexão, coloque Bênção e Conduíte Sagrado pela mana. Se faltar redução de Poder de Ataque no raide, suba Vindicação para 3.", ru = "Пример 31/12/8 («Воздаяние»/«Свет»/«Защита», требует проверки): «Воздаяние» — «Благодарение» 5, «Улучшенное провосудие» 2, «Приговор» 3, «Священное правосудие» 3, «Печать повиновения», «Погоня за справедливостью» 2, «Специализация на двуручном оружии» 3, «Священный вершитель», «Отмщение» 3, «Покаяние», «Подтверждение» 1, «Воитель Света» 5, «Освобожденный гнев». «Свет»: «Божественная сила» 5, «Улучшенные печати» 5, «Священный проводник» 2. «Защита»: «Божественный интеллект» 5, «Точность» 3. По сравнению с билдом прокачки: без «Отражение», зато «Благодарение» и «Священный проводник» ради маны. Если в рейде нет снижения силы атаки, поднимите «Подтверждение» до 3." }
    },
    {
      title = { de = "Endgame: Heilig im Schlachtzug", en = "Endgame: Holy in raids", fr = "Endgame : Sacré en raid", es = "Endgame: Sagrado en banda", pt = "Endgame: Sagrado no raide", ru = "Endgame: «Свет» в рейде" },
      text = { de = "Rund 31 bis 32 Punkte in Heilig bis Lichtwacht (Quellen nennen 32/7/12, zu prüfen): Spiritueller Fokus, Heilendes Licht, Andacht, Reinigende Macht, Göttliche Gunst, Illumination, Göttliche Präzision, Eid des Lichts, Heiliger Schock, Heilige Kraft, Lichtinfusion; dazu Göttliche Weisheit und Gunst des Hüters in Schutz, Segnung, Überzeugung, Gesegnetes Richturteil und Streben nach Gerechtigkeit in Vergeltung. Lichtblitz ist dein Hauptheilzauber, Heiliges Licht für schweren Schaden und nach Lichtinfusion, Heiliger Schock im Notfall oder in Bewegung. Lichtwacht vor Flächenschaden setzen und mit Heiliger Schock auslösen; teuer, also sparsam. Eid des Lichts (1 Std.) auf den Haupttank.", en = "About 31 to 32 points in Holy down to Light's Vigil (sources give 32/7/12, to verify): Spiritual Focus, Healing Light, Reverence, Purifying Power, Divine Favor, Illumination, Divine Precision, Oath of Light, Holy Shock, Holy Power, Infusion of Light; plus Divine Intellect and Guardian's Favor in Protection, Benediction, Conviction, Sanctified Judgement and Pursuit of Justice in Retribution. Flash of Light is your main heal, Holy Light for heavy damage and after Infusion of Light, Holy Shock in emergencies or on the move. Place Light's Vigil before area damage and trigger it with Holy Shock; it is expensive, so use it sparingly. Oath of Light (1 hour) on the main tank.", fr = "Environ 31 à 32 points en Sacré jusqu’à Vigile de Lumière (les sources donnent 32/7/12, à vérifier) : Focalisation spirituelle, Lumière guérisseuse, Révérence, Puissance purifiante, Faveur divine, Illumination, Précision divine, Serment de lumière, Horion sacré, Puissance sacrée, Imprégnation de lumière ; plus Intelligence divine et Faveur du Gardien en Protection, Bénédiction, Conviction, Jugement sanctifié et Poursuite de la justice en Vindicte. Eclair lumineux est votre soin principal, Lumière sacrée pour les gros dégâts et après Imprégnation de lumière, Horion sacré en urgence ou en mouvement. Posez Vigile de Lumière avant des dégâts de zone et déclenchez-le avec Horion sacré ; il coûte cher, utilisez-le avec parcimonie. Serment de lumière (1 h) sur le tank principal.", es = "Unos 31 o 32 puntos en Sagrado hasta Vigilia de la Luz (las fuentes dan 32/7/12, por comprobar): Enfoque espiritual, Luz curativa, Reverencia, Poder purificador, Favor divino, Iluminación, Precisión divina, Juramento de luz, Choque Sagrado, Poder Sagrado, Infusión de Luz; además Intelecto divino y Favor del Guardián en Protección, y Oración, Convicción, Sentencia santificada y Búsqueda de justicia en Reprensión. Destello de Luz es tu sanación principal, Luz Sagrada para daño fuerte y tras Infusión de Luz, Choque Sagrado en emergencias o en movimiento. Pon Vigilia de la Luz antes del daño en área y actívala con Choque Sagrado; es cara, úsala con mesura. Juramento de luz (1 h) en el tanque principal.", pt = "Cerca de 31 a 32 pontos em Sagrado até Luz Zelosa (as fontes dão 32/7/12, a verificar): Foco Espiritual, Luz Curativa, Reverência, Poder Purificador, Favorecimento Divino, Iluminação, Precisão Divina, Juramento de Luz, Choque Sagrado, Poder Sagrado, Infusão de Luz; mais Intelecto Divino e Estima do Guardião em Proteção, e Bênção, Convicção, Julgamento Santificado e Busca de Justiça em Retribuição. Clarão de Luz é sua cura principal, Luz Sagrada para dano pesado e após Infusão de Luz, Choque Sagrado em emergência ou em movimento. Coloque Luz Zelosa antes do dano em área e ative com Choque Sagrado; é cara, use com moderação. Juramento de Luz (1 h) no tanque principal.", ru = "Около 31–32 очков в «Свет» до «Дозор Света» (источники дают 32/7/12, требует проверки): «Духовное концентрация», «Исцеляющий Свет», «Благоговение», «Очищающая сила», «Божественное одобрение», «Свечение», «Божественная точность», «Клятва Света», «Шок небес», «Священная сила», «Прилив Света»; плюс «Божественный интеллект» и «Помощь стража» в «Защите», «Благодарение», «Приговор», «Священное правосудие» и «Погоня за справедливостью» в «Воздаянии». «Вспышка Света» — основное лечение, «Свет небес» — при сильном уроне и после «Прилив Света», «Шок небес» — в крайнем случае или в движении. Ставьте «Дозор Света» перед уроном по площади и запускайте «Шок небес»; дорого, расходуйте бережно. «Клятва Света» (1 ч) — на главного танка." }
    },
    {
      title = { de = "Endgame: Vorbereitung", en = "Endgame: preparation", fr = "Endgame : préparation", es = "Endgame: preparación", pt = "Endgame: preparação", ru = "Endgame: подготовка" },
      text = { de = "Ausrüstung sammelst du in den Dungeons für Stufe 55 bis 60: Blackrocktiefen, Blackrockspitze, Düsterbruch, Stratholme, Scholomance sowie die neuen Die Schwarzschlundfeste und Die Terrasse des Formers. Erledige früh die Zugangsquest für Onyxias Hort: sie führt über Blackrocktiefen (Allianz) bzw. Blackrockspitze (Horde) bis zu General Drakkisath in Blackrockspitze. Sammle Feuerwiderstand für Onyxias Hort.", en = "Collect gear in the dungeons for levels 55 to 60: Blackrock Depths, Blackrock Spire, Dire Maul, Stratholme, Scholomance and the new Blackmaw Hold and The Shaper's Terrace. Do the attunement for Onyxia's Lair early: it runs through Blackrock Depths (Alliance) or Blackrock Spire (Horde) up to General Drakkisath in Blackrock Spire. Gather fire resistance for Onyxia's Lair.", fr = "Récupérez votre équipement dans les donjons de niveau 55 à 60 : Profondeurs de Rochenoire, Pic Rochenoire, Hache-tripes, Stratholme, Scholomance et les nouveaux Repaire des Noiregueules et La terrasse du Façonneur. Faites tôt l’accès à Repaire d'Onyxia : il passe par Profondeurs de Rochenoire (Alliance) ou Pic Rochenoire (Horde) jusqu’au général Drakkisath dans Pic Rochenoire. Accumulez de la résistance au feu pour Repaire d'Onyxia.", es = "Consigue equipo en las mazmorras de nivel 55 a 60: Profundidades de Roca Negra, Cumbre de Roca Negra, La Masacre, Stratholme, Scholomance y las nuevas Bastión Faucenegra y El Bancal del Creador. Haz pronto el acceso a Guarida de Onyxia: pasa por Profundidades de Roca Negra (Alianza) o Cumbre de Roca Negra (Horda) hasta el general Drakkisath en Cumbre de Roca Negra. Reúne resistencia al fuego para Guarida de Onyxia.", pt = "Junte equipamento nas masmorras de nível 55 a 60: Abismo Rocha Negra, Pico da Rocha Negra, Gládio Cruel, Stratholme, Scolomântia e as novas Gruta Bocanera e O Terraço do Moldador. Faça cedo a sintonização de Covil de Onyxia: passa por Abismo Rocha Negra (Aliança) ou Pico da Rocha Negra (Horda) até o general Drakkisath em Pico da Rocha Negra. Junte resistência a fogo para Covil de Onyxia.", ru = "Снаряжение собирайте в подземельях 55–60: «Глубины Черной горы», «Вершина Черной горы», «Забытый Город», «Стратхольм», «Некроситет» и новых «Крепость Черночревов» и «Терраса Создателя». Пораньше пройдите допуск в «Логово Ониксии»: он ведет через «Глубины Черной горы» (Альянс) или «Вершина Черной горы» (Орда) к генералу Драккисату в «Вершина Черной горы». Копите сопротивление огню для «Логово Ониксии»." }
    },
    {
      title = { de = "Endgame: Verbrauchsgüter", en = "Endgame: consumables", fr = "Endgame : consommables", es = "Endgame: consumibles", pt = "Endgame: consumíveis", ru = "Endgame: расходники" },
      text = { de = "Mana ist im Schlachtzug deine Grenze: nimm Manatränke und Runen mit und nutze sie früh im Kampf. Dazu Buff-Essen, Wetzsteine oder Gewichtssteine der Schmiede für die Waffe und Feuerwiderstand für Onyxias Hort.", en = "Mana is your limit in raids: bring Mana potions and runes and use them early in the fight. Add buff food, the blacksmiths’ sharpening stones or weightstones for your weapon, and fire resistance for Onyxia's Lair.", fr = "Le mana est votre limite en raid : emportez des potions de mana et des runes et utilisez-les tôt dans le combat. Ajoutez de la nourriture à bonus, des pierres à aiguiser ou à lester des forgerons pour l’arme, et de la résistance au feu pour Repaire d'Onyxia.", es = "El maná es tu límite en banda: lleva pociones de maná y runas y úsalas pronto en el combate. Añade comida con beneficio, piedras de afilar o de peso de los herreros para el arma y resistencia al fuego para Guarida de Onyxia.", pt = "Mana é seu limite no raide: leve poções de mana e runas e use cedo na luta. Some comida de bônus, pedras de amolar ou de peso dos ferreiros para a arma e resistência a fogo para Covil de Onyxia.", ru = "Мана — ваш предел в рейде: берите зелья маны и руны и используйте их пораньше в бою. Добавьте еду с бонусом, точильные или балансировочные камни кузнецов для оружия и сопротивление огню для «Логово Ониксии»." }
    },
    {
      title = { de = "Endgame: Aufgaben in der Gruppe", en = "Endgame: group duties", fr = "Endgame : rôle dans le groupe", es = "Endgame: tareas en el grupo", pt = "Endgame: tarefas no grupo", ru = "Endgame: задачи в группе" },
      text = { de = "Segen absprechen: jeder Paladin gibt pro Spieler einen Segen, meist Segen der Könige, Segen der Macht für Nahkämpfer und Tanks, Segen der Weisheit für Heiler. Auren verteilen: Aura der Vergeltung meist von Tank oder Schadensklasse, Aura des Feuerwiderstands und die anderen Widerstandsauren wirken jetzt auf den ganzen Schlachtzug. Im Notfall: Segen des Schutzes auf Spieler mit Aggro, Segen der Freiheit gegen Wurzeln, Segen der Opferung, Reinigung des Glaubens, Handauflegung. Göttliches Eingreifen auf einen Heiler rettet bei einem Wipe die Wiederbelebungen.", en = "Coordinate blessings: each Paladin gives one blessing per player, usually Blessing of Kings, Blessing of Might for melee and tanks, Blessing of Wisdom for healers. Split auras: Retribution Aura usually from a tank or damage dealer; Fire Resistance Aura and the other resistance auras now cover the whole raid. In emergencies: Blessing of Protection on a player with aggro, Blessing of Freedom against roots, Blessing of Sacrifice, Cleanse, Lay on Hands. Divine Intervention on a healer saves the resurrections after a wipe.", fr = "Répartissez les bénédictions : chaque paladin donne une bénédiction par joueur, en général Bénédiction des rois, Bénédiction de puissance pour la mêlée et les tanks, Bénédiction de sagesse pour les soigneurs. Répartissez les auras : Aura de vindicte plutôt par un tank ou un DPS ; Aura de résistance au Feu et les autres auras de résistance couvrent désormais tout le raid. En urgence : Bénédiction de protection sur un joueur qui a l’aggro, Bénédiction de liberté contre les entraves, Bénédiction de sacrifice, Epuration, Imposition des mains. Intervention divine sur un soigneur sauve les résurrections après un wipe.", es = "Coordinad las bendiciones: cada paladín da una por jugador, normalmente Bendición de los Reyes, Bendición del poderío para cuerpo a cuerpo y tanques, Bendición de Sabiduría para sanadores. Repartid las auras: Aura de castigo suele llevarla un tanque o DPS; Aura de Resistencia al Fuego y las demás auras de resistencia cubren ya toda la banda. En apuros: Bendición de Protección en quien tenga aggro, Bendición de Libertad contra raíces, Bendición de Sacrificio, Purgación, Imposición de manos. Intervención divina sobre un sanador salva las resurrecciones tras un wipe.", pt = "Combinem as bênçãos: cada paladino dá uma por jogador, em geral Bênção dos Reis, Bênção do Poder para corpo a corpo e tanques, Bênção de Sabedoria para curadores. Dividam as auras: Aura da Retribuição costuma ficar com um tanque ou DPS; Aura de Resistência ao Fogo e as outras auras de resistência agora cobrem o raide inteiro. Em emergência: Bênção de Proteção em quem tem aggro, Bênção da Liberdade contra enraizamento, Bênção do Sacrifício, Purificação, Impor as Mãos. Intervenção Divina num curador salva as ressurreições após um wipe.", ru = "Распределяйте благословения: каждый паладин дает игроку одно, обычно «Благословение королей», «Благословение могущества» бойцам ближнего боя и танкам, «Благословение мудрости» лекарям. Распределяйте ауры: «Аура воздаяния» обычно у танка или бойца; «Аура сопротивления огню» и другие ауры сопротивления теперь действуют на весь рейд. В беде: «Благословение защиты» на игрока с агро, «Благословение свободы» против корней, «Благословение жертвенности», «Очищение», «Возложение рук». «Божественное вмешательство» на лекаря спасает воскрешения после вайпа." }
    }
  },
  playstyle = {
    about = { de = "Dieser Guide levelt als Vergeltung mit einer langsamen Zweihandwaffe. Deine Ressource ist Mana: Ein Siegel gibt jedem Schlag einen Zusatzeffekt, Richturteil verbraucht das Siegel in Forever nicht mehr, und Heiliger Stoß ist dein Sofortschlag. Ab 22 trägt Siegel des Befehls den Schaden, ab 40 speichert Entfesselter Zorn Siegeltreffer für einen Ausbruch. Champion des Lichts macht Intelligenz zu Zauberschaden, deshalb zählen Zaubermacht und Intelligenz neben Stärke. Stark: Selbstheilung, Platte, Notknöpfe und Segen für die Gruppe. Schwach: kein Unterbrecher, wenig Tempo, Mana als Grenze. Mit 60 wählst du: Vergeltung für Schaden oder Heilig, laut Blizzard der stärkste Einzelziel-Heiler in Forever. Ab 40 kaufst du beim Lehrer eine zweite Talentverteilung und hältst so beide bereit.", en = "This guide levels as Retribution with a slow two-handed weapon. Your resource is Mana: a seal adds an effect to every swing, Judgement no longer consumes the seal in Forever, and Holy Strike is your instant strike. From 22 Seal of Command carries your damage, from 40 Unsealed Wrath stores seal hits for a burst. Champion of the Light turns Intellect into spell damage, so Spell Power and Intellect matter next to Strength. Strengths: self-healing, plate, emergency buttons and blessings for the group. Weaknesses: no interrupt, little mobility, Mana as the limit. At 60 you choose: Retribution for damage or Holy, which Blizzard calls the strongest single-target healer in Forever. From 40 you can buy a second talent spec at the trainer and keep both ready.", fr = "Ce guide monte en Vindicte avec une arme à deux mains lente. Votre ressource est le mana : un sceau ajoute un effet à chaque coup, Jugement ne consomme plus le sceau dans Forever, et Frappe sacrée est votre frappe instantanée. Dès 22, Sceau d'autorité porte vos dégâts ; dès 40, Courroux descellé stocke des coups de sceau pour une salve. Champion de la lumière transforme l’Intelligence en dégâts des sorts : puissance des sorts et Intelligence comptent donc à côté de la Force. Points forts : soins personnels, plaques, boutons d’urgence et bénédictions pour le groupe. Points faibles : pas d’interruption, peu de mobilité, le mana comme limite. Au niveau 60, vous choisissez : Vindicte pour les dégâts ou Sacré, que Blizzard présente comme le meilleur soigneur monocible de Forever. Dès 40, achetez une seconde spécialisation chez le maître pour garder les deux.", es = "Esta guía sube de nivel como Reprensión con un arma lenta de dos manos. Tu recurso es el maná: un sello añade un efecto a cada golpe, Sentencia ya no consume el sello en Forever y Golpe Sagrado es tu golpe instantáneo. Desde el 22, Sello de orden lleva tu daño; desde el 40, Cólera desellada guarda golpes de sello para una ráfaga. Campeón de la Luz convierte la Inteligencia en daño con hechizos, así que el poder con hechizos y la Inteligencia cuentan junto a la Fuerza. Fortalezas: autocuración, placas, botones de emergencia y bendiciones para el grupo. Debilidades: sin interrupción, poca movilidad y el maná como límite. A nivel 60 eliges: Reprensión para hacer daño o Sagrado, que Blizzard llama el mejor sanador de objetivo único de Forever. Desde el 40 compras una segunda especialización al instructor y tienes ambas listas.", pt = "Este guia sobe de nível como Retribuição com uma arma lenta de duas mãos. Seu recurso é mana: um selo adiciona um efeito a cada golpe, Julgamento não consome mais o selo no Forever e Golpe Sagrado é seu golpe instantâneo. A partir do 22, Selo de Comando carrega seu dano; a partir do 40, Ira Desatada guarda golpes de selo para uma explosão. Campeão da Luz transforma Intelecto em dano mágico, por isso Poder mágico e Intelecto contam ao lado de Força. Pontos fortes: autocura, placa, botões de emergência e bênçãos para o grupo. Pontos fracos: sem interrupção, pouca mobilidade e mana como limite. No 60 você escolhe: Retribuição para dano ou Sagrado, que a Blizzard chama de melhor curador de alvo único do Forever. A partir do 40 você compra uma segunda especialização no instrutor e mantém as duas prontas.", ru = "Этот гайд качает «Воздаяние» с медленным двуручным оружием. Ваш ресурс — мана: печать добавляет эффект к каждому удару, «Правосудие» в Forever больше не расходует печать, а «Священный удар» — ваш мгновенный удар. С 22-го урон несет «Печать повиновения», с 40-го «Освобожденный гнев» копит удары печати для всплеска. «Воитель Света» превращает интеллект в урон от заклинаний, поэтому сила заклинаний и интеллект важны наряду с силой. Сильные стороны: самолечение, латы, экстренные кнопки и благословения для группы. Слабые: нет прерывания, мало мобильности, мана как предел. На 60-м вы выбираете: «Воздаяние» для урона или «Свет», которого Blizzard называет сильнейшим лекарем одной цели в Forever. С 40-го можно купить у учителя вторую специализацию и держать обе наготове." },
    phases = {
      {
        level = 1,
        title = { de = "Stufe 1–5", en = "Levels 1–5", fr = "Niveaux 1–5", es = "Niveles 1–5", pt = "Níveis 1–5", ru = "Уровни 1–5" },
        text = { de = "1. Halte Aura der Hingabe und ab 4 Segen der Macht aktiv.\n2. Siegel der Rechtschaffenheit vor jedem Kampf.\n3. Ab 4: Richturteil schon beim Heranlaufen, danach immer, wenn es bereit ist; es verbraucht das Siegel nicht.\n4. Zwischen den Kämpfen heilst du dich mit Heiliges Licht.", en = "1. Keep Devotion Aura and, from 4, Blessing of Might up.\n2. Seal of Righteousness before every fight.\n3. From 4: Judgement while running in, then whenever it is ready; it does not consume the seal.\n4. Heal yourself with Holy Light between fights.", fr = "1. Gardez Aura de dévotion et, dès 4, Bénédiction de puissance actifs.\n2. Sceau de piété avant chaque combat.\n3. Dès 4 : Jugement pendant l’approche, puis dès qu’il est prêt ; il ne consomme pas le sceau.\n4. Entre les combats, soignez-vous avec Lumière sacrée.", es = "1. Mantén Aura de devoción y, desde el 4, Bendición del poderío.\n2. Sello de rectitud antes de cada combate.\n3. Desde el 4: Sentencia mientras te acercas y luego en cuanto esté listo; no consume el sello.\n4. Entre combates, cúrate con Luz Sagrada.", pt = "1. Mantenha Aura de Devoção e, a partir do 4, Bênção do Poder ativos.\n2. Selo da Retidão antes de cada combate.\n3. A partir do 4: Julgamento enquanto se aproxima e depois sempre que estiver pronto; ele não consome o selo.\n4. Entre os combates, cure-se com Luz Sagrada.", ru = "1. Держите «Аура благочестия» и с 4-го «Благословение могущества».\n2. «Печать праведности» перед каждым боем.\n3. С 4-го: «Правосудие» еще на подходе, затем по готовности; оно не расходует печать.\n4. Между боями лечитесь «Свет небес»." },
        spells = { 465, 19740, 20154, 20271, 635 }
      },
      {
        level = 6,
        title = { de = "Stufe 6–19", en = "Levels 6–19", fr = "Niveaux 6–19", es = "Niveles 6–19", pt = "Níveis 6–19", ru = "Уровни 6–19" },
        text = { de = "1. Siegel der Rechtschaffenheit halten.\n2. Richturteil, sobald bereit (liegt nicht auf der globalen Abklingzeit).\n3. Heiliger Stoß auf Abklingzeit.\n4. Gegen Elite- und zähe Gegner zuerst Siegel des Kreuzfahrers mit Richturteil, dann zurück zum Schadenssiegel.\n5. Ab 8 betäubt Hammer der Gerechtigkeit und ersetzt so den fehlenden Unterbrecher. Ab 16 beim Questen Aura der Vergeltung.", en = "1. Keep Seal of Righteousness up.\n2. Judgement as soon as it is ready (it is off the global cooldown).\n3. Holy Strike on cooldown.\n4. Against elites and tough enemies, first Seal of the Crusader with Judgement, then back to your damage seal.\n5. From 8 Hammer of Justice stuns and stands in for the missing interrupt. From 16 use Retribution Aura while questing.", fr = "1. Gardez Sceau de piété.\n2. Jugement dès qu’il est prêt (hors temps de recharge global).\n3. Frappe sacrée dès qu’il est prêt.\n4. Contre les élites et les ennemis coriaces, d’abord Sceau du Croisé avec Jugement, puis retour au sceau de dégâts.\n5. Dès 8, Marteau de la justice étourdit et remplace l’interruption qui vous manque. Dès 16, Aura de vindicte pour les quêtes.", es = "1. Mantén Sello de rectitud.\n2. Sentencia en cuanto esté listo (no usa el tiempo de reutilización global).\n3. Golpe Sagrado en cuanto esté listo.\n4. Contra élites y enemigos duros, primero Sello del Cruzado con Sentencia y luego vuelve al sello de daño.\n5. Desde el 8, Martillo de justicia aturde y sustituye la interrupción que te falta. Desde el 16, Aura de castigo al hacer misiones.", pt = "1. Mantenha Selo da Retidão.\n2. Julgamento assim que estiver pronto (fora da recarga global).\n3. Golpe Sagrado sempre que estiver pronto.\n4. Contra elites e inimigos resistentes, primeiro Selo do Cruzado com Julgamento, depois volte ao selo de dano.\n5. A partir do 8, Martelo da Justiça atordoa e substitui a interrupção que falta. A partir do 16, Aura da Retribuição nas missões.", ru = "1. Держите «Печать праведности».\n2. «Правосудие» по готовности (не на общем восстановлении).\n3. «Священный удар» по готовности.\n4. Против элиты и крепких противников сначала «Печать воина Cвета» с «Правосудие», затем обратно к печати урона.\n5. С 8-го «Молот правосудия» оглушает и заменяет отсутствующее прерывание. С 16-го при выполнении заданий «Аура воздаяния»." },
        spells = { 20154, 20271, 679, 21082, 853, 7294 }
      },
      {
        level = 20,
        title = { de = "Stufe 20–39", en = "Levels 20–39", fr = "Niveaux 20–39", es = "Niveles 20–39", pt = "Níveis 20–39", ru = "Уровни 20–39" },
        text = { de = "1. Ab 22 Siegel des Befehls mit langsamer Zweihandwaffe halten; mit schneller Waffe bleibt Siegel der Rechtschaffenheit.\n2. Richturteil und Heiliger Stoß auf Abklingzeit.\n3. Weihe nur gegen mehrere Gegner oder bei vollem Mana.\n4. Exorzismus gegen Untote und Dämonen, auch zum Anlocken.\n5. Ab 33 Buße auf einen zweiten Humanoiden und sofort Richturteil hinterher: mit Siegel des Befehls trifft es doppelt.", en = "1. From 22 keep Seal of Command up with a slow two-handed weapon; with a fast weapon stay on Seal of Righteousness.\n2. Judgement and Holy Strike on cooldown.\n3. Consecration only against several enemies or at full Mana.\n4. Exorcism against Undead and Demons, also to pull.\n5. From 33 Repentance on a second humanoid and Judgement right after: with Seal of Command it hits twice as hard.", fr = "1. Dès 22, gardez Sceau d'autorité avec une arme à deux mains lente ; avec une arme rapide, restez sur Sceau de piété.\n2. Jugement et Frappe sacrée dès qu’ils sont prêts.\n3. Consécration seulement contre plusieurs ennemis ou avec le mana plein.\n4. Exorcisme contre morts-vivants et démons, aussi pour attirer.\n5. Dès 33, Repentir sur un second humanoïde puis Jugement aussitôt : avec Sceau d'autorité, il frappe deux fois plus fort.", es = "1. Desde el 22, mantén Sello de orden con un arma lenta de dos manos; con un arma rápida sigue con Sello de rectitud.\n2. Sentencia y Golpe Sagrado en cuanto estén listos.\n3. Consagración solo contra varios enemigos o con el maná lleno.\n4. Exorcismo contra no-muertos y demonios, también para atraer.\n5. Desde el 33, Arrepentimiento sobre un segundo humanoide y Sentencia justo después: con Sello de orden golpea el doble.", pt = "1. A partir do 22, mantenha Selo de Comando com uma arma lenta de duas mãos; com arma rápida fique com Selo da Retidão.\n2. Julgamento e Golpe Sagrado sempre que prontos.\n3. Consagração só contra vários inimigos ou com mana cheia.\n4. Exorcismo contra mortos-vivos e demônios, também para puxar.\n5. A partir do 33, Contrição num segundo humanoide e Julgamento logo em seguida: com Selo de Comando ele bate o dobro.", ru = "1. С 22-го держите «Печать повиновения» с медленным двуручным оружием; с быстрым оружием оставайтесь на «Печать праведности».\n2. «Правосудие» и «Священный удар» по готовности.\n3. «Освящение» только против нескольких врагов или при полной мане.\n4. «Экзорцизм» против нежити и демонов, также для пула.\n5. С 33-го «Покаяние» на второго гуманоида и сразу «Правосудие»: с «Печать повиновения» оно бьет вдвое сильнее." },
        spells = { 20375, 20154, 20271, 679, 26573, 879, 20066 }
      },
      {
        level = 40,
        title = { de = "Stufe 40–59", en = "Levels 40–59", fr = "Niveaux 40–59", es = "Niveles 40–59", pt = "Níveis 40–59", ru = "Уровни 40–59" },
        text = { de = "1. Siegel des Befehls halten; hat Entfesselter Zorn 3 Stapel, für den nächsten Schlag Siegel der Rechtschaffenheit, danach zurück.\n2. Richturteil auf Abklingzeit.\n3. Ab 44 Hammer des Zorns, wenn das Ziel unter 20 % Gesundheit hat.\n4. Heiliger Stoß auf Abklingzeit.\n5. Exorzismus gegen Untote und Dämonen, ab 50 Heiliger Zorn gegen Gruppen davon.\n6. Weihe gegen Gruppen, wenn das Mana reicht.", en = "1. Keep Seal of Command up; when Unsealed Wrath has 3 stacks, use Seal of Righteousness for the next swing, then switch back.\n2. Judgement on cooldown.\n3. From 44 Hammer of Wrath when the target is below 20% health.\n4. Holy Strike on cooldown.\n5. Exorcism against Undead and Demons, from 50 Holy Wrath against groups of them.\n6. Consecration against groups if your Mana allows.", fr = "1. Gardez Sceau d'autorité ; quand Courroux descellé a 3 charges, Sceau de piété pour le coup suivant, puis revenez.\n2. Jugement dès qu’il est prêt.\n3. Dès 44, Marteau de courroux quand la cible a moins de 20 % de vie.\n4. Frappe sacrée dès qu’il est prêt.\n5. Exorcisme contre morts-vivants et démons, dès 50 Colère divine contre des groupes de ceux-ci.\n6. Consécration contre les groupes si le mana suffit.", es = "1. Mantén Sello de orden; cuando Cólera desellada tenga 3 acumulaciones, usa Sello de rectitud para el siguiente golpe y vuelve.\n2. Sentencia en cuanto esté listo.\n3. Desde el 44, Martillo de cólera cuando el objetivo tenga menos del 20 % de salud.\n4. Golpe Sagrado en cuanto esté listo.\n5. Exorcismo contra no-muertos y demonios; desde el 50, Cólera sagrada contra grupos de ellos.\n6. Consagración contra grupos si el maná alcanza.", pt = "1. Mantenha Selo de Comando; quando Ira Desatada tiver 3 acúmulos, use Selo da Retidão no golpe seguinte e depois volte.\n2. Julgamento sempre que pronto.\n3. A partir do 44, Martelo da Ira quando o alvo estiver abaixo de 20% de vida.\n4. Golpe Sagrado sempre que pronto.\n5. Exorcismo contra mortos-vivos e demônios; a partir do 50, Ira Sagrada contra grupos deles.\n6. Consagração contra grupos se a mana permitir.", ru = "1. Держите «Печать повиновения»; когда у «Освобожденный гнев» 3 заряда, на следующий удар «Печать праведности», затем обратно.\n2. «Правосудие» по готовности.\n3. С 44-го «Молот гнева», когда у цели меньше 20% здоровья.\n4. «Священный удар» по готовности.\n5. «Экзорцизм» против нежити и демонов, с 50-го «Гнев небес» против их групп.\n6. «Освящение» против групп, если хватает маны." },
        spells = { 20375, 1310735, 20154, 20271, 24275, 679, 879, 2812 }
      },
      {
        level = 60,
        title = { de = "Stufe 60: Schlachtzug (Vergeltung)", en = "Level 60: raid (Retribution)", fr = "Niveau 60 : raid (Vindicte)", es = "Nivel 60: banda (Reprensión)", pt = "Nível 60: raide (Retribuição)", ru = "60 уровень: рейд («Воздаяние»)" },
        text = { de = "Vor dem Pull Siegel des Kreuzfahrers, Eröffnung mit Richturteil. Dann:\n1. Siegel des Befehls halten.\n2. Richturteil auf Abklingzeit.\n3. Hammer des Zorns unter 20 %.\n4. Heiliger Stoß auf Abklingzeit.\n5. Exorzismus gegen Untote und Dämonen.\n6. Bei 3 Stapeln Entfesselter Zorn: ein Schlag mit Siegel der Rechtschaffenheit, dann zurück zu Siegel des Befehls.\n7. Weihe, solange das Mana reicht; gegen Gruppen ganz nach oben.", en = "Before the pull Seal of the Crusader, open with Judgement. Then:\n1. Keep Seal of Command up.\n2. Judgement on cooldown.\n3. Hammer of Wrath below 20%.\n4. Holy Strike on cooldown.\n5. Exorcism against Undead and Demons.\n6. At 3 stacks of Unsealed Wrath: one swing with Seal of Righteousness, then back to Seal of Command.\n7. Consecration while your Mana lasts; against groups move it to the top.", fr = "Avant le pull, Sceau du Croisé, ouverture par Jugement. Ensuite :\n1. Gardez Sceau d'autorité.\n2. Jugement dès qu’il est prêt.\n3. Marteau de courroux sous 20 %.\n4. Frappe sacrée dès qu’il est prêt.\n5. Exorcisme contre morts-vivants et démons.\n6. À 3 charges de Courroux descellé : un coup sous Sceau de piété, puis retour à Sceau d'autorité.\n7. Consécration tant que le mana suit ; contre des groupes, en tête de liste.", es = "Antes del pull, Sello del Cruzado; abre con Sentencia. Después:\n1. Mantén Sello de orden.\n2. Sentencia en cuanto esté listo.\n3. Martillo de cólera por debajo del 20 %.\n4. Golpe Sagrado en cuanto esté listo.\n5. Exorcismo contra no-muertos y demonios.\n6. Con 3 acumulaciones de Cólera desellada: un golpe con Sello de rectitud y vuelve a Sello de orden.\n7. Consagración mientras dure el maná; contra grupos, lo primero.", pt = "Antes do pull, Selo do Cruzado; abra com Julgamento. Depois:\n1. Mantenha Selo de Comando.\n2. Julgamento sempre que pronto.\n3. Martelo da Ira abaixo de 20%.\n4. Golpe Sagrado sempre que pronto.\n5. Exorcismo contra mortos-vivos e demônios.\n6. Com 3 acúmulos de Ira Desatada: um golpe com Selo da Retidão, depois volte a Selo de Comando.\n7. Consagração enquanto a mana durar; contra grupos, em primeiro lugar.", ru = "Перед пулом «Печать воина Cвета», открытие с «Правосудие». Затем:\n1. Держите «Печать повиновения».\n2. «Правосудие» по готовности.\n3. «Молот гнева» ниже 20%.\n4. «Священный удар» по готовности.\n5. «Экзорцизм» против нежити и демонов.\n6. При 3 зарядах «Освобожденный гнев»: один удар с «Печать праведности», затем обратно к «Печать повиновения».\n7. «Освящение», пока хватает маны; против групп — на первое место." },
        spells = { 21082, 20271, 20375, 24275, 679, 879, 1310735, 20154 }
      },
      {
        level = 60,
        title = { de = "Stufe 60: Schlachtzug (Heilig)", en = "Level 60: raid (Holy)", fr = "Niveau 60 : raid (Sacré)", es = "Nivel 60: banda (Sagrado)", pt = "Nível 60: raide (Sagrado)", ru = "60 уровень: рейд («Свет»)" },
        text = { de = "Vor dem Kampf: passende Aura, Eid des Lichts auf den Tank, Siegel aktiv (Siegel der Weisheit für Mana, Siegel des Lichts, wenn Mana reicht) und als Erstes Richturteil.\n1. Lichtblitz für den meisten Schaden.\n2. Heiliges Licht nach Lichtinfusion oder vor großem Schaden.\n3. Heiliger Schock nur in Bewegung, im Notfall oder um Lichtwacht auszulösen.\n4. Lichtwacht wie eine Abklingzeit vor Gruppenschaden nutzen, denn es ist teuer.\n5. Göttliche Gunst für ein großes Heiliges Licht.", en = "Before the fight: the right aura, Oath of Light on the tank, a seal up (Seal of Wisdom for Mana, Seal of Light when Mana allows) and Judgement first.\n1. Flash of Light for most damage.\n2. Holy Light after Infusion of Light or before heavy damage.\n3. Holy Shock only on the move, in emergencies or to trigger Light's Vigil.\n4. Use Light's Vigil like a cooldown before group damage, as it is expensive.\n5. Divine Favor for a big Holy Light.", fr = "Avant le combat : la bonne aura, Serment de lumière sur le tank, un sceau actif (Sceau de sagesse pour le mana, Sceau de lumière si le mana le permet) et Jugement en premier.\n1. Eclair lumineux pour la plupart des dégâts.\n2. Lumière sacrée après Imprégnation de lumière ou avant de gros dégâts.\n3. Horion sacré seulement en mouvement, en urgence ou pour déclencher Vigile de Lumière.\n4. Utilisez Vigile de Lumière comme un temps de recharge avant des dégâts de groupe, car il coûte cher.\n5. Faveur divine pour un gros Lumière sacrée.", es = "Antes del combate: el aura adecuada, Juramento de luz en el tanque, un sello activo (Sello de sabiduría para el maná, Sello de luz si el maná alcanza) y Sentencia lo primero.\n1. Destello de Luz para la mayor parte del daño.\n2. Luz Sagrada tras Infusión de Luz o antes de daño fuerte.\n3. Choque Sagrado solo en movimiento, en emergencias o para activar Vigilia de la Luz.\n4. Usa Vigilia de la Luz como un tiempo de reutilización antes del daño de grupo, porque es caro.\n5. Favor divino para un Luz Sagrada grande.", pt = "Antes do combate: a aura certa, Juramento de Luz no tanque, um selo ativo (Selo da Sabedoria para mana, Selo da Luz quando a mana permitir) e Julgamento primeiro.\n1. Clarão de Luz para a maior parte do dano.\n2. Luz Sagrada após Infusão de Luz ou antes de dano pesado.\n3. Choque Sagrado só em movimento, em emergência ou para ativar Luz Zelosa.\n4. Use Luz Zelosa como uma recarga antes de dano em grupo, pois é caro.\n5. Favorecimento Divino para um Luz Sagrada grande.", ru = "Перед боем: подходящая аура, «Клятва Света» на танка, печать активна («Печать мудрости» для маны, «Печать Света», если маны хватает) и первым делом «Правосудие».\n1. «Вспышка Света» на основной урон.\n2. «Свет небес» после «Прилив Света» или перед сильным уроном.\n3. «Шок небес» только в движении, в крайнем случае или для запуска «Дозор Света».\n4. «Дозор Света» используйте как кулдаун перед уроном по группе: он дорогой.\n5. «Божественное одобрение» для большого «Свет небес»." },
        spells = { 1328548, 20166, 20165, 20271, 19750, 635, 426065, 1311606 }
      }
    },
    stats = {
      {
        level = 1,
        order = { "WEAPONDPS", "STR", "STA", "SP", "INT" },
        note = { de = "Eine bessere, langsame Zweihandwaffe schlägt jeden anderen Wert. Ab Champion des Lichts wird Intelligenz zu Zauberschaden. Trefferchance ist beim Leveln selten, aber immer gut.", en = "A better, slow two-handed weapon beats any other stat. From Champion of the Light on, Intellect turns into spell damage. Hit chance is rare while levelling but always good.", fr = "Une meilleure arme à deux mains lente surpasse toute autre caractéristique. Avec Champion de la lumière, l’Intelligence devient des dégâts des sorts. Le toucher est rare en montée, mais toujours bon.", es = "Un arma lenta de dos manos mejor supera a cualquier otro atributo. Desde Campeón de la Luz, la Inteligencia se convierte en daño con hechizos. El golpe escasea al subir de nivel, pero siempre es bueno.", pt = "Uma arma lenta de duas mãos melhor supera qualquer outro atributo. Com Campeão da Luz, Intelecto vira dano mágico. Acerto é raro ao subir de nível, mas sempre bom.", ru = "Лучшее медленное двуручное оружие важнее любой характеристики. С «Воитель Света» интеллект превращается в урон от заклинаний. Меткость при прокачке редка, но всегда полезна." }
      },
      {
        level = 60,
        order = { "HIT", "CRIT", "HASTE", "WEAPONSKILL", "WEAPONDPS", "STR", "SPELLDMG", "AGI", "INT", "AP" },
        note = { de = "Trefferchance bis 8 % (Nahkampf gegen Schlachtzugsbosse), danach Waffenkunde bis 6,5 %, damit Gegner nicht mehr ausweichen. Die Reihenfolge vergleicht je 1 % bzw. je Punkt. Die Waffe bleibt dein wichtigstes Teil: langsam und mit hohem Schaden.", en = "Hit chance up to 8% (melee against raid bosses), then expertise up to 6.5% so enemies stop dodging. The order compares 1% or one point of each stat. Your weapon stays your most important item: slow and hard-hitting.", fr = "Toucher jusqu’à 8 % (mêlée contre les boss de raid), puis expertise jusqu’à 6,5 % pour que les ennemis n’esquivent plus. L’ordre compare 1 % ou un point de chaque caractéristique. Votre arme reste la pièce la plus importante : lente et puissante.", es = "Golpe hasta el 8 % (cuerpo a cuerpo contra jefes de banda) y después pericia hasta el 6,5 % para que los enemigos dejen de esquivar. El orden compara un 1 % o un punto de cada atributo. Tu arma sigue siendo la pieza más importante: lenta y con mucho daño.", pt = "Acerto até 8% (corpo a corpo contra chefes de raide), depois aptidão até 6,5% para os inimigos pararem de se esquivar. A ordem compara 1% ou um ponto de cada atributo. Sua arma continua sendo a peça mais importante: lenta e de dano alto.", ru = "Меткость до 8% (ближний бой против рейдовых боссов), затем мастерство до 6,5%, чтобы враги перестали уклоняться. Порядок сравнивает 1% или одно очко каждой характеристики. Оружие остается важнейшим предметом: медленное и с высоким уроном." },
        title = { de = "Vergeltung", en = "Retribution", fr = "Vindicte", es = "Reprensión", pt = "Retribuição", ru = "«Воздаяние»" }
      },
      {
        level = 60,
        order = { "HEAL", "INT", "SPELLCRIT", "MP5", "SPI", "HASTE" },
        note = { de = "Kritische Heilungen heilen mehr und geben über Illumination Mana zurück. Willenskraft wirkt beim Zaubern nur über Andacht (30 %), deshalb steht Manaregeneration pro 5 Sek. davor.", en = "Critical heals heal more and refund Mana through Illumination. Spirit only works while casting through Reverence (30%), so Mana per 5 sec ranks above it.", fr = "Les soins critiques soignent davantage et rendent du mana via Illumination. L’Esprit n’agit pendant l’incantation que via Révérence (30 %) : la régénération de mana toutes les 5 s passe donc avant.", es = "Las sanaciones críticas curan más y devuelven maná con Iluminación. El Espíritu solo funciona al lanzar hechizos gracias a Reverencia (30 %), por eso la regeneración de maná cada 5 s va antes.", pt = "Curas críticas curam mais e devolvem mana via Iluminação. Espírito só funciona ao lançar feitiços por meio de Reverência (30%), por isso a regeneração de mana a cada 5 s vem antes.", ru = "Критическое лечение лечит больше и возвращает ману через «Свечение». Дух во время произнесения работает только через «Благоговение» (30%), поэтому восполнение маны раз в 5 сек. стоит выше." },
        title = { de = "Heilig", en = "Holy", fr = "Sacré", es = "Sagrado", pt = "Sagrado", ru = "«Свет»" }
      }
    },
    gear = {
      {
        level = 15,
        title = { de = "Beim Leveln (ab Stufe 15)", en = "Levelling (from level 15)", fr = "En montée (dès le niveau 15)", es = "Al subir de nivel (desde el nivel 15)", pt = "Ao subir de nível (a partir do 15)", ru = "При прокачке (с 15 уровня)" },
        items = {
          {
            slot = "TWOHAND",
            item = 279895,
            alt = { 251533 },
            how = "quest",
            note = { de = "Um Stufe 15: Allianz über die Dungeonquest „Eindringlinge in der Altstadt von Ironforge“ (Die Halle der Thanen), Horde mit der Alternative über „Der Zorn von Rath'mael“ in Ruinen von Lordaeron.", en = "Around level 15: Alliance via the dungeon quest “Old Ironforge Incursion” (The Hall of Thanes), Horde gets the alternative via “The Wrath of Rath'mael” in Ruins of Lordaeron.", fr = "Vers le niveau 15 : Alliance via la quête de donjon « Incursion dans le Vieux Forgefer » (La salle des Thanes), Horde avec l’alternative via « La colère de Rath’mael » dans Ruines de Lordaeron.", es = "Hacia el nivel 15: Alianza con la misión de mazmorra «Old Ironforge Incursion» (El Salón de los Feudales); Horda con la alternativa mediante «The Wrath of Rath'mael» en Ruinas de Lordaeron (nombres de misión por comprobar).", pt = "Por volta do 15: Aliança pela missão de masmorra “Old Ironforge Incursion” (Salão dos Thanes); Horda com a alternativa por “The Wrath of Rath'mael” em Ruínas de Lordaeron (nomes das missões a verificar).", ru = "Около 15-го: Альянс — задание подземелья «Old Ironforge Incursion» (Чертоги танов), Орда — альтернатива за «The Wrath of Rath'mael» в Руины Лордерона (названия заданий требуют проверки)." }
          },
          {
            slot = "TWOHAND",
            item = 5187,
            place = { de = "Todesminen", en = "Deadmines", fr = "Mortemines", es = "Minas de la Muerte", pt = "Minas Mortas", ru = "Мертвые копи" },
            how = "drop",
            note = { de = "Früher großer Sprung beim Schaden; Beute von Rhahk'Zor.", en = "An early big damage jump; dropped by Rhahk'Zor.", fr = "Un gros gain de dégâts précoce ; butin de Rhahk’Zor.", es = "Un gran salto de daño temprano; botín de Rhahk'Zor.", pt = "Um grande salto de dano cedo; saque de Rhahk'Zor.", ru = "Ранний большой прирост урона; добыча с босса «Рак'Зор»." }
          },
          {
            slot = "TWOHAND",
            item = 6953,
            alt = { 267369 },
            how = "quest",
            note = { de = "Ab 20: Klassen-Waffenquest (siehe Tipp). Allianz erhält Verigans Faust, Untote die Alternative.", en = "From 20: class weapon quest (see tip). Alliance gets Verigan's Fist, Undead get the alternative.", fr = "Dès 20 : quête d’arme de classe (voir l’astuce). L’Alliance reçoit Poing de Verigan, les morts-vivants l’alternative.", es = "Desde el 20: misión de arma de clase (ver consejo). La Alianza recibe Puño de Verigan y los no-muertos la alternativa.", pt = "A partir do 20: missão de arma de classe (veja a dica). A Aliança recebe Punho de Verigan, os mortos-vivos a alternativa.", ru = "С 20-го: классовое задание на оружие (см. совет). Альянс получает Боевая перчатка Веригана, нежить — альтернативу." }
          },
          {
            slot = "HEAD",
            item = 250531,
            how = "craft",
            note = { de = "Ab 20, Schmiedekunst; mit Heilung für stärkere Selbstheilung.", en = "From 20, Blacksmithing; its healing bonus makes self-heals stronger.", fr = "Dès 20, forge ; son bonus aux soins renforce vos soins personnels.", es = "Desde el 20, herrería; su bonificación de sanación refuerza tu autocuración.", pt = "A partir do 20, ferraria; o bônus de cura fortalece sua autocura.", ru = "С 20-го, кузнечное дело; бонус к лечению усиливает самолечение." }
          },
          {
            slot = "FINGER",
            item = 282283,
            place = { de = "Sumpfland", en = "Wetlands", fr = "Les Paluns", es = "Los Humedales", pt = "Pantanal", ru = "Болотина" },
            how = "quest",
            note = { de = "Allianz, um Stufe 25: Abgabe eines Gegenstands von „Nightveiled Rotheap“ (zu prüfen).", en = "Alliance, around level 25: hand in an item from “Nightveiled Rotheap”.", fr = "Alliance, vers le niveau 25 : rendez un objet de « Nightveiled Rotheap » (à vérifier).", es = "Alianza, hacia el nivel 25: entrega un objeto del enemigo raro Masaputre nochevelada.", pt = "Aliança, por volta do 25: entregue um item de “Nightveiled Rotheap” (a verificar).", ru = "Альянс, около 25-го: сдайте предмет с редкого противника «Сокрытый Гнилоком»." }
          }
        }
      },
      {
        level = 31,
        title = { de = "Beim Leveln (ab Stufe 31)", en = "Levelling (from level 31)", fr = "En montée (dès le niveau 31)", es = "Al subir de nivel (desde el nivel 31)", pt = "Ao subir de nível (a partir do 31)", ru = "При прокачке (с 31 уровня)" },
        items = {
          {
            slot = "TWOHAND",
            item = 271766,
            place = { de = "Ausgrabungsstätte: Sumpfland", en = "Excavation Site: Wetlands", fr = "Excavations : les Paluns", es = "Excavación: Los Humedales", pt = "Sítio de Escavação: Pantanal", ru = "Раскопки: Болотина" },
            how = "quest",
            note = { de = "Ab 31: Lohn einer Dungeonquest, für beide Fraktionen.", en = "From 31: dungeon quest reward, both factions.", fr = "Dès 31 : récompense d’une quête de donjon, pour les deux factions.", es = "Desde el 31: recompensa de una misión de mazmorra, para ambas facciones.", pt = "A partir do 31: recompensa de missão de masmorra, para as duas facções.", ru = "С 31-го: награда за задание подземелья, для обеих фракций." }
          },
          {
            slot = "TWOHAND",
            item = 6830,
            place = { de = "Scharlachrotes Kloster", en = "Scarlet Monastery", fr = "Monastère écarlate", es = "Monasterio Escarlata", pt = "Monastério Escarlate", ru = "Монастырь Алого ордена" },
            how = "quest",
            note = { de = "Ab 34, Allianz: Dungeonquest „In the Name of the Light“ (zu prüfen).", en = "From 34, Alliance: dungeon quest “In the Name of the Light”.", fr = "Dès 34, Alliance : quête de donjon « In the Name of the Light » (à vérifier).", es = "Desde el 34, Alianza: misión de mazmorra «In the Name of the Light» (por comprobar).", pt = "A partir do 34, Aliança: missão de masmorra “In the Name of the Light” (a verificar).", ru = "С 34-го, Альянс: задание подземелья «In the Name of the Light» (требует проверки)." }
          },
          {
            slot = "TWOHAND",
            item = 7717,
            place = { de = "Scharlachrotes Kloster", en = "Scarlet Monastery", fr = "Monastère écarlate", es = "Monasterio Escarlata", pt = "Monastério Escarlate", ru = "Монастырь Алого ордена" },
            how = "drop",
            note = { de = "Ab 37: Beute von Herod in der Waffenkammer.", en = "From 37: dropped by Herod in the Armory.", fr = "Dès 37 : butin d’Herod dans l’Armurerie.", es = "Desde el 37: botín de Herod en la Armería.", pt = "A partir do 37: saque de Herod no Arsenal.", ru = "С 37-го: добыча с Herod в Оружейной." }
          },
          {
            slot = "HEAD",
            item = 7719,
            place = { de = "Scharlachrotes Kloster", en = "Scarlet Monastery", fr = "Monastère écarlate", es = "Monasterio Escarlata", pt = "Monastério Escarlate", ru = "Монастырь Алого ордена" },
            how = "drop",
            note = { de = "Ab 37: ebenfalls von Herod.", en = "From 37: also from Herod.", fr = "Dès 37 : également sur Herod.", es = "Desde el 37: también de Herod.", pt = "A partir do 37: também de Herod.", ru = "С 37-го: тоже с Herod." }
          },
          {
            slot = "SHOULDER",
            item = 7718,
            place = { de = "Scharlachrotes Kloster", en = "Scarlet Monastery", fr = "Monastère écarlate", es = "Monasterio Escarlata", pt = "Monastério Escarlate", ru = "Монастырь Алого ордена" },
            how = "drop",
            note = { de = "Ab 37: ebenfalls von Herod.", en = "From 37: also from Herod.", fr = "Dès 37 : également sur Herod.", es = "Desde el 37: también de Herod.", pt = "A partir do 37: também de Herod.", ru = "С 37-го: тоже с Herod." }
          }
        }
      },
      {
        level = 60,
        title = { de = "Vor dem Schlachtzug: Vergeltung (Stufe 60)", en = "Pre-raid: Retribution (level 60)", fr = "Avant les raids : Vindicte (niveau 60)", es = "Antes de banda: Reprensión (nivel 60)", pt = "Pré-raide: Retribuição (nível 60)", ru = "До рейдов: «Воздаяние» (60 уровень)" },
        items = {
          {
            slot = "HEAD",
            item = 12640,
            alt = { 250599 },
            how = "craft",
            note = { de = "Schmiedekunst. Fast gleich gut: Bruchfester Helm, ebenfalls Schmiedekunst.", en = "Blacksmithing. Nearly as good: Stalwart Helm, also Blacksmithing.", fr = "Forge. Presque aussi bon : Heaume infrangible, forge également.", es = "Herrería. Casi igual de bueno: Yelmo incondicional, también de herrería.", pt = "Ferraria. Quase tão bom: Elmo Impávido, também de ferraria.", ru = "Кузнечное дело. Почти так же хорош Стойкий шлем, тоже кузнечное дело." }
          },
          {
            slot = "NECK",
            item = 22403,
            place = { de = "Stratholme", en = "Stratholme", fr = "Stratholme", es = "Stratholme", pt = "Stratholme", ru = "Стратхольм" },
            how = "drop",
            note = { de = "Beute von Kanonenmeister Willey.", en = "Dropped by Cannon Master Willey.", fr = "Butin du Maître canonnier Willey.", es = "Botín del Cañonero Jefe Willey.", pt = "Saque do Mestre de Canhões Gualter.", ru = "Добыча с босса «Мастер-канонир Вилли»." }
          },
          {
            slot = "SHOULDER",
            item = 226969,
            how = "quest",
            note = { de = "Teil 3 der Set-Questreihe: wertet Schultern, Stiefel und Beinplatten des Dungeon-Sets 1 auf (Teile aus Dungeons ab Stufe 55).", en = "Part 3 of the set quest chain: upgrades the shoulders, boots and legplates of dungeon set 1 (pieces from level 55+ dungeons).", fr = "Partie 3 de la suite de quêtes de l’ensemble : améliore épaules, bottes et jambières de l’ensemble de donjon 1 (pièces des donjons de niveau 55+).", es = "Parte 3 de la cadena del conjunto: mejora hombreras, botas y quijotes del conjunto de mazmorra 1 (piezas de mazmorras de nivel 55+).", pt = "Parte 3 da série de missões do conjunto: melhora ombreiras, botas e perneiras do conjunto de masmorra 1 (peças de masmorras de nível 55+).", ru = "Часть 3 цепочки комплекта: улучшает наплечники, сапоги и поножи подземельного комплекта 1 (вещи из подземелий от 55-го уровня)." }
          },
          {
            slot = "BACK",
            item = 272411,
            place = { de = "Schlingendorntal", en = "Stranglethorn Vale", fr = "Vallée de Strangleronce", es = "Vega de Tuercespina", pt = "Selva do Espinhaço", ru = "Тернистая долина" },
            how = "vendor",
            note = { de = "75 Angelaufener Real aus Undermine bei „Pix Xizzix“ (zu prüfen). Die Münzen geben Bosse in Dungeons ab Stufe 50, jeder höchstens einmal am Tag.", en = "75 Tarnished Undermine Real from “Pix Xizzix”. Bosses in level 50+ dungeons drop the coins, each at most once a day.", fr = "75 Réal de Terremine terni chez « Pix Xizzix » (à vérifier). Les boss des donjons de niveau 50+ donnent ces pièces, chacun au plus une fois par jour.", es = "75 Real deslustrado de Minahonda con «Pix Xizzix» (por comprobar). Los jefes de mazmorras de nivel 50+ dan las monedas, cada uno como mucho una vez al día.", pt = "75 Real da Inframina Desgastado com “Pix Xizzix” (a verificar). Chefes de masmorras de nível 50+ dão as moedas, cada um no máximo uma vez por dia.", ru = "75 Потускневший реал Нижней шахты у «Pix Xizzix» (требует проверки). Монеты дают боссы подземелий от 50-го уровня, каждый не чаще раза в день." }
          },
          {
            slot = "CHEST",
            item = 252484,
            alt = { 226973 },
            how = "craft",
            note = { de = "Lederverarbeitung. Gleichwertig: die Alternative, der Brustpanzer aus Teil 4 der Set-Questreihe.", en = "Leatherworking. Equal choice: the alternative, the breastplate from part 4 of the set quest chain.", fr = "Travail du cuir. Équivalent : l’alternative, le plastron de la partie 4 de la suite de quêtes de l’ensemble.", es = "Peletería. Equivalente: la alternativa, la coraza de la parte 4 de la cadena del conjunto.", pt = "Couraria. Equivalente: a alternativa, o peitoral da parte 4 da série de missões do conjunto.", ru = "Кожевничество. Равноценно: альтернатива — кираса из части 4 цепочки комплекта." }
          },
          {
            slot = "WRIST",
            item = 226970,
            how = "quest",
            note = { de = "Teil 1 der Set-Questreihe: wertet die Armschienen des Dungeon-Sets 1 auf.", en = "Part 1 of the set quest chain: upgrades the bracers of dungeon set 1.", fr = "Partie 1 de la suite de quêtes de l’ensemble : améliore les brassards de l’ensemble de donjon 1.", es = "Parte 1 de la cadena del conjunto: mejora los brazales del conjunto de mazmorra 1.", pt = "Parte 1 da série de missões do conjunto: melhora as braçadeiras do conjunto de masmorra 1.", ru = "Часть 1 цепочки комплекта: улучшает наручи подземельного комплекта 1." }
          },
          {
            slot = "HANDS",
            item = 226975,
            how = "quest",
            note = { de = "Teil 2 der Set-Questreihe: wertet Gürtel und Handschuhe des Dungeon-Sets 1 auf.", en = "Part 2 of the set quest chain: upgrades the belt and gauntlets of dungeon set 1.", fr = "Partie 2 de la suite de quêtes de l’ensemble : améliore ceinture et gantelets de l’ensemble de donjon 1.", es = "Parte 2 de la cadena del conjunto: mejora cinturón y guanteletes del conjunto de mazmorra 1.", pt = "Parte 2 da série de missões do conjunto: melhora cinto e manoplas do conjunto de masmorra 1.", ru = "Часть 2 цепочки комплекта: улучшает пояс и рукавицы подземельного комплекта 1." }
          },
          {
            slot = "WAIST",
            item = 226971,
            alt = { 272404 },
            how = "quest",
            note = { de = "Ebenfalls Teil 2. Ohne Set: Gürtel des Verteidigers für 100 Angelaufener Real aus Undermine.", en = "Also part 2. Without the set: Vindicator's Belt for 100 Tarnished Undermine Real.", fr = "Partie 2 également. Sans l’ensemble : Ceinture de redresseur de torts pour 100 Réal de Terremine terni.", es = "También parte 2. Sin el conjunto: Cinturón de vindicador por 100 Real deslustrado de Minahonda.", pt = "Também parte 2. Sem o conjunto: Cinto do Vindicante por 100 Real da Inframina Desgastado.", ru = "Тоже часть 2. Без комплекта: Пояс воздаятеля за 100 Потускневший реал Нижней шахты." }
          },
          {
            slot = "LEGS",
            item = 252606,
            alt = { 13498 },
            how = "craft",
            note = { de = "Lederverarbeitung. Alternative: Beute von Goraluk Anvilcrack in Blackrockspitze (zu prüfen).", en = "Leatherworking. Alternative: dropped by Goraluk Anvilcrack in Blackrock Spire.", fr = "Travail du cuir. Alternative : butin de Goraluk Anvilcrack dans Pic Rochenoire (à vérifier).", es = "Peletería. Alternativa: botín de Goraluk Anvilcrack en Cumbre de Roca Negra (por comprobar).", pt = "Couraria. Alternativa: saque de Goraluk Anvilcrack em Pico da Rocha Negra (a verificar).", ru = "Кожевничество. Альтернатива: добыча с Goraluk Anvilcrack в Вершина Черной горы (требует проверки)." }
          },
          {
            slot = "FEET",
            item = 226974,
            how = "quest",
            note = { de = "Teil 3 der Set-Questreihe, zusammen mit den Schultern.", en = "Part 3 of the set quest chain, together with the shoulders.", fr = "Partie 3 de la suite de quêtes de l’ensemble, avec les épaules.", es = "Parte 3 de la cadena del conjunto, junto con las hombreras.", pt = "Parte 3 da série de missões do conjunto, junto com as ombreiras.", ru = "Часть 3 цепочки комплекта, вместе с наплечниками." }
          },
          {
            slot = "FINGER",
            item = 19325,
            how = "reputation",
            note = { de = "Ehrfürchtig bei der Stormpikegarde bzw. beim Frostwolfklan.", en = "Exalted with Stormpike Guard or Frostwolf Clan.", fr = "Exalté auprès de la Garde Foudrepique ou du Clan Loup-de-Givre.", es = "Exaltado con la Guardia de Pico Tormenta o el Clan Lobo Gélido.", pt = "Exaltado com a Guarda de Lançatroz ou o Clã Lobo do Gelo.", ru = "Превознесение у фракции «Стража Грозовой Вершины» или «Клан Северного Волка»." }
          },
          {
            slot = "FINGER",
            item = 272406,
            place = { de = "Schlingendorntal", en = "Stranglethorn Vale", fr = "Vallée de Strangleronce", es = "Vega de Tuercespina", pt = "Selva do Espinhaço", ru = "Тернистая долина" },
            how = "vendor",
            note = { de = "75 Angelaufener Real aus Undermine.", en = "75 Tarnished Undermine Real.", fr = "75 Réal de Terremine terni.", es = "75 Real deslustrado de Minahonda.", pt = "75 Real da Inframina Desgastado.", ru = "75 Потускневший реал Нижней шахты." }
          },
          {
            slot = "TRINKET",
            item = 13965,
            place = { de = "Blackrockspitze", en = "Blackrock Spire", fr = "Pic Rochenoire", es = "Cumbre de Roca Negra", pt = "Pico da Rocha Negra", ru = "Вершина Черной горы" },
            how = "quest",
            note = { de = "Questlohn in Blackrockspitze. Schmuckstücke sind in Forever schwach; etwa fünf gelten als gleich gut, nimm die zwei, die du am leichtesten bekommst.", en = "Quest reward in Blackrock Spire. Trinkets are weak in Forever; about five are equally good, take the two easiest to get.", fr = "Récompense de quête à Pic Rochenoire. Les bijoux sont faibles dans Forever ; environ cinq se valent, prenez les deux plus faciles à obtenir.", es = "Recompensa de misión en Cumbre de Roca Negra. Los abalorios son débiles en Forever; unos cinco valen lo mismo, elige los dos más fáciles.", pt = "Recompensa de missão em Pico da Rocha Negra. Berloques são fracos no Forever; cerca de cinco se equivalem, pegue os dois mais fáceis.", ru = "Награда за задание в Вершина Черной горы. Аксессуары в Forever слабые; около пяти равноценны, берите два самых доступных." }
          },
          {
            slot = "TRINKET",
            item = 272437,
            alt = { 11815, 22321, 19289 },
            place = { de = "Schlingendorntal", en = "Stranglethorn Vale", fr = "Vallée de Strangleronce", es = "Vega de Tuercespina", pt = "Selva do Espinhaço", ru = "Тернистая долина" },
            how = "vendor",
            note = { de = "125 Angelaufener Real aus Undermine. Gleich gut sind die Alternativen aus Blackrocktiefen und Blackrockspitze sowie Dunkelmond-Karte: Maelstrom.", en = "125 Tarnished Undermine Real. The alternatives from Blackrock Depths and Blackrock Spire and Darkmoon Card: Maelstrom are equally good.", fr = "125 Réal de Terremine terni. Les alternatives de Profondeurs de Rochenoire et Pic Rochenoire ainsi que Carte de Sombrelune : Maelström se valent.", es = "125 Real deslustrado de Minahonda. Las alternativas de Profundidades de Roca Negra y Cumbre de Roca Negra y Carta de la Luna Negra: La Vorágine son igual de buenas.", pt = "125 Real da Inframina Desgastado. As alternativas de Abismo Rocha Negra e Pico da Rocha Negra e Carta de Negraluna: Voragem são igualmente boas.", ru = "125 Потускневший реал Нижней шахты. Так же хороши альтернативы из Глубины Черной горы и Вершина Черной горы и Карта Новолуния: Мальстрим." }
          },
          {
            slot = "TWOHAND",
            item = 647,
            alt = { 12583 },
            how = "world",
            note = { de = "Seltener Weltfund, handelbar, mit Abstand die beste Waffe. Günstiger: die Alternative aus Blackrockspitze.", en = "Rare world drop, tradable, clearly the best weapon. Cheaper: the alternative from Blackrock Spire.", fr = "Butin rare du monde, échangeable, nettement la meilleure arme. Moins cher : l’alternative de Pic Rochenoire.", es = "Botín raro del mundo, comerciable y claramente la mejor arma. Más barato: la alternativa de Cumbre de Roca Negra.", pt = "Saque raro do mundo, negociável e claramente a melhor arma. Mais barato: a alternativa de Pico da Rocha Negra.", ru = "Редкая добыча в мире, можно передавать, явно лучшее оружие. Дешевле: альтернатива из Вершина Черной горы." }
          },
          {
            slot = "RELIC",
            item = 23203,
            alt = { 272435 },
            how = "world",
            note = { de = "Seltener Weltfund, handelbar. Günstiger: Buchband des Gesetzes für 50 Angelaufener Real aus Undermine; seit dem Hotfix vom 25. Nov wirkt es auch auf das Richturteil von Siegel des Befehls.", en = "Rare world drop, tradable. Cheaper: Libram of Law for 50 Tarnished Undermine Real; since the 25 Nov hotfix it also affects the Judgement of Seal of Command.", fr = "Butin rare du monde, échangeable. Moins cher : Libram de législation pour 50 Réal de Terremine terni ; depuis le correctif du 25 nov., il agit aussi sur le jugement de Sceau d'autorité.", es = "Botín raro del mundo, comerciable. Más barato: Tratado sobre derecho por 50 Real deslustrado de Minahonda; desde la corrección del 25 de nov. también afecta a la sentencia de Sello de orden.", pt = "Saque raro do mundo, negociável. Mais barato: Incunábulo da Lei por 50 Real da Inframina Desgastado; desde a correção de 25 de nov. também afeta o julgamento de Selo de Comando.", ru = "Редкая добыча в мире, можно передавать. Дешевле: Манускрипт закона за 50 Потускневший реал Нижней шахты; после исправления 25 нояб. он влияет и на Правосудие «Печать повиновения»." }
          }
        }
      },
      {
        level = 60,
        title = { de = "Vor dem Schlachtzug: Heilig (Stufe 60)", en = "Pre-raid: Holy (level 60)", fr = "Avant les raids : Sacré (niveau 60)", es = "Antes de banda: Sagrado (nivel 60)", pt = "Pré-raide: Sagrado (nível 60)", ru = "До рейдов: «Свет» (60 уровень)" },
        items = {
          {
            slot = "HEAD",
            item = 12633,
            alt = { 260212, 252561 },
            how = "craft",
            note = { de = "Schmiedekunst. Ebenso gut: Böser Hut als Questlohn in Azshara; teurer: Lebendige Krone (Lederverarbeitung).", en = "Blacksmithing. Just as good: Bad Hat, a quest reward in Azshara; more expensive: Living Crown (Leatherworking).", fr = "Forge. Tout aussi bon : Mauvais chapeau, récompense de quête en Azshara ; plus cher : Couronne vivante (travail du cuir).", es = "Herrería. Igual de bueno: Sombrero malo, recompensa de misión en Azshara; más caro: Corona viva (peletería).", pt = "Ferraria. Tão bom quanto: Chapéu Ruim, recompensa de missão em Azshara; mais caro: Coroa Viva (couraria).", ru = "Кузнечное дело. Не хуже Дурная шляпа — награда за задание в Азшара; дороже Живая корона (кожевничество)." }
          },
          {
            slot = "NECK",
            item = 18723,
            place = { de = "Stratholme", en = "Stratholme", fr = "Stratholme", es = "Stratholme", pt = "Stratholme", ru = "Стратхольм" },
            how = "drop",
            note = { de = "Beute von Ramstein der Verschlinger.", en = "Dropped by Ramstein the Gorger.", fr = "Butin de Ramstein Grandgosier.", es = "Botín de Ramstein el Empachador.", pt = "Saque de Ramstein, o Devorador.", ru = "Добыча с босса «Рамштайн Ненасытный»." }
          },
          {
            slot = "SHOULDER",
            item = 272855,
            how = "pvp",
            note = { de = "Für Ehre beim PvP-Händler.", en = "For Honor at the PvP vendor.", fr = "Contre de l’honneur chez le vendeur JcJ.", es = "Por honor con el vendedor JcJ.", pt = "Por honra no vendedor JxJ.", ru = "За честь у PvP-торговца." }
          },
          {
            slot = "BACK",
            item = 272413,
            alt = { 18510 },
            place = { de = "Schlingendorntal", en = "Stranglethorn Vale", fr = "Vallée de Strangleronce", es = "Vega de Tuercespina", pt = "Selva do Espinhaço", ru = "Тернистая долина" },
            how = "vendor",
            note = { de = "75 Angelaufener Real aus Undermine bei „Pix Xizzix“ (zu prüfen). Teurer: Balg der Wildnis aus der Lederverarbeitung.", en = "75 Tarnished Undermine Real from “Pix Xizzix”. More expensive: Hide of the Wild from Leatherworking.", fr = "75 Réal de Terremine terni chez « Pix Xizzix » (à vérifier). Plus cher : Peau du Fauve, travail du cuir.", es = "75 Real deslustrado de Minahonda con «Pix Xizzix» (por comprobar). Más caro: Pellejo de las fieras, de peletería.", pt = "75 Real da Inframina Desgastado com “Pix Xizzix” (a verificar). Mais caro: Pelego da Natureza, de couraria.", ru = "75 Потускневший реал Нижней шахты у «Pix Xizzix» (требует проверки). Дороже: Сень Природы из кожевничества." }
          },
          {
            slot = "CHEST",
            item = 280027,
            alt = { 250601 },
            place = { de = "Die Terrasse des Formers", en = "The Shaper's Terrace", fr = "La terrasse du Façonneur", es = "El Bancal del Creador", pt = "O Terraço do Moldador", ru = "Терраса Создателя" },
            how = "drop",
            note = { de = "Beute in Die Terrasse des Formers. Teurer: Erretterbrustplatte (Schmiedekunst).", en = "Drops in The Shaper's Terrace. More expensive: Breastplate of Salvation (Blacksmithing).", fr = "Butin à La terrasse du Façonneur. Plus cher : Cuirasse du salut (forge).", es = "Botín en El Bancal del Creador. Más caro: Coraza de salvación (herrería).", pt = "Saque em O Terraço do Moldador. Mais caro: Peitoral da Salvação (ferraria).", ru = "Добыча в Терраса Создателя. Дороже: Кираса спасения (кузнечное дело)." }
          },
          {
            slot = "WRIST",
            item = 13969,
            place = { de = "Scholomance", en = "Scholomance", fr = "Scholomance", es = "Scholomance", pt = "Scolomântia", ru = "Некроситет" },
            how = "drop",
            note = { de = "Beute von Kirtonos.", en = "Dropped by Kirtonos the Herald.", fr = "Butin de Kirtonos.", es = "Botín de Kirtonos.", pt = "Saque de Kirtonos.", ru = "Добыча с босса «Киртонос»." }
          },
          {
            slot = "HANDS",
            item = 273363,
            how = "pvp",
            note = { de = "Für Ehre beim PvP-Händler.", en = "For Honor at the PvP vendor.", fr = "Contre de l’honneur chez le vendeur JcJ.", es = "Por honor con el vendedor JcJ.", pt = "Por honra no vendedor JxJ.", ru = "За честь у PvP-торговца." }
          },
          {
            slot = "WAIST",
            item = 18327,
            place = { de = "Düsterbruch", en = "Dire Maul", fr = "Hache-tripes", es = "La Masacre", pt = "Gládio Cruel", ru = "Забытый Город" },
            how = "drop",
            note = { de = "Beute von Alzzin der Wildformer.", en = "Dropped by Alzzin the Wildshaper.", fr = "Butin d’Alzzin le Modeleur.", es = "Botín de Alzzin el Formaferal.", pt = "Saque de Azzin, o Selvamorfo.", ru = "Добыча с босса «Алззин Перевертень»." }
          },
          {
            slot = "LEGS",
            item = 18386,
            alt = { 250600 },
            place = { de = "Düsterbruch", en = "Dire Maul", fr = "Hache-tripes", es = "La Masacre", pt = "Gládio Cruel", ru = "Забытый Город" },
            how = "drop",
            note = { de = "Beute von Illyanna Rabeneiche. Teurer: Märtyrerbeinplatten (Schmiedekunst).", en = "Dropped by Illyanna Ravenoak. More expensive: Martyr's Legplates (Blacksmithing).", fr = "Butin d’Illyanna Corvichêne. Plus cher : Cuissards de martyr (forge).", es = "Botín de Illyanna Roblecuervo. Más caro: Quijotes de mártir (herrería).", pt = "Saque de Illyanna Corvalho. Mais caro: Coxotes do Mártir (ferraria).", ru = "Добыча с босса «Иллиана Воронья Ольха». Дороже: Ножные латы мученика (кузнечное дело)." }
          },
          {
            slot = "FEET",
            item = 13954,
            place = { de = "Stratholme", en = "Stratholme", fr = "Stratholme", es = "Stratholme", pt = "Stratholme", ru = "Стратхольм" },
            how = "drop",
            note = { de = "Beute von Steinbuckel.", en = "Dropped by Stonespine.", fr = "Butin d’Échine-de-pierre.", es = "Botín de Pidrespina.", pt = "Saque de Petrespáduas.", ru = "Добыча с босса «Каменный Гребень»." }
          },
          {
            slot = "FINGER",
            item = 22334,
            place = { de = "Stratholme", en = "Stratholme", fr = "Stratholme", es = "Stratholme", pt = "Stratholme", ru = "Стратхольм" },
            how = "drop",
            note = { de = "Zufallsbeute in Stratholme.", en = "Random drop in Stratholme.", fr = "Butin aléatoire à Stratholme.", es = "Botín aleatorio en Stratholme.", pt = "Saque aleatório em Stratholme.", ru = "Случайная добыча в Стратхольм." }
          },
          {
            slot = "FINGER",
            item = 16058,
            place = { de = "Westliche Pestländer", en = "Western Plaguelands", fr = "Maleterres de l’ouest", es = "Tierras de la Peste del Oeste", pt = "Terras Pestilentas Ocidentais", ru = "Западные Чумные земли" },
            how = "quest",
            note = { de = "Questlohn „In den Träumen“.", en = "Reward of the quest “In Dreams”.", fr = "Récompense de la quête « En rêves ».", es = "Recompensa de la misión «In Dreams» (por comprobar).", pt = "Recompensa da missão “In Dreams” (a verificar).", ru = "Награда за задание «In Dreams» (требует проверки)." }
          },
          {
            slot = "TRINKET",
            item = 272439,
            place = { de = "Schlingendorntal", en = "Stranglethorn Vale", fr = "Vallée de Strangleronce", es = "Vega de Tuercespina", pt = "Selva do Espinhaço", ru = "Тернистая долина" },
            how = "vendor",
            note = { de = "125 Angelaufener Real aus Undermine.", en = "125 Tarnished Undermine Real.", fr = "125 Réal de Terremine terni.", es = "125 Real deslustrado de Minahonda.", pt = "125 Real da Inframina Desgastado.", ru = "125 Потускневший реал Нижней шахты." }
          },
          {
            slot = "TRINKET",
            item = 11819,
            place = { de = "Blackrocktiefen", en = "Blackrock Depths", fr = "Profondeurs de Rochenoire", es = "Profundidades de Roca Negra", pt = "Abismo Rocha Negra", ru = "Глубины Черной горы" },
            how = "drop",
            note = { de = "Beute von Golemlord Argelmach.", en = "Dropped by Golem Lord Argelmach.", fr = "Butin du Seigneur golem Argelmach.", es = "Botín del Señor gólem Argelmach.", pt = "Saque do Lorde Golem Argelmach.", ru = "Добыча с босса «Повелитель големов Аргелмах»." }
          },
          {
            slot = "TWOHAND",
            item = 18717,
            place = { de = "Stratholme", en = "Stratholme", fr = "Stratholme", es = "Stratholme", pt = "Stratholme", ru = "Стратхольм" },
            how = "drop",
            note = { de = "Beute vom Endboss Balnazzar. Alternative mit Schildhand: ein Einhandstreitkolben aus Stratholme mit Kranz des Lebensspenders vom Händler.", en = "Dropped by the final boss Balnazzar (Grand Crusader Dathrohan). Alternative with an off-hand: a one-handed mace from Stratholme with Lei of the Lifegiver from a vendor.", fr = "Butin du boss final Balnazzar. Alternative avec main gauche : une masse à une main de Stratholme avec Lei du Donneur de vie chez un vendeur.", es = "Botín del jefe final Balnazzar. Alternativa con mano izquierda: una maza de una mano de Stratholme con Leu del Vivificador de un vendedor.", pt = "Saque do chefe final Balnazzar. Alternativa com mão secundária: uma maça de uma mão de Stratholme com Flores do Vivificador de um vendedor.", ru = "Добыча с последнего босса «Балназзар». Вариант с левой рукой: одноручная булава из Стратхольм и Гирлянда Жизнедателя у торговца." }
          },
          {
            slot = "RELIC",
            item = 272436,
            alt = { 279248 },
            place = { de = "Schlingendorntal", en = "Stranglethorn Vale", fr = "Vallée de Strangleronce", es = "Vega de Tuercespina", pt = "Selva do Espinhaço", ru = "Тернистая долина" },
            how = "vendor",
            note = { de = "50 Angelaufener Real aus Undermine. Teurer: Buchband der Infusion aus der Verzauberkunst.", en = "50 Tarnished Undermine Real. More expensive: Libram of Infusion from Enchanting.", fr = "50 Réal de Terremine terni. Plus cher : Libram d’imprégnation, enchantement.", es = "50 Real deslustrado de Minahonda. Más caro: Tratado sobre infusión, de encantamiento.", pt = "50 Real da Inframina Desgastado. Mais caro: Incunábulo de Infusão, de encantamento.", ru = "50 Потускневший реал Нижней шахты. Дороже: Манускрипт вливания из наложения чар." }
          }
        }
      }
    },
    sources = { "Method", "Wowhead", "Warcraft Tavern", "Icy Veins", "Blizzard" }
  }
})
