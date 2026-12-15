-- Mentor Forever: edition 2 of the built-in guide mage-frost-standard, kept so players can stay on it.
-- Written by tools/guides/archive_guide.py from MentorForever_Mage/Guide.lua; do not edit by hand.
MentorForever.RegisterArchivedGuide({
  format = "mentor-guide",
  version = 1,
  id = "mage-frost-standard",
  class = "MAGE",
  title = { de = "Magier: Frost 1–60", en = "Mage: Frost 1–60", fr = "Mage : Givre 1–60", es = "Mago: Escarcha 1–60", pt = "Mago: Gelo 1–60", ru = "Маг: лед 1–60" },
  author = "Mentor Forever",
  updated = "2026-12-08",
  game = "1.60.1.71139", -- rule W2: game version this guide is based on
  edition = 2,
  talents = {
    {
      key = "ifb",
      tree = 3,
      row = 1,
      col = 2,
      max = 5,
      name = { de = "Verbesserter Frostblitz", en = "Improved Frostbolt", fr = "Eclair de givre amélioré", es = "Descarga de Escarcha mejorada", pt = "Seta de Gelo Aprimorada", ru = "Улучшенная ледяная стрела" },
      spell = 11070,
      note = { de = "-0,1 Sek. Zauberzeit für Frostblitz pro Rang (5/5: -0,5 Sek.). Frostblitz bleibt bis 60 dein Hauptzauber.", en = "-0.1 sec cast time for Frostbolt per rank (5/5: -0.5 sec). Frostbolt stays your main spell until 60.", fr = "-0,1 s d’incantation pour Eclair de givre par rang (5/5 : -0,5 s). Eclair de givre reste votre sort principal jusqu’à 60.", es = "-0,1 s de lanzamiento para Descarga de Escarcha por rango (5/5: -0,5 s). Descarga de Escarcha sigue siendo tu hechizo principal hasta el 60.", pt = "-0,1 s de conjuração para Seta de Gelo por grau (5/5: -0,5 s). Seta de Gelo continua seu feitiço principal até o 60.", ru = "-0,1 сек. применения «Ледяная стрела» за ранг (5/5: -0,5 сек.). «Ледяная стрела» остается главным заклинанием до 60-го." }
    },
    {
      key = "prec",
      tree = 3,
      row = 1,
      col = 3,
      max = 3,
      name = { de = "Präzision", en = "Precision", fr = "Précision", es = "Precisión", pt = "Precisão", ru = "Точность" },
      spell = 29438,
      note = { de = "+2 % Trefferchance pro Rang für alle Zauber (3/3: +6 %). Ein verfehlter Zauber kostet Mana und bringt gar nichts.", en = "+2% hit chance per rank for all spells (3/3: +6%). A missed spell costs Mana and does nothing at all.", fr = "+2 % de chances de toucher par rang pour tous les sorts (3/3 : +6 %). Un sort raté coûte du mana et ne fait rien.", es = "+2 % de prob. de golpe por rango para todos los hechizos (3/3: +6 %). Un hechizo fallado cuesta maná y no hace nada.", pt = "+2% de chance de acerto por grau para todos os feitiços (3/3: +6%). Um feitiço que erra custa mana e não faz nada.", ru = "+2% к меткости за ранг для всех заклинаний (3/3: +6%). Промах стоит маны и ничего не дает." }
    },
    {
      key = "fbite",
      tree = 3,
      row = 2,
      col = 2,
      max = 3,
      name = { de = "Erfrierung", en = "Frostbite", fr = "Morsure de givre", es = "Mordiescarcha", pt = "Queimadura de Frio", ru = "Обморожение" },
      spell = 11071,
      note = { de = "5 % Chance pro Rang (3/3: 15 %), dass deine Kälteeffekte das Ziel 5 Sek. einfrieren. Eingefrorene Ziele sind das Futter für Eislanze und Zertrümmern.", en = "5% chance per rank (3/3: 15%) that your chill effects freeze the target for 5 sec. Frozen targets feed Ice Lance and Shatter.", fr = "5 % de chances par rang (3/3 : 15 %) que vos effets de froid gèlent la cible pendant 5 s. Les cibles gelées nourrissent Javelot de glace et Fracasser.", es = "5 % de prob. por rango (3/3: 15 %) de que tus efectos de frío congelen al objetivo 5 s. Los objetivos congelados alimentan Lanza de hielo y Trizar.", pt = "5% de chance por grau (3/3: 15%) de seus efeitos de frio congelarem o alvo por 5 s. Alvos congelados alimentam Lança de Gelo e Estilhaçar.", ru = "5% за ранг (3/3: 15%), что эффекты холода заморозят цель на 5 сек. Замороженные цели — пища для «Ледяное копье» и «Обледенение»." }
    },
    {
      key = "il",
      tree = 3,
      row = 3,
      col = 3,
      max = 1,
      name = { de = "Eislanze", en = "Ice Lance", fr = "Javelot de glace", es = "Lanza de hielo", pt = "Lança de Gelo", ru = "Ледяное копье" },
      spell = 1312002,
      note = { de = "Rang 1: 28–32 Frostschaden, gegen eingefrorene Ziele 300 % mehr; 8 Sek. Abklingzeit, geteilt mit Feuerschlag. Der größte Sprung beim Schaden gegen ein Ziel. Für die 3. Reihe brauchst du 10 Punkte: 5 + 3 + 2.", en = "Rank 1: 28–32 Frost damage, 300% more against frozen targets; 8 sec cooldown shared with Fire Blast. The biggest jump in single-target damage. Row 3 needs 10 points: 5 + 3 + 2.", fr = "Rang 1 : 28–32 points de dégâts de Givre, 300 % de plus contre les cibles gelées ; 8 s de recharge, partagée avec Trait de feu. Le plus gros bond de dégâts sur une cible. La rangée 3 demande 10 points : 5 + 3 + 2.", es = "Rango 1: 28–32 de daño de Escarcha, un 300 % más contra objetivos congelados; 8 s de reutilización, compartida con Explosión de Fuego. El mayor salto de daño a un objetivo. La fila 3 pide 10 puntos: 5 + 3 + 2.", pt = "Grau 1: 28–32 de dano de Gelo, 300% a mais contra alvos congelados; 8 s de recarga, compartilhada com Impacto de Fogo. O maior salto de dano em alvo único. A linha 3 exige 10 pontos: 5 + 3 + 2.", ru = "Ранг 1: 28–32 ед. урона от магии льда, по замороженным на 300% больше; восстановление 8 сек., общее с «Огненный взрыв». Самый большой скачок урона по одной цели. Для 3-го ряда нужно 10 очков: 5 + 3 + 2." }
    },
    {
      key = "ish",
      tree = 3,
      row = 2,
      col = 1,
      max = 5,
      name = { de = "Eissplitter", en = "Ice Shards", fr = "Eclats de glace", es = "Fragmentos de hielo", pt = "Estilhaços de Gelo", ru = "Ледяные осколки" },
      spell = 11207,
      note = { de = "+20 % Bonus auf den kritischen Schaden deiner Frostzauber pro Rang (5/5: +100 %). Früh nur 3 Punkte, den Rest nach Zertrümmern und Eisige Finger.", en = "+20% bonus to the critical damage of your Frost spells per rank (5/5: +100%). Only 3 points early, the rest after Shatter and Fingers of Frost.", fr = "+20 % de bonus aux dégâts critiques de vos sorts de Givre par rang (5/5 : +100 %). Seulement 3 points au début, le reste après Fracasser et Doigts de givre.", es = "+20 % de bonificación al daño crítico de tus hechizos de Escarcha por rango (5/5: +100 %). Solo 3 puntos al principio, el resto tras Trizar y Dedos de Escarcha.", pt = "+20% de bônus no dano crítico dos seus feitiços de Gelo por grau (5/5: +100%). Só 3 pontos no início, o resto depois de Estilhaçar e Dedos Glaciais.", ru = "+20% к критическому урону заклинаний льда за ранг (5/5: +100%). Сначала только 3 очка, остальное после «Обледенение» и «Ледяные пальцы»." }
    },
    {
      key = "ib",
      tree = 3,
      row = 4,
      col = 2,
      max = 1,
      name = { de = "Eisblock", en = "Ice Block", fr = "Bloc de glace", es = "Bloqueo de hielo", pt = "Bloco de Gelo", ru = "Ледяная глыба" },
      spell = 11958,
      note = { de = "10 Sek. immun gegen alle Angriffe, 5 Min. Abklingzeit. Dein erster Notfallknopf.", en = "Immune to all attacks for 10 sec, 5 min cooldown. Your first emergency button.", fr = "Insensible à toutes les attaques pendant 10 s, 5 min de recharge. Votre premier bouton d’urgence.", es = "Inmune a todos los ataques durante 10 s, 5 min de reutilización. Tu primer botón de emergencia.", pt = "Imune a todos os ataques por 10 s, recarga de 5 min. Seu primeiro botão de emergência.", ru = "10 сек. неуязвимости ко всем атакам, восстановление 5 мин. Ваша первая кнопка на крайний случай." }
    },
    {
      key = "shat",
      tree = 3,
      row = 4,
      col = 4,
      max = 3,
      name = { de = "Zertrümmern", en = "Shatter", fr = "Fracasser", es = "Trizar", pt = "Estilhaçar", ru = "Обледенение" },
      spell = 11170,
      note = { de = "+17 / 33 / 50 % kritische Trefferchance gegen eingefrorene Ziele (3/3: +50 %). Mit Eisige Finger der Kern deines Schadens.", en = "+17 / 33 / 50% critical strike chance against frozen targets (3/3: +50%). Together with Fingers of Frost the core of your damage.", fr = "+17 / 33 / 50 % de chances de critique contre les cibles gelées (3/3 : +50 %). Avec Doigts de givre, le cœur de vos dégâts.", es = "+17 / 33 / 50 % de prob. de crítico contra objetivos congelados (3/3: +50 %). Con Dedos de Escarcha, el núcleo de tu daño.", pt = "+17 / 33 / 50% de chance de crítico contra alvos congelados (3/3: +50%). Com Dedos Glaciais, o núcleo do seu dano.", ru = "+17 / 33 / 50% к шансу крита по замороженным целям (3/3: +50%). Вместе с «Ледяные пальцы» — основа вашего урона." }
    },
    {
      key = "fof",
      tree = 3,
      row = 5,
      col = 3,
      max = 2,
      name = { de = "Eisige Finger", en = "Fingers of Frost", fr = "Doigts de givre", es = "Dedos de Escarcha", pt = "Dedos Glaciais", ru = "Ледяные пальцы" },
      spell = 400647,
      note = { de = "15 % Chance aus deinen Kälteeffekten: 15 Sek. lang wirkt dein nächster Zauber (2/2: die nächsten zwei) so, als wäre das Ziel eingefroren. Ideal für Eislanze.", en = "15% chance from your chill effects: for 15 sec your next spell (2/2: next two) acts as if the target were frozen. Ideal for Ice Lance.", fr = "15 % de chances via vos effets de froid : pendant 15 s, votre prochain sort (2/2 : les deux prochains) agit comme si la cible était gelée. Idéal pour Javelot de glace.", es = "15 % de prob. con tus efectos de frío: durante 15 s tu siguiente hechizo (2/2: los dos siguientes) actúa como si el objetivo estuviera congelado. Ideal para Lanza de hielo.", pt = "15% de chance com seus efeitos de frio: por 15 s seu próximo feitiço (2/2: os dois próximos) age como se o alvo estivesse congelado. Ideal para Lança de Gelo.", ru = "15% от эффектов холода: 15 сек. следующее заклинание (2/2: два следующих) действует так, будто цель заморожена. Идеально для «Ледяное копье»." }
    },
    {
      key = "icoc",
      tree = 3,
      row = 5,
      col = 1,
      max = 3,
      name = { de = "Verbesserter Kältekegel", en = "Improved Cone of Cold", fr = "Cône de froid amélioré", es = "Cono de frío mejorado", pt = "Cone de Frio Aprimorado", ru = "Улучшенный конус холода" },
      spell = 11190,
      note = { de = "+12 / 23 / 35 % Schaden für Kältekegel. Zusammen mit Winterkälte wird der Kegel zu echtem Schaden.", en = "+12 / 23 / 35% damage for Cone of Cold. Together with Winter's Chill the cone becomes real damage.", fr = "+12 / 23 / 35 % de dégâts pour Cône de froid. Avec Froid hivernal, le cône devient une vraie source de dégâts.", es = "+12 / 23 / 35 % de daño para Cono de frío. Con Escalofrío del invierno, el cono pasa a ser daño de verdad.", pt = "+12 / 23 / 35% de dano para Cone de Frio. Com Calafrio do Inverno, o cone vira dano de verdade.", ru = "+12 / 23 / 35% к урону «Конус холода». С «Зимняя стужа» конус становится настоящим уроном." }
    },
    {
      key = "cs",
      tree = 3,
      row = 5,
      col = 2,
      max = 1,
      name = { de = "Kälteeinbruch", en = "Cold Snap", fr = "Morsure du froid", es = "Mordedura helada", pt = "Ruptura do Gelo", ru = "Холодная хватка" },
      spell = 12472,
      note = { de = "Beendet die Abklingzeiten deiner anderen Frostzauber, 10 Min. Abklingzeit: ein zweiter Eisblock, eine zweite Frostnova oder ein zweiter Kältekegel.", en = "Ends the cooldowns of your other Frost spells, 10 min cooldown: a second Ice Block, Frost Nova or Cone of Cold.", fr = "Met fin aux temps de recharge de vos autres sorts de Givre, 10 min de recharge : un second Bloc de glace, Nova de givre ou Cône de froid.", es = "Termina las reutilizaciones de tus otros hechizos de Escarcha, 10 min de reutilización: un segundo Bloqueo de hielo, Nova de Escarcha o Cono de frío.", pt = "Encerra as recargas dos seus outros feitiços de Gelo, recarga de 10 min: um segundo Bloco de Gelo, Nova Congelante ou Cone de Frio.", ru = "Завершает восстановление других заклинаний льда, восстановление 10 мин.: второй «Ледяная глыба», «Кольцо льда» или «Конус холода»." }
    },
    {
      key = "wc",
      tree = 3,
      row = 6,
      col = 3,
      max = 5,
      name = { de = "Winterkälte", en = "Winter's Chill", fr = "Froid hivernal", es = "Escalofrío del invierno", pt = "Calafrio do Inverno", ru = "Зимняя стужа" },
      spell = 11180,
      note = { de = "20 % Chance pro Rang (5/5: 100 %), dass Frostblitz oder eine Eislanze mit Eisige Finger einen Stapel hinterlässt (bis 5): Der nächste Kältekegel macht +20 % Schaden und erhält je Stapel +7 % Zauberschaden. Für die 6. Reihe brauchst du 25 Punkte im Baum.", en = "20% chance per rank (5/5: 100%) that Frostbolt or an Ice Lance with Fingers of Frost leaves a stack (up to 5): the next Cone of Cold deals +20% damage and gains +7% Spell Damage per stack. Row 6 needs 25 points in the tree.", fr = "20 % de chances par rang (5/5 : 100 %) que Eclair de givre ou un Javelot de glace avec Doigts de givre laisse un cumul (jusqu’à 5) : le prochain Cône de froid inflige +20 % de dégâts et gagne +7 % de dégâts des sorts par cumul. La rangée 6 demande 25 points dans l’arbre.", es = "20 % de prob. por rango (5/5: 100 %) de que Descarga de Escarcha o una Lanza de hielo con Dedos de Escarcha deje una acumulación (hasta 5): el siguiente Cono de frío hace +20 % de daño y gana +7 % de daño con hechizos por acumulación. La fila 6 pide 25 puntos en el árbol.", pt = "20% de chance por grau (5/5: 100%) de Seta de Gelo ou uma Lança de Gelo com Dedos Glaciais deixar um acúmulo (até 5): o próximo Cone de Frio causa +20% de dano e ganha +7% de dano mágico por acúmulo. A linha 6 exige 25 pontos na árvore.", ru = "20% за ранг (5/5: 100%), что «Ледяная стрела» или «Ледяное копье» с «Ледяные пальцы» оставит эффект (до 5): следующий «Конус холода» наносит +20% урона и получает +7% урона от заклинаний за каждый эффект. Для 6-го ряда нужно 25 очков в ветке." }
    },
    {
      key = "ibar",
      tree = 3,
      row = 7,
      col = 2,
      max = 1,
      name = { de = "Eisbarriere", en = "Ice Barrier", fr = "Barrière de glace", es = "Barrera de hielo", pt = "Barreira de Gelo", ru = "Ледяная преграда" },
      spell = 11426,
      note = { de = "Schild, Rang 1 fängt 447 Schaden ab; dazu 1 Min. lang +15 % Frostschaden und weitere +5 %, solange der Schild hält, und Treffer verzögern deine Zauber nicht. Schutz und Schaden in einem.", en = "Shield, rank 1 absorbs 447 damage; plus +15% Frost damage for 1 min and another +5% while the shield holds, and hits do not delay your casts. Protection and damage in one.", fr = "Bouclier, le rang 1 absorbe 447 points de dégâts ; en plus +15 % de dégâts de Givre pendant 1 min et +5 % supplémentaires tant que le bouclier tient, et les coups ne retardent pas vos sorts. Protection et dégâts à la fois.", es = "Escudo; el rango 1 absorbe 447 de daño; además +15 % de daño de Escarcha durante 1 min y otro +5 % mientras dure el escudo, y los golpes no retrasan tus hechizos. Protección y daño a la vez.", pt = "Escudo; o grau 1 absorve 447 de dano; além disso +15% de dano de Gelo por 1 min e mais +5% enquanto o escudo durar, e golpes não atrasam seus feitiços. Proteção e dano juntos.", ru = "Щит, 1-й ранг поглощает 447 ед. урона; плюс 1 мин. +15% к урону от магии льда и еще +5%, пока щит держится, а удары не задерживают заклинания. Защита и урон сразу." }
    },
    {
      key = "ich",
      tree = 1,
      row = 1,
      col = 2,
      max = 5,
      name = { de = "Verbesserte Kanalisierung", en = "Improved Channeling", fr = "Canalisation améliorée", es = "Canalización mejorada", pt = "Canalização Aprimorada", ru = "Улучшенное поддержание" },
      spell = 11237,
      note = { de = "20 % pro Rang (5/5: 100 %), dass Arkane Geschosse durch Schaden nicht verzögert werden; für Arkanschlag und Arkaner Zorn 14 % pro Rang (5/5: 70 %). Die beste Wahl für die 5 Pflichtpunkte der ersten Arkanreihe.", en = "20% per rank (5/5: 100%) that damage does not delay Arcane Missiles; for Arcane Blast and Arcane Wrath 14% per rank (5/5: 70%). The best pick for the 5 mandatory points in the first Arcane row.", fr = "20 % par rang (5/5 : 100 %) que les dégâts ne retardent pas Projectiles des arcanes ; pour Déflagration des arcanes et Colère des arcanes, 14 % par rang (5/5 : 70 %). Le meilleur choix pour les 5 points obligatoires de la première rangée d’Arcanes.", es = "20 % por rango (5/5: 100 %) de que el daño no retrase Misiles Arcanos; para Explosión Arcana y Cólera Arcana, 14 % por rango (5/5: 70 %). La mejor opción para los 5 puntos obligatorios de la primera fila de Arcano.", pt = "20% por grau (5/5: 100%) de o dano não atrasar Mísseis Arcanos; para Impacto Arcano e Ira Arcana, 14% por grau (5/5: 70%). A melhor escolha para os 5 pontos obrigatórios da primeira linha de Arcano.", ru = "20% за ранг (5/5: 100%), что урон не задержит «Чародейские снаряды»; для «Чародейская вспышка» и «Чародейский гнев» 14% за ранг (5/5: 70%). Лучший выбор для 5 обязательных очков в первом ряду тайной магии." }
    },
    {
      key = "ac",
      tree = 1,
      row = 2,
      col = 3,
      max = 5,
      name = { de = "Arkane Konzentration", en = "Arcane Concentration", fr = "Concentration des arcanes", es = "Concentración Arcana", pt = "Concentração Arcana", ru = "Чародейская сосредоточенность" },
      spell = 11213,
      note = { de = "2 % Chance pro Rang (5/5: 10 %), dass dein nächster Zauber kein Mana kostet. Um diese Stufe ist Mana der Engpass.", en = "2% chance per rank (5/5: 10%) that your next spell costs no Mana. Around these levels Mana is the bottleneck.", fr = "2 % de chances par rang (5/5 : 10 %) que votre prochain sort ne coûte pas de mana. À ces niveaux, le mana est le facteur limitant.", es = "2 % de prob. por rango (5/5: 10 %) de que tu siguiente hechizo no cueste maná. A estos niveles el maná es el cuello de botella.", pt = "2% de chance por grau (5/5: 10%) de seu próximo feitiço não custar mana. Nesses níveis a mana é o gargalo.", ru = "2% за ранг (5/5: 10%), что следующее заклинание не потребует маны. На этих уровнях мана — узкое место." }
    },
    {
      key = "mb",
      tree = 1,
      row = 2,
      col = 4,
      max = 2,
      name = { de = "Geschosssalve", en = "Missile Barrage", fr = "Barrage de projectiles", es = "Tromba de misiles", pt = "Salva de Mísseis", ru = "Заградительные стрелы" },
      spell = 400588,
      note = { de = "Nach Arkanschlag 20 / 40 %, nach Frostblitz, Feuerball, Frostfeuerblitz und Arkaner Zorn 10 / 20 % Chance: Die nächsten Arkane Geschosse kosten kein Mana, dauern halb so lang und feuern alle 0,5 Sek. Für Frost zählt vor allem Frostblitz.", en = "After Arcane Blast 20 / 40%, after Frostbolt, Fireball, Frostfire Bolt and Arcane Wrath 10 / 20% chance: the next Arcane Missiles cost no Mana, take half as long and fire every 0.5 sec. For Frost, Frostbolt is what counts.", fr = "Après Déflagration des arcanes 20 / 40 %, après Eclair de givre, Boule de feu, Éclair de givrefeu et Colère des arcanes 10 / 20 % de chances : les prochains Projectiles des arcanes ne coûtent pas de mana, durent moitié moins et tirent toutes les 0,5 s. Pour le Givre, c’est surtout Eclair de givre qui compte.", es = "Tras Explosión Arcana 20 / 40 %, tras Descarga de Escarcha, Bola de Fuego, Descarga de Pirofrío y Cólera Arcana 10 / 20 % de prob.: los siguientes Misiles Arcanos no cuestan maná, duran la mitad y disparan cada 0,5 s. Para Escarcha cuenta sobre todo Descarga de Escarcha.", pt = "Após Impacto Arcano 20 / 40%, após Seta de Gelo, Bola de Fogo, Seta de Fogofrio e Ira Arcana 10 / 20% de chance: os próximos Mísseis Arcanos não custam mana, duram metade e disparam a cada 0,5 s. Para Gelo vale sobretudo Seta de Gelo.", ru = "После «Чародейская вспышка» 20 / 40%, после «Ледяная стрела», «Огненный шар», «Стрела ледяного огня» и «Чародейский гнев» 10 / 20%: следующие «Чародейские снаряды» не тратят ману, длятся вдвое меньше и бьют каждые 0,5 сек. Для льда важен прежде всего «Ледяная стрела»." }
    },
    {
      key = "asub",
      tree = 1,
      row = 2,
      col = 1,
      max = 2,
      name = { de = "Arkanes Feingefühl", en = "Arcane Subtlety", fr = "Subtilité des arcanes", es = "Sutileza Arcana", pt = "Subterfúgio Arcano", ru = "Искусные чары" },
      spell = 11210,
      note = { de = "-8 / -15 Widerstand des Ziels gegen alle deine Zauber, -15 / -30 % Bedrohung durch Arkanzauber. Hilft gegen frostresistente Gegner.", en = "-8 / -15 target resistance to all your spells, -15 / -30% threat from Arcane spells. Helps against Frost-resistant enemies.", fr = "-8 / -15 de résistance de la cible à tous vos sorts, -15 / -30 % de menace des sorts d’Arcanes. Utile contre les ennemis résistants au Givre.", es = "-8 / -15 de resistencia del objetivo a todos tus hechizos, -15 / -30 % de amenaza de los hechizos Arcanos. Ayuda contra enemigos resistentes a la Escarcha.", pt = "-8 / -15 de resistência do alvo a todos os seus feitiços, -15 / -30% de ameaça dos feitiços Arcanos. Ajuda contra inimigos resistentes a Gelo.", ru = "-8 / -15 к сопротивлению цели всем вашим заклинаниям, -15 / -30% угрозы от тайной магии. Помогает против врагов с защитой от льда." }
    },
    {
      key = "ab",
      tree = 1,
      row = 3,
      col = 4,
      max = 1,
      name = { de = "Arkanschlag", en = "Arcane Blast", fr = "Déflagration des arcanes", es = "Explosión Arcana", pt = "Impacto Arcano", ru = "Чародейская вспышка" },
      spell = 400574,
      note = { de = "Rang 1: 34–38 Arkanschaden, 1,5 Sek. Zauberzeit. Jeder Stapel gibt dir 12 % deiner Intelligenz als Zauberschaden (bis 4 Stapel, 18 Sek. ab dem ersten Wirken), dafür steigen die Kosten. Das verstärkt auch Frostblitz, Eislanze und die Geschosse aus Geschosssalve.", en = "Rank 1: 34–38 Arcane damage, 1.5 sec cast. Each stack gives you 12% of your Intellect as Spell Damage (up to 4 stacks, 18 sec from the first cast), but the cost rises. This also boosts Frostbolt, Ice Lance and the missiles from Missile Barrage.", fr = "Rang 1 : 34–38 points de dégâts d’Arcanes, 1,5 s d’incantation. Chaque cumul vous donne 12 % de votre Intelligence en dégâts des sorts (jusqu’à 4 cumuls, 18 s après la première incantation), mais le coût augmente. Cela renforce aussi Eclair de givre, Javelot de glace et les projectiles de Barrage de projectiles.", es = "Rango 1: 34–38 de daño Arcano, 1,5 s de lanzamiento. Cada acumulación te da un 12 % de tu Inteligencia como daño con hechizos (hasta 4, 18 s desde el primer lanzamiento), pero sube el coste. Refuerza también Descarga de Escarcha, Lanza de hielo y los misiles de Tromba de misiles.", pt = "Grau 1: 34–38 de dano Arcano, 1,5 s de conjuração. Cada acúmulo dá 12% do seu Intelecto como dano mágico (até 4, 18 s desde a primeira conjuração), mas o custo sobe. Isso também reforça Seta de Gelo, Lança de Gelo e os mísseis de Salva de Mísseis.", ru = "Ранг 1: 34–38 ед. урона от тайной магии, 1,5 сек. применения. Каждый эффект дает 12% интеллекта как урон от заклинаний (до 4 эффектов, 18 сек. с первого применения), зато растет стоимость. Это усиливает и «Ледяная стрела», «Ледяное копье» и ракеты от «Заградительные стрелы»." }
    },
    {
      key = "am",
      tree = 1,
      row = 4,
      col = 3,
      max = 3,
      name = { de = "Arkane Meditation", en = "Arcane Meditation", fr = "Méditation des arcanes", es = "Meditación Arcana", pt = "Meditação Arcana", ru = "Чародейская медитация" },
      spell = 18462,
      note = { de = "17 / 33 / 50 % deiner Manaregeneration laufen beim Zaubern weiter (3/3: 50 %). Weniger Trinkpausen.", en = "17 / 33 / 50% of your Mana regeneration continues while casting (3/3: 50%). Fewer drinking breaks.", fr = "17 / 33 / 50 % de votre régénération de mana continue pendant les incantations (3/3 : 50 %). Moins de pauses pour boire.", es = "El 17 / 33 / 50 % de tu regeneración de maná continúa al lanzar (3/3: 50 %). Menos pausas para beber.", pt = "17 / 33 / 50% da sua regeneração de mana continua ao lançar (3/3: 50%). Menos pausas para beber.", ru = "17 / 33 / 50% восполнения маны продолжается во время применения (3/3: 50%). Меньше перерывов на питье." }
    }
  },
  talentOrder = { "ifb", "ifb", "ifb", "ifb", "ifb", "prec", "prec", "prec", "fbite", "fbite", "il", "fbite", "ish", "ish", "ish", "ib", "shat", "shat", "shat", "ish", "fof", "fof", "icoc", "icoc", "cs", "wc", "wc", "wc", "wc", "wc", "ibar", "icoc", "ish", "ich", "ich", "ich", "ich", "ich", "ac", "ac", "ac", "ac", "ac", "mb", "mb", "asub", "asub", "ab", "am", "am", "am" },
  trainer = {
    {
      level = 1,
      items = {
        {
          ["do"] = "learn",
          spells = { 1459 }
        },
        {
          ["do"] = "learn",
          spells = { 133 }
        },
        {
          ["do"] = "learn",
          spells = { 168 }
        }
      }
    },
    {
      level = 4,
      items = {
        {
          ["do"] = "learn",
          spells = { 5504 }
        },
        {
          ["do"] = "learn",
          spells = { 116 }
        }
      }
    },
    {
      level = 6,
      items = {
        {
          ["do"] = "learn",
          spells = { 587 }
        },
        {
          ["do"] = "learn",
          spells = { 2136 }
        },
        {
          ["do"] = "optional",
          spells = { 143 },
          note = { de = "Frost nutzt Feuerball nur bis Stufe 4, danach übernimmt Frostblitz. Nur lernen, wenn du ihn gegen frostresistente Gegner brauchst.", en = "Frost only uses Fireball until level 4, then Frostbolt takes over. Only learn it if you need it against Frost-resistant enemies.", fr = "Le Givre n’utilise Boule de feu que jusqu’au niveau 4, ensuite Eclair de givre prend le relais. À apprendre seulement contre des ennemis résistants au Givre.", es = "Escarcha solo usa Bola de Fuego hasta el nivel 4; después lo sustituye Descarga de Escarcha. Apréndelo solo si lo necesitas contra enemigos resistentes a la Escarcha.", pt = "Gelo só usa Bola de Fogo até o nível 4; depois Seta de Gelo assume. Aprenda só se precisar contra inimigos resistentes a Gelo.", ru = "Магия льда использует «Огненный шар» только до 4-го уровня, дальше ее заменяет «Ледяная стрела». Изучайте, только если нужен против врагов с защитой от льда." }
        },
        {
          ["do"] = "info",
          note = { de = "Ab 6 lehrt dich der Klassenlehrer außerdem einen neuen Zauber zum Entziffern von Schriftrollen; dazu gehört eine eigene Nebenfertigkeit. Entzifferte Schriftrollen geben dir nützliche Wirkungen.", en = "From 6 the class trainer also teaches a new spell to decipher scrolls; it comes with a secondary skill of its own. Deciphered scrolls give you useful effects.", fr = "Dès 6, le maître de classe enseigne aussi un nouveau sort pour déchiffrer les parchemins ; il s’accompagne d’une compétence secondaire. Les parchemins déchiffrés offrent des effets utiles.", es = "Desde el 6, el instructor de clase enseña también un hechizo nuevo para descifrar pergaminos; viene con una habilidad secundaria propia. Los pergaminos descifrados dan efectos útiles.", pt = "A partir do 6, o instrutor de classe também ensina um feitiço novo para decifrar pergaminhos; ele vem com uma habilidade secundária própria. Pergaminhos decifrados dão efeitos úteis.", ru = "С 6-го учитель класса также обучает новому заклинанию для расшифровки свитков; к нему прилагается отдельный вторичный навык. Расшифрованные свитки дают полезные эффекты." }
        }
      }
    },
    {
      level = 8,
      items = {
        {
          ["do"] = "learn",
          spells = { 5143 }
        },
        {
          ["do"] = "learn",
          spells = { 205 }
        },
        {
          ["do"] = "learn",
          spells = { 118 }
        }
      }
    },
    {
      level = 10,
      items = {
        {
          ["do"] = "learn",
          spells = { 5505 }
        },
        {
          ["do"] = "learn",
          spells = { 7300 }
        },
        {
          ["do"] = "learn",
          spells = { 122 }
        },
        {
          ["do"] = "info",
          note = { de = "Klassenquest: Dein Magierlehrer in Goldhain schickt dich nach Sturmwind; dort bekommst du eine Flasche und füllst sie an einem See im Wald von Elwynn. Belohnung: Kugel oder Stab.", en = "Class quest: your mage trainer in Goldshire sends you to Stormwind City; there you get a flask and fill it at a lake in Elwynn Forest. Reward: orb or staff.", fr = "Quête de classe : votre maître mage de Comté-de-l’Or vous envoie à Hurlevent ; on vous y donne une fiole à remplir dans un lac de Forêt d'Elwynn. Récompense : orbe ou bâton.", es = "Misión de clase: tu instructor de magos de Villadorada te envía a Ciudad de Ventormenta; allí recibes un frasco que llenas en un lago del Bosque de Elwynn. Recompensa: orbe o bastón.", pt = "Missão de classe: seu instrutor de magos em Vila d’Ouro envia você a Ventobravo; lá você recebe um frasco e o enche num lago da Floresta de Elwynn. Recompensa: orbe ou cajado.", ru = "Классовое задание: учитель магов в Златоземье отправляет вас в «Штормград»; там вы получаете флягу и наполняете ее в озере в «Элвиннский лес». Награда: сфера или посох." },
          races = { "HUMAN" }
        },
        {
          ["do"] = "info",
          note = { de = "Klassenquest: Dein Magierlehrer in Kharanos schickt dich nach Ironforge; dann holst du ein Gerät aus einer Werkzeugkiste in einer Hütte in Dun Morogh. Belohnung: Kugel oder Stab.", en = "Class quest: your mage trainer in Kharanos sends you to Ironforge; then you fetch a device from a toolbox in a hut in Dun Morogh. Reward: orb or staff.", fr = "Quête de classe : votre maître mage de Kharanos vous envoie à Forgefer ; vous récupérez ensuite un appareil dans une caisse à outils d’une cabane de Dun Morogh. Récompense : orbe ou bâton.", es = "Misión de clase: tu instructor de magos de Kharanos te envía a Forjaz; luego recoges un aparato de una caja de herramientas en una cabaña de Dun Morogh. Recompensa: orbe o bastón.", pt = "Missão de classe: seu instrutor de magos em Kharanos envia você a Altaforja; depois você pega um aparelho numa caixa de ferramentas numa cabana em Dun Morogh. Recompensa: orbe ou cajado.", ru = "Классовое задание: учитель магов в Караносе отправляет вас в «Стальгорн»; затем вы забираете устройство из ящика с инструментами в хижине в «Дун Морог». Награда: сфера или посох." },
          races = { "GNOME" }
        },
        {
          ["do"] = "info",
          note = { de = "Klassenquest: Dein Magierlehrer in Brill schickt dich nach Undercity; danach sammelst du Blumen auf einem Gehöft in Tirisfal. Belohnung: Kugel oder Stab.", en = "Class quest: your mage trainer in Brill sends you to Undercity; then you gather flowers on a farmstead in Tirisfal Glades. Reward: orb or staff.", fr = "Quête de classe : votre maître mage de Brill vous envoie à Fossoyeuse ; vous cueillez ensuite des fleurs dans une ferme de Clairières de Tirisfal. Récompense : orbe ou bâton.", es = "Misión de clase: tu instructor de magos de Rémol te envía a Entrañas; después recoges flores en una granja de Claros de Tirisfal. Recompensa: orbe o bastón.", pt = "Missão de classe: seu instrutor de magos em Brill envia você a Cidade Baixa; depois você colhe flores numa fazenda em Clareiras de Tirisfal. Recompensa: orbe ou cajado.", ru = "Классовое задание: учитель магов в Брилле отправляет вас в «Подгород»; затем вы собираете цветы на ферме в «Тирисфальские леса». Награда: сфера или посох." },
          races = { "UNDEAD" }
        },
        {
          ["do"] = "info",
          note = { de = "Klassenquest: Ein Magierlehrer in Orgrimmar schickt dich zum Dorf Sen’jin in Durotar; dort zerstörst du vier Ju-Ju-Haufen auf einer Insel vor der Küste. Belohnung: Kugel oder Stab.", en = "Class quest: a mage trainer in Orgrimmar sends you to Sen’jin Village in Durotar; there you destroy four ju-ju heaps on an island off the coast. Reward: orb or staff.", fr = "Quête de classe : un maître mage d’Orgrimmar vous envoie au village de Sen’jin, en Durotar ; vous y détruisez quatre tas de ju-ju sur une île au large. Récompense : orbe ou bâton.", es = "Misión de clase: un instructor de magos de Orgrimmar te envía al poblado Sen’jin, en Durotar; allí destruyes cuatro montones de vudú en una isla frente a la costa. Recompensa: orbe o bastón.", pt = "Missão de classe: um instrutor de magos em Orgrimmar envia você à Vila Sen’jin, em Durotar; lá você destrói quatro montes de vodu numa ilha perto da costa. Recompensa: orbe ou cajado.", ru = "Классовое задание: учитель магов в «Оргриммар» отправляет вас в деревню Сен'джин в «Дуротар»; там вы разрушаете четыре груды джу-джу на острове у берега. Награда: сфера или посох." },
          races = { "ORC", "TROLL" }
        },
        {
          ["do"] = "info",
          note = { de = "Klassenquest auf deiner Startinsel: Du sammelst einen vom Wind durchdrungenen Ast. Belohnung: ein Zauberstab und fünf Elixiere.", en = "Class quest on your starting island: you gather a wind-infused bough. Reward: a wand and five elixirs.", fr = "Quête de classe sur votre île de départ : vous récupérez une branche imprégnée de vent. Récompense : une baguette et cinq élixirs.", es = "Misión de clase en tu isla inicial: recoges una rama imbuida de viento. Recompensa: una varita y cinco elixires.", pt = "Missão de classe na sua ilha inicial: você coleta um galho imbuído de vento. Recompensa: uma varinha e cinco elixires.", ru = "Классовое задание на стартовом острове: вы добываете ветвь, пропитанную ветром. Награда: жезл и пять эликсиров." },
          races = { "SKYBORNE" }
        }
      }
    },
    {
      level = 12,
      items = {
        {
          ["do"] = "learn",
          spells = { 597 }
        },
        {
          ["do"] = "optional",
          spells = { 604 },
          note = { de = "Nur je nach Lage: senkt auch die Heilung, die das Ziel erhält.", en = "Situational only: it also lowers the healing the target receives.", fr = "Seulement selon la situation : réduit aussi les soins reçus par la cible.", es = "Solo según la situación: también reduce la sanación que recibe el objetivo.", pt = "Só conforme a situação: também reduz a cura que o alvo recebe.", ru = "Только по ситуации: снижает и получаемое целью исцеление." }
        },
        {
          ["do"] = "optional",
          spells = { 145 },
          note = { de = "Frost nutzt Feuerball nur bis Stufe 4, danach übernimmt Frostblitz. Nur lernen, wenn du ihn gegen frostresistente Gegner brauchst.", en = "Frost only uses Fireball until level 4, then Frostbolt takes over. Only learn it if you need it against Frost-resistant enemies.", fr = "Le Givre n’utilise Boule de feu que jusqu’au niveau 4, ensuite Eclair de givre prend le relais. À apprendre seulement contre des ennemis résistants au Givre.", es = "Escarcha solo usa Bola de Fuego hasta el nivel 4; después lo sustituye Descarga de Escarcha. Apréndelo solo si lo necesitas contra enemigos resistentes a la Escarcha.", pt = "Gelo só usa Bola de Fogo até o nível 4; depois Seta de Gelo assume. Aprenda só se precisar contra inimigos resistentes a Gelo.", ru = "Магия льда использует «Огненный шар» только до 4-го уровня, дальше ее заменяет «Ледяная стрела». Изучайте, только если нужен против врагов с защитой от льда." }
        },
        {
          ["do"] = "optional",
          spells = { 130 },
          note = { de = "Verbraucht Leichte Feder. Praktisch zur Flucht von Klippen, aber nicht nötig.", en = "Uses up Light Feather. Handy for escaping off cliffs, but not needed.", fr = "Consomme Plume légère. Pratique pour fuir du haut d’une falaise, mais pas indispensable.", es = "Consume Pluma ligera. Práctico para huir saltando de acantilados, pero no necesario.", pt = "Consome Pluma. Prático para fugir pulando de penhascos, mas não necessário.", ru = "Расходует «Легкое перышко». Удобно, чтобы уйти с обрыва, но не обязательно." }
        }
      }
    },
    {
      level = 14,
      items = {
        {
          ["do"] = "learn",
          spells = { 1449 }
        },
        {
          ["do"] = "learn",
          spells = { 1460 }
        },
        {
          ["do"] = "learn",
          spells = { 2137 }
        },
        {
          ["do"] = "learn",
          spells = { 837 }
        }
      }
    },
    {
      level = 15,
      items = {
        {
          ["do"] = "info",
          note = { de = "Klassenquest: Ein Magierlehrer in Sturmwind lässt dich drei Behälter füllen, danach brauchst du 10 Leinenstoff und sechs Edelsteine aus Kisten in einer Mine in Loch Modan. Belohnung: eine Robe.", en = "Class quest: a mage trainer in Stormwind City has you fill three containers, then you need 10 linen cloth and six gems from crates in a mine in Loch Modan. Reward: a robe.", fr = "Quête de classe : une maîtresse mage de Hurlevent vous fait remplir trois réceptacles, puis il vous faut 10 étoffes de lin et six gemmes dans des caisses d’une mine du Loch Modan. Récompense : une robe.", es = "Misión de clase: una instructora de magos de Ciudad de Ventormenta te hace llenar tres contenedores; luego necesitas 10 paños de lino y seis gemas de cajas en una mina de Loch Modan. Recompensa: una túnica.", pt = "Missão de classe: uma instrutora de magos em Ventobravo pede que você encha três recipientes; depois você precisa de 10 tecidos de linho e seis gemas de caixas numa mina em Loch Modan. Recompensa: um manto.", ru = "Классовое задание: учитель магов в «Штормград» просит наполнить три контейнера, затем нужны 10 льняных тканей и шесть самоцветов из ящиков в шахте в «Лок Модан». Награда: одеяние." },
          races = { "GNOME", "HUMAN", "SKYBORNE" }
        },
        {
          ["do"] = "info",
          note = { de = "Klassenquest: Ein Magierlehrer in Undercity lässt dich drei Behälter füllen, danach brauchst du 10 Leinenstoff und sechs Edelsteine von Dalaran-Magiern in Silberwald. Belohnung: eine Robe.", en = "Class quest: a mage trainer in Undercity has you fill three containers, then you need 10 linen cloth and six gems from Dalaran mages in Silverpine Forest. Reward: a robe.", fr = "Quête de classe : une maîtresse mage de Fossoyeuse vous fait remplir trois réceptacles, puis il vous faut 10 étoffes de lin et six gemmes sur des mages de Dalaran de la Forêt des Pins argentés (Silverpine Forest). Récompense : une robe.", es = "Misión de clase: una instructora de magos de Entrañas te hace llenar tres contenedores; luego necesitas 10 paños de lino y seis gemas de magos de Dalaran en el Bosque de Argénteos. Recompensa: una túnica.", pt = "Missão de classe: uma instrutora de magos em Cidade Baixa pede que você encha três recipientes; depois você precisa de 10 tecidos de linho e seis gemas de magos de Dalaran na Floresta de Pinhaprata. Recompensa: um manto.", ru = "Классовое задание: учитель магов в «Подгород» просит наполнить три контейнера, затем нужны 10 льняных тканей и шесть самоцветов с магов Даларана в «Серебряный бор». Награда: одеяние." },
          races = { "ORC", "TROLL", "UNDEAD" }
        }
      }
    },
    {
      level = 16,
      items = {
        {
          ["do"] = "optional",
          spells = { 5144 },
          note = { de = "Bis 53 ohne Nutzen für Frost; erst mit Geschosssalve (Stufe 53) werden Arkane Geschosse wichtig. Ab Rang 6 (Stufe 48) wieder lernen.", en = "No use for Frost until 53; Arcane Missiles only matter once Missile Barrage arrives (level 53). Learn again from rank 6 (level 48).", fr = "Inutile pour le Givre avant 53 ; Projectiles des arcanes ne compte qu’avec Barrage de projectiles (niveau 53). Reprenez l’apprentissage au rang 6 (niveau 48).", es = "Sin uso para Escarcha hasta el 53; Misiles Arcanos solo importa cuando llega Tromba de misiles (nivel 53). Vuelve a aprenderlo desde el rango 6 (nivel 48).", pt = "Sem uso para Gelo até o 53; Mísseis Arcanos só importa quando chega Salva de Mísseis (nível 53). Volte a aprender a partir do grau 6 (nível 48).", ru = "До 53-го магии льда не нужны; «Чародейские снаряды» важны только с «Заградительные стрелы» (53-й уровень). Снова изучайте с 6-го ранга (48-й уровень)." }
        },
        {
          ["do"] = "learn",
          spells = { 2120 }
        }
      }
    },
    {
      level = 18,
      items = {
        {
          ["do"] = "optional",
          spells = { 1008 },
          note = { de = "Nur je nach Lage: verstärkt auch Schadenszauber gegen das Ziel. Kann mehr schaden als nützen.", en = "Situational only: it also strengthens damage spells against the target. Can do more harm than good.", fr = "Seulement selon la situation : renforce aussi les sorts de dégâts contre la cible. Peut nuire plus qu’aider.", es = "Solo según la situación: también refuerza los hechizos de daño contra el objetivo. Puede perjudicar más que ayudar.", pt = "Só conforme a situação: também reforça feitiços de dano contra o alvo. Pode atrapalhar mais que ajudar.", ru = "Только по ситуации: усиливает и вредоносные заклинания против цели. Может навредить больше, чем помочь." }
        },
        {
          ["do"] = "optional",
          spells = { 3140 },
          note = { de = "Frost nutzt Feuerball nur bis Stufe 4, danach übernimmt Frostblitz. Nur lernen, wenn du ihn gegen frostresistente Gegner brauchst.", en = "Frost only uses Fireball until level 4, then Frostbolt takes over. Only learn it if you need it against Frost-resistant enemies.", fr = "Le Givre n’utilise Boule de feu que jusqu’au niveau 4, ensuite Eclair de givre prend le relais. À apprendre seulement contre des ennemis résistants au Givre.", es = "Escarcha solo usa Bola de Fuego hasta el nivel 4; después lo sustituye Descarga de Escarcha. Apréndelo solo si lo necesitas contra enemigos resistentes a la Escarcha.", pt = "Gelo só usa Bola de Fogo até o nível 4; depois Seta de Gelo assume. Aprenda só se precisar contra inimigos resistentes a Gelo.", ru = "Магия льда использует «Огненный шар» только до 4-го уровня, дальше ее заменяет «Ледяная стрела». Изучайте, только если нужен против врагов с защитой от льда." }
        },
        {
          ["do"] = "learn",
          spells = { 475 }
        }
      }
    },
    {
      level = 20,
      items = {
        {
          ["do"] = "learn",
          spells = { 1953 }
        },
        {
          ["do"] = "learn",
          spells = { 10 }
        },
        {
          ["do"] = "learn",
          spells = { 5506 }
        },
        {
          ["do"] = "learn",
          spells = { 12051 }
        },
        {
          ["do"] = "optional",
          spells = { 543 },
          note = { de = "Situativ gegen Gegner mit viel Feuerschaden.", en = "Situational against enemies with heavy Fire damage.", fr = "Selon la situation, contre des ennemis à gros dégâts de Feu.", es = "Situacional contra enemigos con mucho daño de Fuego.", pt = "Situacional contra inimigos com muito dano de Fogo.", ru = "По ситуации против врагов с сильным уроном от огня." }
        },
        {
          ["do"] = "learn",
          spells = { 7301 }
        },
        {
          ["do"] = "learn",
          spells = { 7322 }
        },
        {
          ["do"] = "optional",
          spells = { 1463 },
          note = { de = "Nur für den Notfall: fängt Schaden mit deinem Mana ab, das dir danach fehlt.", en = "Emergencies only: absorbs damage with your Mana, which you then lack.", fr = "Seulement en urgence : absorbe les dégâts avec votre mana, qui vous manque ensuite.", es = "Solo para emergencias: absorbe daño con tu maná, que luego te falta.", pt = "Só para emergências: absorve dano com sua mana, que depois faz falta.", ru = "Только на крайний случай: поглощает урон за счет маны, которой потом не хватает." }
        },
        {
          ["do"] = "learn",
          spells = { 12824 }
        },
        {
          ["do"] = "info",
          note = { de = "Teleportieren: Ironforge gibt es nicht beim Klassenlehrer, sondern beim Portallehrer in der Hauptstadt. Nur für die Allianz. Jeder Portallehrer lehrt nur die Zauber seiner Stadt; dieser steht in Ironforge, meist nahe den Magierlehrern.", en = "Teleport: Ironforge is not sold by the class trainer but by the portal trainer in your capital. Alliance only. Each portal trainer teaches only the spells of his own city; this one is in Ironforge, usually near the mage trainers.", fr = "Téléportation : Forgefer n’est pas vendu par le maître de classe, mais par le maître des portails de votre capitale. Alliance uniquement. Chaque maître des portails n’enseigne que les sorts de sa ville ; celui-ci se trouve à Forgefer, en général près des maîtres mages.", es = "Teletransporte a: Forjaz no lo enseña el instructor de clase, sino el instructor de portales de tu capital. Solo para la Alianza. Cada instructor de portales enseña solo los hechizos de su ciudad; este está en Forjaz, casi siempre cerca de los instructores de magos.", pt = "Teleporte: Altaforja não é ensinado pelo instrutor de classe, e sim pelo instrutor de portais da sua capital. Só para a Aliança. Cada instrutor de portais ensina só os feitiços da própria cidade; este fica em Altaforja, quase sempre perto dos instrutores de magos.", ru = "Телепортация: Стальгорн преподает не учитель класса, а учитель порталов в вашей столице. Только для Альянса. Каждый учитель порталов учит лишь заклинаниям своего города; этот находится в «Стальгорн», обычно рядом с учителями магов." }
        },
        {
          ["do"] = "info",
          note = { de = "Teleportieren: Orgrimmar gibt es nicht beim Klassenlehrer, sondern beim Portallehrer in der Hauptstadt. Nur für die Horde. Jeder Portallehrer lehrt nur die Zauber seiner Stadt; dieser steht in Orgrimmar, meist nahe den Magierlehrern.", en = "Teleport: Orgrimmar is not sold by the class trainer but by the portal trainer in your capital. Horde only. Each portal trainer teaches only the spells of his own city; this one is in Orgrimmar, usually near the mage trainers.", fr = "Téléportation : Orgrimmar n’est pas vendu par le maître de classe, mais par le maître des portails de votre capitale. Horde uniquement. Chaque maître des portails n’enseigne que les sorts de sa ville ; celui-ci se trouve à Orgrimmar, en général près des maîtres mages.", es = "Teletransporte a: Orgrimmar no lo enseña el instructor de clase, sino el instructor de portales de tu capital. Solo para la Horda. Cada instructor de portales enseña solo los hechizos de su ciudad; este está en Orgrimmar, casi siempre cerca de los instructores de magos.", pt = "Teleporte: Orgrimmar não é ensinado pelo instrutor de classe, e sim pelo instrutor de portais da sua capital. Só para a Horda. Cada instrutor de portais ensina só os feitiços da própria cidade; este fica em Orgrimmar, quase sempre perto dos instrutores de magos.", ru = "Телепортация: Оргриммар преподает не учитель класса, а учитель порталов в вашей столице. Только для Орды. Каждый учитель порталов учит лишь заклинаниям своего города; этот находится в «Оргриммар», обычно рядом с учителями магов." }
        },
        {
          ["do"] = "info",
          note = { de = "Teleportieren: Stormwind gibt es nicht beim Klassenlehrer, sondern beim Portallehrer in der Hauptstadt. Nur für die Allianz. Jeder Portallehrer lehrt nur die Zauber seiner Stadt; dieser steht in Sturmwind, meist nahe den Magierlehrern.", en = "Teleport: Stormwind is not sold by the class trainer but by the portal trainer in your capital. Alliance only. Each portal trainer teaches only the spells of his own city; this one is in Stormwind City, usually near the mage trainers.", fr = "Téléportation : Hurlevent n’est pas vendu par le maître de classe, mais par le maître des portails de votre capitale. Alliance uniquement. Chaque maître des portails n’enseigne que les sorts de sa ville ; celui-ci se trouve à Hurlevent, en général près des maîtres mages.", es = "Teletransporte a: Ventormenta no lo enseña el instructor de clase, sino el instructor de portales de tu capital. Solo para la Alianza. Cada instructor de portales enseña solo los hechizos de su ciudad; este está en Ciudad de Ventormenta, casi siempre cerca de los instructores de magos.", pt = "Teleporte: Ventobravo não é ensinado pelo instrutor de classe, e sim pelo instrutor de portais da sua capital. Só para a Aliança. Cada instrutor de portais ensina só os feitiços da própria cidade; este fica em Ventobravo, quase sempre perto dos instrutores de magos.", ru = "Телепортация: Штормград преподает не учитель класса, а учитель порталов в вашей столице. Только для Альянса. Каждый учитель порталов учит лишь заклинаниям своего города; этот находится в «Штормград», обычно рядом с учителями магов." }
        },
        {
          ["do"] = "info",
          note = { de = "Teleportieren: Undercity gibt es nicht beim Klassenlehrer, sondern beim Portallehrer in der Hauptstadt. Nur für die Horde. Jeder Portallehrer lehrt nur die Zauber seiner Stadt; dieser steht in Undercity, meist nahe den Magierlehrern.", en = "Teleport: Undercity is not sold by the class trainer but by the portal trainer in your capital. Horde only. Each portal trainer teaches only the spells of his own city; this one is in Undercity, usually near the mage trainers.", fr = "Téléportation : Fossoyeuse n’est pas vendu par le maître de classe, mais par le maître des portails de votre capitale. Horde uniquement. Chaque maître des portails n’enseigne que les sorts de sa ville ; celui-ci se trouve à Fossoyeuse, en général près des maîtres mages.", es = "Teletransporte a: Entrañas no lo enseña el instructor de clase, sino el instructor de portales de tu capital. Solo para la Horda. Cada instructor de portales enseña solo los hechizos de su ciudad; este está en Entrañas, casi siempre cerca de los instructores de magos.", pt = "Teleporte: Cidade Baixa não é ensinado pelo instrutor de classe, e sim pelo instrutor de portais da sua capital. Só para a Horda. Cada instrutor de portais ensina só os feitiços da própria cidade; este fica em Cidade Baixa, quase sempre perto dos instrutores de magos.", ru = "Телепортация:Подгород преподает не учитель класса, а учитель порталов в вашей столице. Только для Орды. Каждый учитель порталов учит лишь заклинаниям своего города; этот находится в «Подгород», обычно рядом с учителями магов." }
        },
        {
          ["do"] = "info",
          note = { de = "Neue Quest für beide Fraktionen (schon ab Stufe 1 annehmbar) öffnet dir die Bibliothek in Sturmwind bzw. Undercity. Belohnung ist eine Fähigkeit, mit der du dort einmal pro Stunde für 1 Leichte Feder ein Bündel Schriftrollen bekommst.", en = "A new quest for both factions (available from level 1) opens the library in Stormwind City or Undercity. The reward is an ability that gets you a bundle of scrolls there once per hour for 1 Light Feather.", fr = "Une nouvelle quête pour les deux factions (disponible dès le niveau 1) vous ouvre la bibliothèque de Hurlevent ou de Fossoyeuse. La récompense est une technique qui vous y donne une fois par heure un lot de parchemins contre 1 Plume légère.", es = "Una misión nueva para ambas facciones (disponible desde el nivel 1) te abre la biblioteca de Ciudad de Ventormenta o de Entrañas. La recompensa es una habilidad con la que allí obtienes una vez por hora un lote de pergaminos por 1 Pluma ligera.", pt = "Uma missão nova para as duas facções (disponível a partir do nível 1) abre a biblioteca de Ventobravo ou de Cidade Baixa. A recompensa é uma habilidade com que você ganha lá, uma vez por hora, um lote de pergaminhos por 1 Pluma.", ru = "Новое задание для обеих фракций (доступно с 1-го уровня) открывает библиотеку в «Штормград» или «Подгород». Награда — способность, которая раз в час дает там пачку свитков за 1 шт. «Легкое перышко»." }
        }
      }
    },
    {
      level = 22,
      items = {
        {
          ["do"] = "learn",
          spells = { 8437 }
        },
        {
          ["do"] = "learn",
          spells = { 990 }
        },
        {
          ["do"] = "learn",
          spells = { 2138 }
        },
        {
          ["do"] = "optional",
          spells = { 6143 },
          note = { de = "Situativ gegen Gegner mit viel Frostschaden.", en = "Situational against enemies with heavy Frost damage.", fr = "Selon la situation, contre des ennemis à gros dégâts de Givre.", es = "Situacional contra enemigos con mucho daño de Escarcha.", pt = "Situacional contra inimigos com muito dano de Gelo.", ru = "По ситуации против врагов с сильным уроном от магии льда." }
        },
        {
          ["do"] = "skip",
          spells = { 2948 },
          note = { de = "Für Frost ohne Nutzen; keine Frost-Rotation verwendet Versengen.", en = "No use for Frost; no Frost rotation uses Scorch.", fr = "Inutile pour le Givre ; aucune rotation Givre n’utilise Brûlure.", es = "Sin utilidad para Escarcha; ninguna rotación de Escarcha usa Chamuscar.", pt = "Sem utilidade para Gelo; nenhuma rotação de Gelo usa Calcinar.", ru = "Магии льда не нужен; ни одна ледяная ротация не использует «Ожог»." }
        }
      }
    },
    {
      level = 24,
      items = {
        {
          ["do"] = "optional",
          spells = { 5145 },
          note = { de = "Bis 53 ohne Nutzen für Frost; erst mit Geschosssalve (Stufe 53) werden Arkane Geschosse wichtig. Ab Rang 6 (Stufe 48) wieder lernen.", en = "No use for Frost until 53; Arcane Missiles only matter once Missile Barrage arrives (level 53). Learn again from rank 6 (level 48).", fr = "Inutile pour le Givre avant 53 ; Projectiles des arcanes ne compte qu’avec Barrage de projectiles (niveau 53). Reprenez l’apprentissage au rang 6 (niveau 48).", es = "Sin uso para Escarcha hasta el 53; Misiles Arcanos solo importa cuando llega Tromba de misiles (nivel 53). Vuelve a aprenderlo desde el rango 6 (nivel 48).", pt = "Sem uso para Gelo até o 53; Mísseis Arcanos só importa quando chega Salva de Mísseis (nível 53). Volte a aprender a partir do grau 6 (nível 48).", ru = "До 53-го магии льда не нужны; «Чародейские снаряды» важны только с «Заградительные стрелы» (53-й уровень). Снова изучайте с 6-го ранга (48-й уровень)." }
        },
        {
          ["do"] = "learn",
          spells = { 2139 }
        },
        {
          ["do"] = "optional",
          spells = { 8450 },
          note = { de = "Nur je nach Lage: senkt auch die Heilung, die das Ziel erhält.", en = "Situational only: it also lowers the healing the target receives.", fr = "Seulement selon la situation : réduit aussi les soins reçus par la cible.", es = "Solo según la situación: también reduce la sanación que recibe el objetivo.", pt = "Só conforme a situação: também reduz a cura que o alvo recebe.", ru = "Только по ситуации: снижает и получаемое целью исцеление." }
        },
        {
          ["do"] = "optional",
          spells = { 8400 },
          note = { de = "Frost nutzt Feuerball nur bis Stufe 4, danach übernimmt Frostblitz. Nur lernen, wenn du ihn gegen frostresistente Gegner brauchst.", en = "Frost only uses Fireball until level 4, then Frostbolt takes over. Only learn it if you need it against Frost-resistant enemies.", fr = "Le Givre n’utilise Boule de feu que jusqu’au niveau 4, ensuite Eclair de givre prend le relais. À apprendre seulement contre des ennemis résistants au Givre.", es = "Escarcha solo usa Bola de Fuego hasta el nivel 4; después lo sustituye Descarga de Escarcha. Apréndelo solo si lo necesitas contra enemigos resistentes a la Escarcha.", pt = "Gelo só usa Bola de Fogo até o nível 4; depois Seta de Gelo assume. Aprenda só se precisar contra inimigos resistentes a Gelo.", ru = "Магия льда использует «Огненный шар» только до 4-го уровня, дальше ее заменяет «Ледяная стрела». Изучайте, только если нужен против врагов с защитой от льда." }
        },
        {
          ["do"] = "learn",
          spells = { 2121 }
        }
      }
    },
    {
      level = 26,
      items = {
        {
          ["do"] = "learn",
          spells = { 120 }
        },
        {
          ["do"] = "learn",
          spells = { 865 }
        },
        {
          ["do"] = "learn",
          spells = { 8406 }
        },
        {
          ["do"] = "info",
          note = { de = "Klassenquest: Von Sturmwind aus holst du ein Buch aus einem Turm in den Rotkammgebirge und acht Spinnenseiden im Dämmerwald. Belohnung: Robe oder Bluse.", en = "Class quest: from Stormwind City you fetch a book from a tower in the Redridge Mountains and eight spider silks in Duskwood. Reward: robe or blouse.", fr = "Quête de classe : depuis Hurlevent, vous récupérez un livre dans une tour des Les Carmines et huit soies d’araignée au Bois de la Pénombre (Duskwood). Récompense : robe ou blouse.", es = "Misión de clase: desde Ciudad de Ventormenta buscas un libro en una torre de las Montañas Crestagrana y ocho sedas de araña en Bosque del Ocaso. Recompensa: túnica o blusa.", pt = "Missão de classe: a partir de Ventobravo você busca um livro numa torre nas Montanhas Cristarrubra e oito sedas de aranha em Floresta do Crepúsculo. Recompensa: manto ou blusa.", ru = "Классовое задание: из «Штормград» вы добываете книгу в башне в «Красногорье» и восемь паучьих шелков в «Сумеречный лес». Награда: одеяние или блуза." },
          races = { "GNOME", "HUMAN", "SKYBORNE" }
        },
        {
          ["do"] = "info",
          note = { de = "Klassenquest: Von Orgrimmar aus holst du eine Wasserprobe in Ashenvale und zwölf Dryadenhaare; Abgabe in Brachland. Belohnung: Robe oder Tunika.", en = "Class quest: from Orgrimmar you fetch a water sample in Ashenvale and twelve dryad hairs; hand-in in The Barrens. Reward: robe or tunic.", fr = "Quête de classe : depuis Orgrimmar, vous rapportez un échantillon d’eau d’Orneval et douze cheveux de dryade ; à rendre dans les Les Tarides. Récompense : robe ou tunique.", es = "Misión de clase: desde Orgrimmar buscas una muestra de agua en Vallefresno y doce cabellos de dríade; entrega en Los Baldíos. Recompensa: túnica o casaca.", pt = "Missão de classe: a partir de Orgrimmar você busca uma amostra de água em Vale Gris e doze cabelos de dríade; entrega em Sertões. Recompensa: manto ou túnica.", ru = "Классовое задание: из «Оргриммар» вы добываете пробу воды в «Ясеневый лес» и двенадцать волос дриад; сдача в «Степи». Награда: одеяние или туника." },
          races = { "ORC", "TROLL", "UNDEAD" }
        }
      }
    },
    {
      level = 28,
      items = {
        {
          ["do"] = "learn",
          spells = { 1461 }
        },
        {
          ["do"] = "learn",
          spells = { 6141 }
        },
        {
          ["do"] = "learn",
          spells = { 759 }
        },
        {
          ["do"] = "learn",
          spells = { 400640 }
        },
        {
          ["do"] = "optional",
          spells = { 8494 },
          note = { de = "Nur für den Notfall: fängt Schaden mit deinem Mana ab, das dir danach fehlt.", en = "Emergencies only: absorbs damage with your Mana, which you then lack.", fr = "Seulement en urgence : absorbe les dégâts avec votre mana, qui vous manque ensuite.", es = "Solo para emergencias: absorbe daño con tu maná, que luego te falta.", pt = "Só para emergências: absorve dano com sua mana, que depois faz falta.", ru = "Только на крайний случай: поглощает урон за счет маны, которой потом не хватает." }
        },
        {
          ["do"] = "skip",
          spells = { 8444 },
          note = { de = "Für Frost ohne Nutzen; keine Frost-Rotation verwendet Versengen.", en = "No use for Frost; no Frost rotation uses Scorch.", fr = "Inutile pour le Givre ; aucune rotation Givre n’utilise Brûlure.", es = "Sin utilidad para Escarcha; ninguna rotación de Escarcha usa Chamuscar.", pt = "Sem utilidade para Gelo; nenhuma rotação de Gelo usa Calcinar.", ru = "Магии льда не нужен; ни одна ледяная ротация не использует «Ожог»." }
        }
      }
    },
    {
      level = 30,
      items = {
        {
          ["do"] = "optional",
          spells = { 8455 },
          note = { de = "Nur je nach Lage: verstärkt auch Schadenszauber gegen das Ziel. Kann mehr schaden als nützen.", en = "Situational only: it also strengthens damage spells against the target. Can do more harm than good.", fr = "Seulement selon la situation : renforce aussi les sorts de dégâts contre la cible. Peut nuire plus qu’aider.", es = "Solo según la situación: también refuerza los hechizos de daño contra el objetivo. Puede perjudicar más que ayudar.", pt = "Só conforme a situação: também reforça feitiços de dano contra o alvo. Pode atrapalhar mais que ajudar.", ru = "Только по ситуации: усиливает и вредоносные заклинания против цели. Может навредить больше, чем помочь." }
        },
        {
          ["do"] = "optional",
          spells = { 1239696 },
          note = { de = "Diesen Rang kannst du erst kaufen, wenn du das Talent Arkanschlag hast (in diesem Pfad auf Stufe 57). Dann sofort beim Lehrer nachholen.", en = "You can only buy this rank once you have the talent Arcane Blast (level 57 in this path). Pick it up at the trainer right then.", fr = "Ce rang ne s’achète qu’une fois le talent Déflagration des arcanes pris (niveau 57 dans cette voie). Rattrapez-le alors aussitôt chez le maître.", es = "Este rango solo se compra cuando tienes el talento Explosión Arcana (nivel 57 en esta ruta). Cómpralo entonces enseguida al instructor.", pt = "Este grau só pode ser comprado quando você tiver o talento Impacto Arcano (nível 57 nesta rota). Compre então logo com o instrutor.", ru = "Этот ранг можно купить только с талантом «Чародейская вспышка» (в этом пути на 57-м уровне). Тогда сразу докупите его у учителя." }
        },
        {
          ["do"] = "learn",
          spells = { 8438 }
        },
        {
          ["do"] = "learn",
          spells = { 6127 }
        },
        {
          ["do"] = "learn",
          spells = { 8412 }
        },
        {
          ["do"] = "optional",
          spells = { 8457 },
          note = { de = "Situativ gegen Gegner mit viel Feuerschaden.", en = "Situational against enemies with heavy Fire damage.", fr = "Selon la situation, contre des ennemis à gros dégâts de Feu.", es = "Situacional contra enemigos con mucho daño de Fuego.", pt = "Situacional contra inimigos com muito dano de Fogo.", ru = "По ситуации против врагов с сильным уроном от огня." }
        },
        {
          ["do"] = "optional",
          spells = { 8401 },
          note = { de = "Frost nutzt Feuerball nur bis Stufe 4, danach übernimmt Frostblitz. Nur lernen, wenn du ihn gegen frostresistente Gegner brauchst.", en = "Frost only uses Fireball until level 4, then Frostbolt takes over. Only learn it if you need it against Frost-resistant enemies.", fr = "Le Givre n’utilise Boule de feu que jusqu’au niveau 4, ensuite Eclair de givre prend le relais. À apprendre seulement contre des ennemis résistants au Givre.", es = "Escarcha solo usa Bola de Fuego hasta el nivel 4; después lo sustituye Descarga de Escarcha. Apréndelo solo si lo necesitas contra enemigos resistentes a la Escarcha.", pt = "Gelo só usa Bola de Fogo até o nível 4; depois Seta de Gelo assume. Aprenda só se precisar contra inimigos resistentes a Gelo.", ru = "Магия льда использует «Огненный шар» только до 4-го уровня, дальше ее заменяет «Ледяная стрела». Изучайте, только если нужен против врагов с защитой от льда." }
        },
        {
          ["do"] = "learn",
          spells = { 7302 }
        },
        {
          ["do"] = "info",
          note = { de = "Teleportieren: Darnassus gibt es nicht beim Klassenlehrer, sondern beim Portallehrer in der Hauptstadt. Nur für die Allianz. Jeder Portallehrer lehrt nur die Zauber seiner Stadt; dieser steht in Darnassus, meist nahe den Magierlehrern.", en = "Teleport: Darnassus is not sold by the class trainer but by the portal trainer in your capital. Alliance only. Each portal trainer teaches only the spells of his own city; this one is in Darnassus, usually near the mage trainers.", fr = "Téléportation : Darnassus n’est pas vendu par le maître de classe, mais par le maître des portails de votre capitale. Alliance uniquement. Chaque maître des portails n’enseigne que les sorts de sa ville ; celui-ci se trouve à Darnassus, en général près des maîtres mages.", es = "Teletransporte a Darnassus no lo enseña el instructor de clase, sino el instructor de portales de tu capital. Solo para la Alianza. Cada instructor de portales enseña solo los hechizos de su ciudad; este está en Darnassus, casi siempre cerca de los instructores de magos.", pt = "Teleporte: Darnassus não é ensinado pelo instrutor de classe, e sim pelo instrutor de portais da sua capital. Só para a Aliança. Cada instrutor de portais ensina só os feitiços da própria cidade; este fica em Darnassus, quase sempre perto dos instrutores de magos.", ru = "Телепортация в Дарнасс преподает не учитель класса, а учитель порталов в вашей столице. Только для Альянса. Каждый учитель порталов учит лишь заклинаниям своего города; этот находится в «Дарнасс», обычно рядом с учителями магов." }
        },
        {
          ["do"] = "info",
          note = { de = "Teleportieren: Thunder Bluff gibt es nicht beim Klassenlehrer, sondern beim Portallehrer in der Hauptstadt. Nur für die Horde. Jeder Portallehrer lehrt nur die Zauber seiner Stadt; dieser steht in Thunder Bluff, meist nahe den Magierlehrern.", en = "Teleport: Thunder Bluff is not sold by the class trainer but by the portal trainer in your capital. Horde only. Each portal trainer teaches only the spells of his own city; this one is in Thunder Bluff, usually near the mage trainers.", fr = "Téléportation : Thunder Bluff n’est pas vendu par le maître de classe, mais par le maître des portails de votre capitale. Horde uniquement. Chaque maître des portails n’enseigne que les sorts de sa ville ; celui-ci se trouve à Thunder Bluff, en général près des maîtres mages.", es = "Teletransporte a: Cima del Trueno no lo enseña el instructor de clase, sino el instructor de portales de tu capital. Solo para la Horda. Cada instructor de portales enseña solo los hechizos de su ciudad; este está en Cima del Trueno, casi siempre cerca de los instructores de magos.", pt = "Teleporte: Penhasco do Trovão não é ensinado pelo instrutor de classe, e sim pelo instrutor de portais da sua capital. Só para a Horda. Cada instrutor de portais ensina só os feitiços da própria cidade; este fica em Penhasco do Trovão, quase sempre perto dos instrutores de magos.", ru = "Телепортация: Громовой Утес преподает не учитель класса, а учитель порталов в вашей столице. Только для Орды. Каждый учитель порталов учит лишь заклинаниям своего города; этот находится в «Громовой Утес», обычно рядом с учителями магов." }
        },
        {
          ["do"] = "info",
          note = { de = "Klassenquest für beide Fraktionen (Queststufe 38–40): über die Marschen von Dustwallow und Tausend Nadeln zu einem Buch im Dungeon Scharlachrotes Kloster, dazu Material aus dem Arathihochland. Belohnung: drei Zauberstäbe zur Wahl, Frost nimmt den Frost-Zauberstab.", en = "Class quest for both factions (quest level 38–40): via Dustwallow Marsh and Thousand Needles to a book in the dungeon Scarlet Monastery, plus materials from the Arathi Highlands. Reward: three wands to choose from, Frost takes the Frost wand.", fr = "Quête de classe pour les deux factions (niveau de quête 38–40) : par le Marécage d'Âprefange et Mille pointes jusqu’à un livre du donjon Monastère écarlate, plus des matériaux des Hautes-terres Arathies. Récompense : trois baguettes au choix, le Givre prend celle de Givre.", es = "Misión de clase para ambas facciones (nivel de misión 38–40): por Marjal Revolcafango y Las Mil Agujas hasta un libro en la mazmorra Monasterio Escarlata, más materiales de las Tierras Altas de Arathi. Recompensa: tres varitas a elegir; Escarcha elige la de Escarcha.", pt = "Missão de classe para as duas facções (nível de missão 38–40): por Pântano Vadeoso e Mil Agulhas até um livro na masmorra Monastério Escarlate, mais materiais das Planalto Arathi. Recompensa: três varinhas à escolha; Gelo escolhe a de Gelo.", ru = "Классовое задание для обеих фракций (уровень задания 38–40): через «Пылевые топи» и «Тысяча Игл» к книге в подземелье «Монастырь Алого ордена», плюс материалы из «Нагорье Арати». Награда: три жезла на выбор, лед берет ледяной." }
        }
      }
    },
    {
      level = 32,
      items = {
        {
          ["do"] = "optional",
          spells = { 8416 },
          note = { de = "Bis 53 ohne Nutzen für Frost; erst mit Geschosssalve (Stufe 53) werden Arkane Geschosse wichtig. Ab Rang 6 (Stufe 48) wieder lernen.", en = "No use for Frost until 53; Arcane Missiles only matter once Missile Barrage arrives (level 53). Learn again from rank 6 (level 48).", fr = "Inutile pour le Givre avant 53 ; Projectiles des arcanes ne compte qu’avec Barrage de projectiles (niveau 53). Reprenez l’apprentissage au rang 6 (niveau 48).", es = "Sin uso para Escarcha hasta el 53; Misiles Arcanos solo importa cuando llega Tromba de misiles (nivel 53). Vuelve a aprenderlo desde el rango 6 (nivel 48).", pt = "Sem uso para Gelo até o 53; Mísseis Arcanos só importa quando chega Salva de Mísseis (nível 53). Volte a aprender a partir do grau 6 (nível 48).", ru = "До 53-го магии льда не нужны; «Чародейские снаряды» важны только с «Заградительные стрелы» (53-й уровень). Снова изучайте с 6-го ранга (48-й уровень)." }
        },
        {
          ["do"] = "learn",
          spells = { 6129 }
        },
        {
          ["do"] = "learn",
          spells = { 8422 }
        },
        {
          ["do"] = "optional",
          spells = { 8461 },
          note = { de = "Situativ gegen Gegner mit viel Frostschaden.", en = "Situational against enemies with heavy Frost damage.", fr = "Selon la situation, contre des ennemis à gros dégâts de Givre.", es = "Situacional contra enemigos con mucho daño de Escarcha.", pt = "Situacional contra inimigos com muito dano de Gelo.", ru = "По ситуации против врагов с сильным уроном от магии льда." }
        },
        {
          ["do"] = "learn",
          spells = { 8407 }
        }
      }
    },
    {
      level = 34,
      items = {
        {
          ["do"] = "learn",
          spells = { 8492 }
        },
        {
          ["do"] = "learn",
          spells = { 1240044 }
        },
        {
          ["do"] = "learn",
          spells = { 6117 }
        },
        {
          ["do"] = "skip",
          spells = { 8445 },
          note = { de = "Für Frost ohne Nutzen; keine Frost-Rotation verwendet Versengen.", en = "No use for Frost; no Frost rotation uses Scorch.", fr = "Inutile pour le Givre ; aucune rotation Givre n’utilise Brûlure.", es = "Sin utilidad para Escarcha; ninguna rotación de Escarcha usa Chamuscar.", pt = "Sem utilidade para Gelo; nenhuma rotação de Gelo usa Calcinar.", ru = "Магии льда не нужен; ни одна ледяная ротация не использует «Ожог»." }
        }
      }
    },
    {
      level = 35,
      items = {
        {
          ["do"] = "info",
          note = { de = "Klassenquest für beide Fraktionen (Queststufe 40): Eine Kugel von Beschwörern in Desolace, ein Elite-Dämon, eine Energiequelle aus dem Dungeon Uldaman, zuletzt zwölf Manawogen in 10 Min. Belohnung: Kugel oder Stab.", en = "Class quest for both factions (quest level 40): an orb from summoners in Desolace, an elite demon, a power source from the dungeon Uldaman, finally twelve mana surges in 10 min. Reward: orb or staff.", fr = "Quête de classe pour les deux factions (niveau de quête 40) : un orbe sur des invocateurs de Désolace, un démon élite, une source d’énergie du donjon Uldaman, enfin douze vagues de mana en 10 min. Récompense : orbe ou bâton.", es = "Misión de clase para ambas facciones (nivel de misión 40): un orbe de invocadores en Desolace, un demonio élite, una fuente de poder de la mazmorra Uldaman y, al final, doce oleadas de maná en 10 min. Recompensa: orbe o bastón.", pt = "Missão de classe para as duas facções (nível de missão 40): um orbe de evocadores em Desolação, um demônio de elite, uma fonte de energia da masmorra Uldaman e, por fim, doze surtos de mana em 10 min. Recompensa: orbe ou cajado.", ru = "Классовое задание для обеих фракций (уровень задания 40): сфера с призывателей в «Пустоши», элитный демон, источник силы из подземелья «Ульдаман» и в конце двенадцать всплесков маны за 10 мин. Награда: сфера или посох." }
        }
      }
    },
    {
      level = 36,
      items = {
        {
          ["do"] = "learn",
          spells = { 8427 }
        },
        {
          ["do"] = "optional",
          spells = { 8451 },
          note = { de = "Nur je nach Lage: senkt auch die Heilung, die das Ziel erhält.", en = "Situational only: it also lowers the healing the target receives.", fr = "Seulement selon la situation : réduit aussi les soins reçus par la cible.", es = "Solo según la situación: también reduce la sanación que recibe el objetivo.", pt = "Só conforme a situação: também reduz a cura que o alvo recebe.", ru = "Только по ситуации: снижает и получаемое целью исцеление." }
        },
        {
          ["do"] = "optional",
          spells = { 8402 },
          note = { de = "Frost nutzt Feuerball nur bis Stufe 4, danach übernimmt Frostblitz. Nur lernen, wenn du ihn gegen frostresistente Gegner brauchst.", en = "Frost only uses Fireball until level 4, then Frostbolt takes over. Only learn it if you need it against Frost-resistant enemies.", fr = "Le Givre n’utilise Boule de feu que jusqu’au niveau 4, ensuite Eclair de givre prend le relais. À apprendre seulement contre des ennemis résistants au Givre.", es = "Escarcha solo usa Bola de Fuego hasta el nivel 4; después lo sustituye Descarga de Escarcha. Apréndelo solo si lo necesitas contra enemigos resistentes a la Escarcha.", pt = "Gelo só usa Bola de Fogo até o nível 4; depois Seta de Gelo assume. Aprenda só se precisar contra inimigos resistentes a Gelo.", ru = "Магия льда использует «Огненный шар» только до 4-го уровня, дальше ее заменяет «Ледяная стрела». Изучайте, только если нужен против врагов с защитой от льда." }
        },
        {
          ["do"] = "optional",
          spells = { 8495 },
          note = { de = "Nur für den Notfall: fängt Schaden mit deinem Mana ab, das dir danach fehlt.", en = "Emergencies only: absorbs damage with your Mana, which you then lack.", fr = "Seulement en urgence : absorbe les dégâts avec votre mana, qui vous manque ensuite.", es = "Solo para emergencias: absorbe daño con tu maná, que luego te falta.", pt = "Só para emergências: absorve dano com sua mana, que depois faz falta.", ru = "Только на крайний случай: поглощает урон за счет маны, которой потом не хватает." }
        }
      }
    },
    {
      level = 38,
      items = {
        {
          ["do"] = "learn",
          spells = { 8439 }
        },
        {
          ["do"] = "learn",
          spells = { 3552 }
        },
        {
          ["do"] = "learn",
          spells = { 8413 }
        },
        {
          ["do"] = "learn",
          spells = { 8408 }
        }
      }
    },
    {
      level = 40,
      items = {
        {
          ["do"] = "optional",
          spells = { 1239697 },
          note = { de = "Diesen Rang kannst du erst kaufen, wenn du das Talent Arkanschlag hast (in diesem Pfad auf Stufe 57). Dann sofort beim Lehrer nachholen.", en = "You can only buy this rank once you have the talent Arcane Blast (level 57 in this path). Pick it up at the trainer right then.", fr = "Ce rang ne s’achète qu’une fois le talent Déflagration des arcanes pris (niveau 57 dans cette voie). Rattrapez-le alors aussitôt chez le maître.", es = "Este rango solo se compra cuando tienes el talento Explosión Arcana (nivel 57 en esta ruta). Cómpralo entonces enseguida al instructor.", pt = "Este grau só pode ser comprado quando você tiver o talento Impacto Arcano (nível 57 nesta rota). Compre então logo com o instrutor.", ru = "Этот ранг можно купить только с талантом «Чародейская вспышка» (в этом пути на 57-м уровне). Тогда сразу докупите его у учителя." }
        },
        {
          ["do"] = "optional",
          spells = { 8417 },
          note = { de = "Bis 53 ohne Nutzen für Frost; erst mit Geschosssalve (Stufe 53) werden Arkane Geschosse wichtig. Ab Rang 6 (Stufe 48) wieder lernen.", en = "No use for Frost until 53; Arcane Missiles only matter once Missile Barrage arrives (level 53). Learn again from rank 6 (level 48).", fr = "Inutile pour le Givre avant 53 ; Projectiles des arcanes ne compte qu’avec Barrage de projectiles (niveau 53). Reprenez l’apprentissage au rang 6 (niveau 48).", es = "Sin uso para Escarcha hasta el 53; Misiles Arcanos solo importa cuando llega Tromba de misiles (nivel 53). Vuelve a aprenderlo desde el rango 6 (nivel 48).", pt = "Sem uso para Gelo até o 53; Mísseis Arcanos só importa quando chega Salva de Mísseis (nível 53). Volte a aprender a partir do grau 6 (nível 48).", ru = "До 53-го магии льда не нужны; «Чародейские снаряды» важны только с «Заградительные стрелы» (53-й уровень). Снова изучайте с 6-го ранга (48-й уровень)." }
        },
        {
          ["do"] = "learn",
          spells = { 10138 }
        },
        {
          ["do"] = "optional",
          spells = { 8458 },
          note = { de = "Situativ gegen Gegner mit viel Feuerschaden.", en = "Situational against enemies with heavy Fire damage.", fr = "Selon la situation, contre des ennemis à gros dégâts de Feu.", es = "Situacional contra enemigos con mucho daño de Fuego.", pt = "Situacional contra inimigos com muito dano de Fogo.", ru = "По ситуации против врагов с сильным уроном от огня." }
        },
        {
          ["do"] = "learn",
          spells = { 8423 }
        },
        {
          ["do"] = "learn",
          spells = { 6131 }
        },
        {
          ["do"] = "optional",
          spells = { 401502 },
          note = { de = "Gehört zu Feuer-Talentverteilungen; Frost-Rotationen nutzen Frostfeuerblitz nicht.", en = "Belongs to Fire specs; Frost rotations do not use Frostfire Bolt.", fr = "Appartient aux spécialisations Feu ; les rotations Givre n’utilisent pas Éclair de givrefeu.", es = "Pertenece a especializaciones de Fuego; las rotaciones de Escarcha no usan Descarga de Pirofrío.", pt = "Pertence a especializações de Fogo; rotações de Gelo não usam Seta de Fogofrio.", ru = "Относится к огненным специализациям; ледяные ротации «Стрела ледяного огня» не используют." }
        },
        {
          ["do"] = "learn",
          spells = { 7320 }
        },
        {
          ["do"] = "learn",
          spells = { 12825 }
        },
        {
          ["do"] = "info",
          note = { de = "Portal: Ironforge gibt es nicht beim Klassenlehrer, sondern beim Portallehrer in der Hauptstadt. Nur für die Allianz. Jeder Portallehrer lehrt nur die Zauber seiner Stadt; dieser steht in Ironforge, meist nahe den Magierlehrern.", en = "Portal: Ironforge is not sold by the class trainer but by the portal trainer in your capital. Alliance only. Each portal trainer teaches only the spells of his own city; this one is in Ironforge, usually near the mage trainers.", fr = "Portail : Forgefer n’est pas vendu par le maître de classe, mais par le maître des portails de votre capitale. Alliance uniquement. Chaque maître des portails n’enseigne que les sorts de sa ville ; celui-ci se trouve à Forgefer, en général près des maîtres mages.", es = "Portal: Forjaz no lo enseña el instructor de clase, sino el instructor de portales de tu capital. Solo para la Alianza. Cada instructor de portales enseña solo los hechizos de su ciudad; este está en Forjaz, casi siempre cerca de los instructores de magos.", pt = "Portal: Altaforja não é ensinado pelo instrutor de classe, e sim pelo instrutor de portais da sua capital. Só para a Aliança. Cada instrutor de portais ensina só os feitiços da própria cidade; este fica em Altaforja, quase sempre perto dos instrutores de magos.", ru = "Портал в Стальгорн преподает не учитель класса, а учитель порталов в вашей столице. Только для Альянса. Каждый учитель порталов учит лишь заклинаниям своего города; этот находится в «Стальгорн», обычно рядом с учителями магов." }
        },
        {
          ["do"] = "info",
          note = { de = "Portal: Orgrimmar gibt es nicht beim Klassenlehrer, sondern beim Portallehrer in der Hauptstadt. Nur für die Horde. Jeder Portallehrer lehrt nur die Zauber seiner Stadt; dieser steht in Orgrimmar, meist nahe den Magierlehrern.", en = "Portal: Orgrimmar is not sold by the class trainer but by the portal trainer in your capital. Horde only. Each portal trainer teaches only the spells of his own city; this one is in Orgrimmar, usually near the mage trainers.", fr = "Portail : Orgrimmar n’est pas vendu par le maître de classe, mais par le maître des portails de votre capitale. Horde uniquement. Chaque maître des portails n’enseigne que les sorts de sa ville ; celui-ci se trouve à Orgrimmar, en général près des maîtres mages.", es = "Portal: Orgrimmar no lo enseña el instructor de clase, sino el instructor de portales de tu capital. Solo para la Horda. Cada instructor de portales enseña solo los hechizos de su ciudad; este está en Orgrimmar, casi siempre cerca de los instructores de magos.", pt = "Portal: Orgrimmar não é ensinado pelo instrutor de classe, e sim pelo instrutor de portais da sua capital. Só para a Horda. Cada instrutor de portais ensina só os feitiços da própria cidade; este fica em Orgrimmar, quase sempre perto dos instrutores de magos.", ru = "Портал в Оргриммар преподает не учитель класса, а учитель порталов в вашей столице. Только для Орды. Каждый учитель порталов учит лишь заклинаниям своего города; этот находится в «Оргриммар», обычно рядом с учителями магов." }
        },
        {
          ["do"] = "info",
          note = { de = "Portal: Stormwind gibt es nicht beim Klassenlehrer, sondern beim Portallehrer in der Hauptstadt. Nur für die Allianz. Jeder Portallehrer lehrt nur die Zauber seiner Stadt; dieser steht in Sturmwind, meist nahe den Magierlehrern.", en = "Portal: Stormwind is not sold by the class trainer but by the portal trainer in your capital. Alliance only. Each portal trainer teaches only the spells of his own city; this one is in Stormwind City, usually near the mage trainers.", fr = "Portail : Hurlevent n’est pas vendu par le maître de classe, mais par le maître des portails de votre capitale. Alliance uniquement. Chaque maître des portails n’enseigne que les sorts de sa ville ; celui-ci se trouve à Hurlevent, en général près des maîtres mages.", es = "Portal: Ventormenta no lo enseña el instructor de clase, sino el instructor de portales de tu capital. Solo para la Alianza. Cada instructor de portales enseña solo los hechizos de su ciudad; este está en Ciudad de Ventormenta, casi siempre cerca de los instructores de magos.", pt = "Portal: Ventobravo não é ensinado pelo instrutor de classe, e sim pelo instrutor de portais da sua capital. Só para a Aliança. Cada instrutor de portais ensina só os feitiços da própria cidade; este fica em Ventobravo, quase sempre perto dos instrutores de magos.", ru = "Портал в Штормград преподает не учитель класса, а учитель порталов в вашей столице. Только для Альянса. Каждый учитель порталов учит лишь заклинаниям своего города; этот находится в «Штормград», обычно рядом с учителями магов." }
        },
        {
          ["do"] = "info",
          note = { de = "Portal: Undercity gibt es nicht beim Klassenlehrer, sondern beim Portallehrer in der Hauptstadt. Nur für die Horde. Jeder Portallehrer lehrt nur die Zauber seiner Stadt; dieser steht in Undercity, meist nahe den Magierlehrern.", en = "Portal: Undercity is not sold by the class trainer but by the portal trainer in your capital. Horde only. Each portal trainer teaches only the spells of his own city; this one is in Undercity, usually near the mage trainers.", fr = "Portail : Fossoyeuse n’est pas vendu par le maître de classe, mais par le maître des portails de votre capitale. Horde uniquement. Chaque maître des portails n’enseigne que les sorts de sa ville ; celui-ci se trouve à Fossoyeuse, en général près des maîtres mages.", es = "Portal: Entrañas no lo enseña el instructor de clase, sino el instructor de portales de tu capital. Solo para la Horda. Cada instructor de portales enseña solo los hechizos de su ciudad; este está en Entrañas, casi siempre cerca de los instructores de magos.", pt = "Portal: Cidade Baixa não é ensinado pelo instrutor de classe, e sim pelo instrutor de portais da sua capital. Só para a Horda. Cada instrutor de portais ensina só os feitiços da própria cidade; este fica em Cidade Baixa, quase sempre perto dos instrutores de magos.", ru = "Портал в Подгород преподает не учитель класса, а учитель порталов в вашей столице. Только для Орды. Каждый учитель порталов учит лишь заклинаниям своего города; этот находится в «Подгород», обычно рядом с учителями магов." }
        },
        {
          ["do"] = "skip",
          spells = { 8446 },
          note = { de = "Für Frost ohne Nutzen; keine Frost-Rotation verwendet Versengen.", en = "No use for Frost; no Frost rotation uses Scorch.", fr = "Inutile pour le Givre ; aucune rotation Givre n’utilise Brûlure.", es = "Sin utilidad para Escarcha; ninguna rotación de Escarcha usa Chamuscar.", pt = "Sem utilidade para Gelo; nenhuma rotação de Gelo usa Calcinar.", ru = "Магии льда не нужен; ни одна ледяная ротация не использует «Ожог»." }
        },
        {
          ["do"] = "info",
          note = { de = "Ab 40 bietet dir der Klassenlehrer für 50 Gold eine zweite Talentverteilung an. Außerhalb des Kampfes wechselst du frei, z. B. Frost zum Leveln und Feuer oder Arkan für Gruppen.", en = "From 40 the class trainer offers a second talent spec for 50 gold. You switch freely out of combat, e.g. Frost for levelling and Fire or Arcane for groups.", fr = "Dès 40, le maître de classe propose une seconde spécialisation de talents pour 50 pièces d’or. Vous changez librement hors combat, par ex. Givre pour monter et Feu ou Arcanes en groupe.", es = "Desde el 40 el instructor de clase ofrece una segunda especialización de talentos por 50 de oro. Cambias libremente fuera de combate, p. ej. Escarcha para subir y Fuego o Arcano en grupo.", pt = "A partir do 40 o instrutor de classe oferece uma segunda especialização de talentos por 50 de ouro. Você alterna livremente fora de combate, p. ex. Gelo para subir e Fogo ou Arcano em grupo.", ru = "С 40-го учитель класса предлагает вторую специализацию талантов за 50 золотых. Вне боя переключайтесь свободно, например лед для прокачки и огонь или тайная магия для групп." }
        }
      }
    },
    {
      level = 42,
      items = {
        {
          ["do"] = "optional",
          spells = { 10169 },
          note = { de = "Nur je nach Lage: verstärkt auch Schadenszauber gegen das Ziel. Kann mehr schaden als nützen.", en = "Situational only: it also strengthens damage spells against the target. Can do more harm than good.", fr = "Seulement selon la situation : renforce aussi les sorts de dégâts contre la cible. Peut nuire plus qu’aider.", es = "Solo según la situación: también refuerza los hechizos de daño contra el objetivo. Puede perjudicar más que ayudar.", pt = "Só conforme a situação: também reforça feitiços de dano contra o alvo. Pode atrapalhar mais que ajudar.", ru = "Только по ситуации: усиливает и вредоносные заклинания против цели. Может навредить больше, чем помочь." }
        },
        {
          ["do"] = "learn",
          spells = { 10156 }
        },
        {
          ["do"] = "learn",
          spells = { 10159 }
        },
        {
          ["do"] = "learn",
          spells = { 10144 }
        },
        {
          ["do"] = "optional",
          spells = { 10148 },
          note = { de = "Frost nutzt Feuerball nur bis Stufe 4, danach übernimmt Frostblitz. Nur lernen, wenn du ihn gegen frostresistente Gegner brauchst.", en = "Frost only uses Fireball until level 4, then Frostbolt takes over. Only learn it if you need it against Frost-resistant enemies.", fr = "Le Givre n’utilise Boule de feu que jusqu’au niveau 4, ensuite Eclair de givre prend le relais. À apprendre seulement contre des ennemis résistants au Givre.", es = "Escarcha solo usa Bola de Fuego hasta el nivel 4; después lo sustituye Descarga de Escarcha. Apréndelo solo si lo necesitas contra enemigos resistentes a la Escarcha.", pt = "Gelo só usa Bola de Fogo até o nível 4; depois Seta de Gelo assume. Aprenda só se precisar contra inimigos resistentes a Gelo.", ru = "Магия льда использует «Огненный шар» только до 4-го уровня, дальше ее заменяет «Ледяная стрела». Изучайте, только если нужен против врагов с защитой от льда." }
        },
        {
          ["do"] = "optional",
          spells = { 8462 },
          note = { de = "Situativ gegen Gegner mit viel Frostschaden.", en = "Situational against enemies with heavy Frost damage.", fr = "Selon la situation, contre des ennemis à gros dégâts de Givre.", es = "Situacional contra enemigos con mucho daño de Escarcha.", pt = "Situacional contra inimigos com muito dano de Gelo.", ru = "По ситуации против врагов с сильным уроном от магии льда." }
        },
        {
          ["do"] = "learn",
          spells = { 1240045 }
        },
        {
          ["do"] = "info",
          note = { de = "Laut einem Guide in Forever überarbeitet: Federn, Harz und Papyrus aus Hinterland, Feralas und Zul'Farrak, Belohnung ein persönliches Zauberbuch. Diese Gegenstände stehen im Client; Start und Ablauf nennt nur ein Guide (zu prüfen).", en = "According to one guide reworked in Forever: quill, resin and papyrus from The Hinterlands, Feralas and Zul'Farrak, reward a personal spellbook. These items are in the client; only one guide names the start and the steps (to verify).", fr = "Selon un guide, remaniée dans Forever : plume, résine et papyrus des Les Hinterlands, de Feralas et de Zul'Farrak, récompense un grimoire personnel. Ces objets figurent dans le client ; un seul guide en cite le départ et les étapes (à vérifier).", es = "Según una guía, rehecha en Forever: pluma, resina y papiro de Tierras del Interior, Feralas y Zul'Farrak; recompensa un libro de hechizos personal. Estos objetos están en el cliente; solo una guía cita el inicio y los pasos (por comprobar).", pt = "Segundo um guia, refeita no Forever: pena, resina e papiro de Terras Agrestes, Feralas e Zul'Farrak; recompensa um grimório pessoal. Esses itens estão no cliente; só um guia cita o início e as etapas (a verificar).", ru = "По данным одного гайда, переработано в Forever: перо, смола и папирус из «Внутренние земли», «Фералас» и «Зул'Фаррак», награда — личная книга заклинаний. Эти предметы есть в клиенте; начало и этапы называет лишь один гайд (требует проверки)." }
        }
      }
    },
    {
      level = 44,
      items = {
        {
          ["do"] = "learn",
          spells = { 10185 }
        },
        {
          ["do"] = "learn",
          spells = { 10179 }
        },
        {
          ["do"] = "optional",
          spells = { 10191 },
          note = { de = "Nur für den Notfall: fängt Schaden mit deinem Mana ab, das dir danach fehlt.", en = "Emergencies only: absorbs damage with your Mana, which you then lack.", fr = "Seulement en urgence : absorbe les dégâts avec votre mana, qui vous manque ensuite.", es = "Solo para emergencias: absorbe daño con tu maná, que luego te falta.", pt = "Só para emergências: absorve dano com sua mana, que depois faz falta.", ru = "Только на крайний случай: поглощает урон за счет маны, которой потом не хватает." }
        }
      }
    },
    {
      level = 46,
      items = {
        {
          ["do"] = "learn",
          spells = { 10201 }
        },
        {
          ["do"] = "learn",
          spells = { 10197 }
        },
        {
          ["do"] = "learn",
          spells = { 13031 }
        },
        {
          ["do"] = "learn",
          spells = { 22782 }
        },
        {
          ["do"] = "skip",
          spells = { 10205 },
          note = { de = "Für Frost ohne Nutzen; keine Frost-Rotation verwendet Versengen.", en = "No use for Frost; no Frost rotation uses Scorch.", fr = "Inutile pour le Givre ; aucune rotation Givre n’utilise Brûlure.", es = "Sin utilidad para Escarcha; ninguna rotación de Escarcha usa Chamuscar.", pt = "Sem utilidade para Gelo; nenhuma rotação de Gelo usa Calcinar.", ru = "Магии льда не нужен; ни одна ледяная ротация не использует «Ожог»." }
        }
      }
    },
    {
      level = 48,
      items = {
        {
          ["do"] = "learn",
          spells = { 10211 }
        },
        {
          ["do"] = "learn",
          spells = { 10053 }
        },
        {
          ["do"] = "optional",
          spells = { 10173 },
          note = { de = "Nur je nach Lage: senkt auch die Heilung, die das Ziel erhält.", en = "Situational only: it also lowers the healing the target receives.", fr = "Seulement selon la situation : réduit aussi les soins reçus par la cible.", es = "Solo según la situación: también reduce la sanación que recibe el objetivo.", pt = "Só conforme a situação: também reduz a cura que o alvo recebe.", ru = "Только по ситуации: снижает и получаемое целью исцеление." }
        },
        {
          ["do"] = "optional",
          spells = { 10149 },
          note = { de = "Frost nutzt Feuerball nur bis Stufe 4, danach übernimmt Frostblitz. Nur lernen, wenn du ihn gegen frostresistente Gegner brauchst.", en = "Frost only uses Fireball until level 4, then Frostbolt takes over. Only learn it if you need it against Frost-resistant enemies.", fr = "Le Givre n’utilise Boule de feu que jusqu’au niveau 4, ensuite Eclair de givre prend le relais. À apprendre seulement contre des ennemis résistants au Givre.", es = "Escarcha solo usa Bola de Fuego hasta el nivel 4; después lo sustituye Descarga de Escarcha. Apréndelo solo si lo necesitas contra enemigos resistentes a la Escarcha.", pt = "Gelo só usa Bola de Fogo até o nível 4; depois Seta de Gelo assume. Aprenda só se precisar contra inimigos resistentes a Gelo.", ru = "Магия льда использует «Огненный шар» только до 4-го уровня, дальше ее заменяет «Ледяная стрела». Изучайте, только если нужен против врагов с защитой от льда." }
        },
        {
          ["do"] = "learn",
          spells = { 10215 }
        },
        {
          ["do"] = "learn",
          spells = { 1240046 }
        }
      }
    },
    {
      level = 50,
      items = {
        {
          ["do"] = "optional",
          spells = { 1239699 },
          note = { de = "Diesen Rang kannst du erst kaufen, wenn du das Talent Arkanschlag hast (in diesem Pfad auf Stufe 57). Dann sofort beim Lehrer nachholen.", en = "You can only buy this rank once you have the talent Arcane Blast (level 57 in this path). Pick it up at the trainer right then.", fr = "Ce rang ne s’achète qu’une fois le talent Déflagration des arcanes pris (niveau 57 dans cette voie). Rattrapez-le alors aussitôt chez le maître.", es = "Este rango solo se compra cuando tienes el talento Explosión Arcana (nivel 57 en esta ruta). Cómpralo entonces enseguida al instructor.", pt = "Este grau só pode ser comprado quando você tiver o talento Impacto Arcano (nível 57 nesta rota). Compre então logo com o instrutor.", ru = "Этот ранг можно купить только с талантом «Чародейская вспышка» (в этом пути на 57-м уровне). Тогда сразу докупите его у учителя." }
        },
        {
          ["do"] = "learn",
          spells = { 10160 }
        },
        {
          ["do"] = "learn",
          spells = { 10139 }
        },
        {
          ["do"] = "optional",
          spells = { 10223 },
          note = { de = "Situativ gegen Gegner mit viel Feuerschaden.", en = "Situational against enemies with heavy Fire damage.", fr = "Selon la situation, contre des ennemis à gros dégâts de Feu.", es = "Situacional contra enemigos con mucho daño de Fuego.", pt = "Situacional contra inimigos com muito dano de Fogo.", ru = "По ситуации против врагов с сильным уроном от огня." }
        },
        {
          ["do"] = "learn",
          spells = { 10180 }
        },
        {
          ["do"] = "optional",
          spells = { 1237312 },
          note = { de = "Gehört zu Feuer-Talentverteilungen; Frost-Rotationen nutzen Frostfeuerblitz nicht.", en = "Belongs to Fire specs; Frost rotations do not use Frostfire Bolt.", fr = "Appartient aux spécialisations Feu ; les rotations Givre n’utilisent pas Éclair de givrefeu.", es = "Pertenece a especializaciones de Fuego; las rotaciones de Escarcha no usan Descarga de Pirofrío.", pt = "Pertence a especializações de Fogo; rotações de Gelo não usam Seta de Fogofrio.", ru = "Относится к огненным специализациям; ледяные ротации «Стрела ледяного огня» не используют." }
        },
        {
          ["do"] = "learn",
          spells = { 10219 }
        },
        {
          ["do"] = "info",
          note = { de = "Portal: Darnassus gibt es nicht beim Klassenlehrer, sondern beim Portallehrer in der Hauptstadt. Nur für die Allianz. Jeder Portallehrer lehrt nur die Zauber seiner Stadt; dieser steht in Darnassus, meist nahe den Magierlehrern.", en = "Portal: Darnassus is not sold by the class trainer but by the portal trainer in your capital. Alliance only. Each portal trainer teaches only the spells of his own city; this one is in Darnassus, usually near the mage trainers.", fr = "Portail : Darnassus n’est pas vendu par le maître de classe, mais par le maître des portails de votre capitale. Alliance uniquement. Chaque maître des portails n’enseigne que les sorts de sa ville ; celui-ci se trouve à Darnassus, en général près des maîtres mages.", es = "Portal: Darnassus no lo enseña el instructor de clase, sino el instructor de portales de tu capital. Solo para la Alianza. Cada instructor de portales enseña solo los hechizos de su ciudad; este está en Darnassus, casi siempre cerca de los instructores de magos.", pt = "Portal: Darnassus não é ensinado pelo instrutor de classe, e sim pelo instrutor de portais da sua capital. Só para a Aliança. Cada instrutor de portais ensina só os feitiços da própria cidade; este fica em Darnassus, quase sempre perto dos instrutores de magos.", ru = "Портал в Дарнас преподает не учитель класса, а учитель порталов в вашей столице. Только для Альянса. Каждый учитель порталов учит лишь заклинаниям своего города; этот находится в «Дарнасс», обычно рядом с учителями магов." }
        },
        {
          ["do"] = "info",
          note = { de = "Portal: Thunder Bluff gibt es nicht beim Klassenlehrer, sondern beim Portallehrer in der Hauptstadt. Nur für die Horde. Jeder Portallehrer lehrt nur die Zauber seiner Stadt; dieser steht in Thunder Bluff, meist nahe den Magierlehrern.", en = "Portal: Thunder Bluff is not sold by the class trainer but by the portal trainer in your capital. Horde only. Each portal trainer teaches only the spells of his own city; this one is in Thunder Bluff, usually near the mage trainers.", fr = "Portail : Thunder Bluff n’est pas vendu par le maître de classe, mais par le maître des portails de votre capitale. Horde uniquement. Chaque maître des portails n’enseigne que les sorts de sa ville ; celui-ci se trouve à Thunder Bluff, en général près des maîtres mages.", es = "Portal: Cima del Trueno no lo enseña el instructor de clase, sino el instructor de portales de tu capital. Solo para la Horda. Cada instructor de portales enseña solo los hechizos de su ciudad; este está en Cima del Trueno, casi siempre cerca de los instructores de magos.", pt = "Portal: Penhasco do Trovão não é ensinado pelo instrutor de classe, e sim pelo instrutor de portais da sua capital. Só para a Horda. Cada instrutor de portais ensina só os feitiços da própria cidade; este fica em Penhasco do Trovão, quase sempre perto dos instrutores de magos.", ru = "Портал в Громовой Утес преподает не учитель класса, а учитель порталов в вашей столице. Только для Орды. Каждый учитель порталов учит лишь заклинаниям своего города; этот находится в «Громовой Утес», обычно рядом с учителями магов." }
        },
        {
          ["do"] = "info",
          note = { de = "Teleportieren: Dalaran gibt es nicht beim Klassenlehrer; wo man es lernt, ist noch zu prüfen. Laut Spieldaten nur für Gnome, Menschen und Himmelsgeborene der Allianz.", en = "Teleport: Dalaran is not sold by the class trainer; where to learn it is still to be checked. According to the game data only for Gnomes, Humans and Alliance Skyborne.", fr = "Téléportation : Dalaran n’est pas vendu par le maître de classe ; où l’apprendre reste à vérifier. Selon les données du jeu, uniquement pour les Gnomes, les Humains et les Éolides de l’Alliance.", es = "Teletransporte a: Dalaran no lo enseña el instructor de clase; dónde se aprende está por comprobar. Según los datos del juego, solo para Gnomos, Humanos y Cielonatos de la Alianza.", pt = "Teleporte: Dalaran não é ensinado pelo instrutor de classe; onde aprender ainda precisa ser verificado. Segundo os dados do jogo, só para Gnomos, Humanos e Celonatos da Aliança.", ru = "Телепортация: Даларан не продается у учителя класса; где его изучить, еще нужно проверить. По данным игры — только для гномов, людей и небеснорожденных Альянса." }
        },
        {
          ["do"] = "info",
          note = { de = "Klassenquest für beide Fraktionen (Queststufe 52): Ein Magierlehrer der Hauptstadt schickt dich nach Azshara, wo du einen Teleport zum dortigen Turm lernst. Du sammelst Staub von Blutelfen und Korallen von Sirenen, dann einen Splitter von einem Drachen im Dungeon Versunkener Tempel. Belohnung: Waffe, Halskette oder Schmuckstück.", en = "Class quest for both factions (quest level 52): a mage trainer in the capital sends you to Azshara, where you learn a teleport to the tower there. You gather dust from blood elves and coral from sirens, then a shard from a dragon in the dungeon Sunken Temple. Reward: weapon, necklace or trinket.", fr = "Quête de classe pour les deux factions (niveau de quête 52) : un maître mage de la capitale vous envoie en Azshara, où vous apprenez une téléportation vers la tour locale. Vous récoltez de la poussière sur des elfes de sang et du corail sur des sirènes, puis un éclat sur un dragon du donjon Temple englouti. Récompense : arme, collier ou bijou.", es = "Misión de clase para ambas facciones (nivel de misión 52): un instructor de magos de la capital te envía a Azshara, donde aprendes un teletransporte a la torre de allí. Reúnes polvo de elfos de sangre y coral de sirenas, y luego un fragmento de un dragón en la mazmorra Templo Sumergido. Recompensa: arma, collar o abalorio.", pt = "Missão de classe para as duas facções (nível de missão 52): um instrutor de magos da capital envia você a Azshara, onde aprende um teleporte para a torre de lá. Você junta pó de elfos sangrentos e coral de sereias, depois um fragmento de um dragão na masmorra Templo Submerso. Recompensa: arma, colar ou berloque.", ru = "Классовое задание для обеих фракций (уровень задания 52): учитель магов в столице отправляет вас в «Азшара», где вы изучаете телепорт к тамошней башне. Вы собираете пыль с эльфов крови и кораллы с сирен, затем осколок с дракона в подземелье «Затонувший храм». Награда: оружие, ожерелье или аксессуар." }
        }
      }
    },
    {
      level = 52,
      items = {
        {
          ["do"] = "learn",
          spells = { 10186 }
        },
        {
          ["do"] = "learn",
          spells = { 10145 }
        },
        {
          ["do"] = "optional",
          spells = { 10177 },
          note = { de = "Situativ gegen Gegner mit viel Frostschaden.", en = "Situational against enemies with heavy Frost damage.", fr = "Selon la situation, contre des ennemis à gros dégâts de Givre.", es = "Situacional contra enemigos con mucho daño de Escarcha.", pt = "Situacional contra inimigos com muito dano de Gelo.", ru = "По ситуации против врагов с сильным уроном от магии льда." }
        },
        {
          ["do"] = "learn",
          spells = { 13032 }
        },
        {
          ["do"] = "optional",
          spells = { 10192 },
          note = { de = "Nur für den Notfall: fängt Schaden mit deinem Mana ab, das dir danach fehlt.", en = "Emergencies only: absorbs damage with your Mana, which you then lack.", fr = "Seulement en urgence : absorbe les dégâts avec votre mana, qui vous manque ensuite.", es = "Solo para emergencias: absorbe daño con tu maná, que luego te falta.", pt = "Só para emergências: absorve dano com sua mana, que depois faz falta.", ru = "Только на крайний случай: поглощает урон за счет маны, которой потом не хватает." }
        },
        {
          ["do"] = "skip",
          spells = { 10206 },
          note = { de = "Für Frost ohne Nutzen; keine Frost-Rotation verwendet Versengen.", en = "No use for Frost; no Frost rotation uses Scorch.", fr = "Inutile pour le Givre ; aucune rotation Givre n’utilise Brûlure.", es = "Sin utilidad para Escarcha; ninguna rotación de Escarcha usa Chamuscar.", pt = "Sem utilidade para Gelo; nenhuma rotação de Gelo usa Calcinar.", ru = "Магии льда не нужен; ни одна ледяная ротация не использует «Ожог»." }
        }
      }
    },
    {
      level = 54,
      items = {
        {
          ["do"] = "optional",
          spells = { 10170 },
          note = { de = "Nur je nach Lage: verstärkt auch Schadenszauber gegen das Ziel. Kann mehr schaden als nützen.", en = "Situational only: it also strengthens damage spells against the target. Can do more harm than good.", fr = "Seulement selon la situation : renforce aussi les sorts de dégâts contre la cible. Peut nuire plus qu’aider.", es = "Solo según la situación: también refuerza los hechizos de daño contra el objetivo. Puede perjudicar más que ayudar.", pt = "Só conforme a situação: também reforça feitiços de dano contra o alvo. Pode atrapalhar mais que ajudar.", ru = "Только по ситуации: усиливает и вредоносные заклинания против цели. Может навредить больше, чем помочь." }
        },
        {
          ["do"] = "learn",
          spells = { 10202 }
        },
        {
          ["do"] = "learn",
          spells = { 10199 }
        },
        {
          ["do"] = "optional",
          spells = { 10150 },
          note = { de = "Frost nutzt Feuerball nur bis Stufe 4, danach übernimmt Frostblitz. Nur lernen, wenn du ihn gegen frostresistente Gegner brauchst.", en = "Frost only uses Fireball until level 4, then Frostbolt takes over. Only learn it if you need it against Frost-resistant enemies.", fr = "Le Givre n’utilise Boule de feu que jusqu’au niveau 4, ensuite Eclair de givre prend le relais. À apprendre seulement contre des ennemis résistants au Givre.", es = "Escarcha solo usa Bola de Fuego hasta el nivel 4; después lo sustituye Descarga de Escarcha. Apréndelo solo si lo necesitas contra enemigos resistentes a la Escarcha.", pt = "Gelo só usa Bola de Fogo até o nível 4; depois Seta de Gelo assume. Aprenda só se precisar contra inimigos resistentes a Gelo.", ru = "Магия льда использует «Огненный шар» только до 4-го уровня, дальше ее заменяет «Ледяная стрела». Изучайте, только если нужен против врагов с защитой от льда." }
        },
        {
          ["do"] = "learn",
          spells = { 10230 }
        }
      }
    },
    {
      level = 56,
      items = {
        {
          ["do"] = "info",
          note = { de = "Arkane Brillanz gibt es nicht beim Lehrer: es kommt aus einem Buch, einer Quest oder als Beute. Laut einer Datenbank als Beute gesehen, u. a. in Scholomance und bei Gegnern in Azshara (zu prüfen).", en = "Arcane Brilliance is not sold by the trainer: it comes from a book, a quest or a drop. According to one database seen as loot, among others in Scholomance and from enemies in Azshara (to verify).", fr = "Illumination des arcanes n’est pas vendu par le maître : il s’obtient par un livre, une quête ou un butin. Selon une base de données, vu comme butin, entre autres à Scholomance et sur des ennemis en Azshara (à vérifier).", es = "Resplandor Arcano no lo enseña el instructor: se obtiene de un libro, una misión o un botín. Según una base de datos, visto como botín, entre otros en Scholomance y de enemigos en Azshara (por comprobar).", pt = "Inteligência Arcana não é ensinado pelo instrutor: vem de um livro, uma missão ou um saque. Segundo um banco de dados, visto como saque, entre outros em Scolomântia e de inimigos em Azshara (a verificar).", ru = "Чародейская гениальность не продается у учителя: его дает книга, задание или добыча. По данным одной базы, встречается как добыча, в том числе в «Некроситет» и с врагов в «Азшара» (требует проверки)." }
        },
        {
          ["do"] = "learn",
          spells = { 10157 }
        },
        {
          ["do"] = "learn",
          spells = { 10212 }
        },
        {
          ["do"] = "info",
          note = { de = "Arkane Geschosse gibt es nicht beim Lehrer: es kommt aus einem Buch, einer Quest oder als Beute. Laut Forever-Guides ein Buch; wo es in Forever fällt, ist offen (zu prüfen).", en = "Arcane Missiles is not sold by the trainer: it comes from a book, a quest or a drop. According to Forever guides a book; where it drops in Forever is still open (to verify).", fr = "Projectiles des arcanes n’est pas vendu par le maître : il s’obtient par un livre, une quête ou un butin. Selon les guides Forever, un livre ; où il tombe dans Forever reste ouvert (à vérifier).", es = "Misiles Arcanos no lo enseña el instructor: se obtiene de un libro, una misión o un botín. Según las guías de Forever, un libro; dónde cae en Forever sigue sin saberse (por comprobar).", pt = "Mísseis Arcanos não é ensinado pelo instrutor: vem de um livro, uma missão ou um saque. Segundo os guias do Forever, um livro; onde cai no Forever ainda está em aberto (a verificar).", ru = "Чародейские снаряды не продается у учителя: его дает книга, задание или добыча. По данным гайдов Forever — книга; где она выпадает в Forever, пока неясно (требует проверки)." }
        },
        {
          ["do"] = "learn",
          spells = { 10216 }
        },
        {
          ["do"] = "learn",
          spells = { 10181 }
        },
        {
          ["do"] = "learn",
          spells = { 1240047 }
        }
      }
    },
    {
      level = 57,
      items = {
        {
          ["do"] = "info",
          note = { de = "Mit dem Talent Arkanschlag bekommst du Rang 1; die Ränge 2 bis 4 kannst du jetzt sofort beim Lehrer kaufen.", en = "The talent Arcane Blast gives you rank 1; you can buy ranks 2 to 4 from the trainer right away.", fr = "Le talent Déflagration des arcanes vous donne le rang 1 ; les rangs 2 à 4 s’achètent tout de suite chez le maître.", es = "El talento Explosión Arcana te da el rango 1; los rangos 2 a 4 los puedes comprar ya al instructor.", pt = "O talento Impacto Arcano dá o grau 1; os graus 2 a 4 você já pode comprar com o instrutor.", ru = "Талант «Чародейская вспышка» дает 1-й ранг; ранги со 2-го по 4-й можно сразу купить у учителя." }
        }
      }
    },
    {
      level = 58,
      items = {
        {
          ["do"] = "learn",
          spells = { 10054 }
        },
        {
          ["do"] = "learn",
          spells = { 13033 }
        },
        {
          ["do"] = "learn",
          spells = { 22783 }
        },
        {
          ["do"] = "skip",
          spells = { 10207 },
          note = { de = "Für Frost ohne Nutzen; keine Frost-Rotation verwendet Versengen.", en = "No use for Frost; no Frost rotation uses Scorch.", fr = "Inutile pour le Givre ; aucune rotation Givre n’utilise Brûlure.", es = "Sin utilidad para Escarcha; ninguna rotación de Escarcha usa Chamuscar.", pt = "Sem utilidade para Gelo; nenhuma rotação de Gelo usa Calcinar.", ru = "Магии льда не нужен; ни одна ледяная ротация не использует «Ожог»." }
        }
      }
    },
    {
      level = 60,
      items = {
        {
          ["do"] = "learn",
          spells = { 1239700 }
        },
        {
          ["do"] = "learn",
          spells = { 10187 }
        },
        {
          ["do"] = "info",
          note = { de = "Essen herbeizaubern gibt es nicht beim Lehrer: es kommt aus einem Buch, einer Quest oder als Beute. Ein Buch; bekannt ist nur der Fundort aus Classic in Stratholme, für Forever zu prüfen.", en = "Conjure Food is not sold by the trainer: it comes from a book, a quest or a drop. A book; only the Classic source in Stratholme is known, to verify for Forever.", fr = "Invocation de nourriture n’est pas vendu par le maître : il s’obtient par un livre, une quête ou un butin. Un livre ; seule la provenance de Classic à Stratholme est connue, à vérifier pour Forever.", es = "Conjurar comida no lo enseña el instructor: se obtiene de un libro, una misión o un botín. Un libro; solo se conoce el origen de Classic en Stratholme, por comprobar en Forever.", pt = "Conjurar Comida não é ensinado pelo instrutor: vem de um livro, uma missão ou um saque. Um livro; só se conhece a origem do Classic em Stratholme, a verificar no Forever.", ru = "Сотворение пищи не продается у учителя: его дает книга, задание или добыча. Книга; известен лишь источник из Classic в «Стратхольм», для Forever требует проверки." }
        },
        {
          ["do"] = "info",
          note = { de = "Wasser herbeizaubern lernst du über eine Klassenquest, nicht beim Lehrer. Die Quest dafür gibt es im Dungeon Düsterbruch: Dort besiegst du einen Wasserelementar.", en = "Conjure Water is learned from a class quest, not from the trainer. The quest for it is in the dungeon Dire Maul: you defeat a water elemental there.", fr = "Invocation d'eau s’apprend par une quête de classe, pas auprès du maître. La quête se trouve dans le donjon Hache-tripes : vous y vainquez un élémentaire d’eau.", es = "Conjurar agua se aprende con una misión de clase, no con el instructor. La misión está en la mazmorra La Masacre: allí derrotas a un elemental de agua.", pt = "Conjurar Água é aprendido em uma missão de classe, não com o instrutor. A missão fica na masmorra Gládio Cruel: lá você derrota um elemental da água.", ru = "Сотворение воды изучается в классовом задании, а не у учителя. Задание находится в подземелье «Забытый Город»: там нужно победить водного элементаля." }
        },
        {
          ["do"] = "optional",
          spells = { 10174 },
          note = { de = "Nur je nach Lage: senkt auch die Heilung, die das Ziel erhält.", en = "Situational only: it also lowers the healing the target receives.", fr = "Seulement selon la situation : réduit aussi les soins reçus par la cible.", es = "Solo según la situación: también reduce la sanación que recibe el objetivo.", pt = "Só conforme a situação: também reduz a cura que o alvo recebe.", ru = "Только по ситуации: снижает и получаемое целью исцеление." }
        },
        {
          ["do"] = "optional",
          spells = { 10225 },
          note = { de = "Situativ gegen Gegner mit viel Feuerschaden.", en = "Situational against enemies with heavy Fire damage.", fr = "Selon la situation, contre des ennemis à gros dégâts de Feu.", es = "Situacional contra enemigos con mucho daño de Fuego.", pt = "Situacional contra inimigos com muito dano de Fogo.", ru = "По ситуации против врагов с сильным уроном от огня." }
        },
        {
          ["do"] = "optional",
          spells = { 10151 },
          note = { de = "Frost nutzt Feuerball nur bis Stufe 4, danach übernimmt Frostblitz. Nur lernen, wenn du ihn gegen frostresistente Gegner brauchst.", en = "Frost only uses Fireball until level 4, then Frostbolt takes over. Only learn it if you need it against Frost-resistant enemies.", fr = "Le Givre n’utilise Boule de feu que jusqu’au niveau 4, ensuite Eclair de givre prend le relais. À apprendre seulement contre des ennemis résistants au Givre.", es = "Escarcha solo usa Bola de Fuego hasta el nivel 4; después lo sustituye Descarga de Escarcha. Apréndelo solo si lo necesitas contra enemigos resistentes a la Escarcha.", pt = "Gelo só usa Bola de Fogo até o nível 4; depois Seta de Gelo assume. Aprenda só se precisar contra inimigos resistentes a Gelo.", ru = "Магия льда использует «Огненный шар» только до 4-го уровня, дальше ее заменяет «Ледяная стрела». Изучайте, только если нужен против врагов с защитой от льда." }
        },
        {
          ["do"] = "info",
          note = { de = "Feuerball gibt es nicht beim Lehrer: es kommt aus einem Buch, einer Quest oder als Beute. Laut Forever-Guides ein Buch; wo es in Forever fällt, ist offen (zu prüfen).", en = "Fireball is not sold by the trainer: it comes from a book, a quest or a drop. According to Forever guides a book; where it drops in Forever is still open (to verify).", fr = "Boule de feu n’est pas vendu par le maître : il s’obtient par un livre, une quête ou un butin. Selon les guides Forever, un livre ; où il tombe dans Forever reste ouvert (à vérifier).", es = "Bola de Fuego no lo enseña el instructor: se obtiene de un libro, una misión o un botín. Según las guías de Forever, un libro; dónde cae en Forever sigue sin saberse (por comprobar).", pt = "Bola de Fogo não é ensinado pelo instrutor: vem de um livro, uma missão ou um saque. Segundo os guias do Forever, um livro; onde cai no Forever ainda está em aberto (a verificar).", ru = "Огненный шар не продается у учителя: его дает книга, задание или добыча. По данным гайдов Forever — книга; где она выпадает в Forever, пока неясно (требует проверки)." }
        },
        {
          ["do"] = "info",
          note = { de = "Frostzauberschutz gibt es nicht beim Lehrer: es kommt aus einem Buch, einer Quest oder als Beute. Laut Forever-Guides ein Buch; wo es in Forever fällt, ist offen (zu prüfen).", en = "Frost Ward is not sold by the trainer: it comes from a book, a quest or a drop. According to Forever guides a book; where it drops in Forever is still open (to verify).", fr = "Gardien de givre n’est pas vendu par le maître : il s’obtient par un livre, une quête ou un butin. Selon les guides Forever, un livre ; où il tombe dans Forever reste ouvert (à vérifier).", es = "Custodia de Escarcha no lo enseña el instructor: se obtiene de un libro, una misión o un botín. Según las guías de Forever, un libro; dónde cae en Forever sigue sin saberse (por comprobar).", pt = "Proteção contra Gelo não é ensinado pelo instrutor: vem de um livro, uma missão ou um saque. Segundo os guias do Forever, um livro; onde cai no Forever ainda está em aberto (a verificar).", ru = "Защита от магии льда не продается у учителя: его дает книга, задание или добыча. По данным гайдов Forever — книга; где она выпадает в Forever, пока неясно (требует проверки)." }
        },
        {
          ["do"] = "info",
          note = { de = "Frostblitz gibt es nicht beim Lehrer: es kommt aus einem Buch, einer Quest oder als Beute. Laut Forever-Guides ein Buch; wo es in Forever fällt, ist offen (zu prüfen).", en = "Frostbolt is not sold by the trainer: it comes from a book, a quest or a drop. According to Forever guides a book; where it drops in Forever is still open (to verify).", fr = "Eclair de givre n’est pas vendu par le maître : il s’obtient par un livre, une quête ou un butin. Selon les guides Forever, un livre ; où il tombe dans Forever reste ouvert (à vérifier).", es = "Descarga de Escarcha no lo enseña el instructor: se obtiene de un libro, una misión o un botín. Según las guías de Forever, un libro; dónde cae en Forever sigue sin saberse (por comprobar).", pt = "Seta de Gelo não é ensinado pelo instrutor: vem de um livro, uma missão ou um saque. Segundo os guias do Forever, um livro; onde cai no Forever ainda está em aberto (a verificar).", ru = "Ледяная стрела не продается у учителя: его дает книга, задание или добыча. По данным гайдов Forever — книга; где она выпадает в Forever, пока неясно (требует проверки)." }
        },
        {
          ["do"] = "optional",
          spells = { 1237313 },
          note = { de = "Gehört zu Feuer-Talentverteilungen; Frost-Rotationen nutzen Frostfeuerblitz nicht.", en = "Belongs to Fire specs; Frost rotations do not use Frostfire Bolt.", fr = "Appartient aux spécialisations Feu ; les rotations Givre n’utilisent pas Éclair de givrefeu.", es = "Pertenece a especializaciones de Fuego; las rotaciones de Escarcha no usan Descarga de Pirofrío.", pt = "Pertence a especializações de Fogo; rotações de Gelo não usam Seta de Fogofrio.", ru = "Относится к огненным специализациям; ледяные ротации «Стрела ледяного огня» не используют." }
        },
        {
          ["do"] = "learn",
          spells = { 10220 }
        },
        {
          ["do"] = "optional",
          spells = { 10193 },
          note = { de = "Nur für den Notfall: fängt Schaden mit deinem Mana ab, das dir danach fehlt.", en = "Emergencies only: absorbs damage with your Mana, which you then lack.", fr = "Seulement en urgence : absorbe les dégâts avec votre mana, qui vous manque ensuite.", es = "Solo para emergencias: absorbe daño con tu maná, que luego te falta.", pt = "Só para emergências: absorve dano com sua mana, que depois faz falta.", ru = "Только на крайний случай: поглощает урон за счет маны, которой потом не хватает." }
        },
        {
          ["do"] = "learn",
          spells = { 12826 }
        },
        {
          ["do"] = "info",
          note = { de = "Klassenquest für beide Fraktionen: In Azshara holst du eine Muschel von einem Naga-Kriegsherrn, verwandelst dann Naga und besiegst 50 ihrer Klone. Belohnung ist eine rein kosmetische Variante von Verwandlung; welche Tierform, ist noch zu prüfen. Ein Guide nennt einen zweiten Start der Kette (zu prüfen).", en = "Class quest for both factions: in Azshara you get a shell from a naga warlord, then polymorph naga and defeat 50 of their clones. The reward is a purely cosmetic variant of Polymorph; which animal is still to verify. One guide names a second start of the chain (to verify).", fr = "Quête de classe pour les deux factions : en Azshara, vous récupérez un coquillage sur un seigneur de guerre naga, puis métamorphosez des nagas et vainquez 50 de leurs clones. La récompense est une variante purement esthétique de Métamorphose ; l’animal reste à vérifier. Un guide cite un second départ de la suite (à vérifier).", es = "Misión de clase para ambas facciones: en Azshara consigues una concha de un señor de la guerra naga, luego polimorfas nagas y derrotas a 50 de sus clones. La recompensa es una variante puramente estética de Polimorfia; qué animal es, está por comprobar. Una guía cita un segundo inicio de la cadena (por comprobar).", pt = "Missão de classe para as duas facções: em Azshara você pega uma concha de um senhor da guerra naga, depois transforma nagas e derrota 50 dos clones deles. A recompensa é uma variante puramente estética de Polimorfia; qual animal, ainda a verificar. Um guia cita um segundo início da série (a verificar).", ru = "Классовое задание для обеих фракций: в «Азшара» вы добываете раковину у полководца наг, затем превращаете наг и побеждаете 50 их клонов. Награда — чисто косметический вариант «Превращение»; какое животное, требует проверки. Один гайд называет второе начало цепочки (требует проверки)." }
        }
      }
    }
  },
  macros = {
    {
      key = "M01",
      level = 8,
      name = { de = "Verwandlung", en = "Polymorph", fr = "Métamorphose", es = "Polimorfia", pt = "Polimorfia", ru = "Превращ." },
      body = "#showtooltip\n/cast [@focus,harm,nodead][] {spell:118}",
      icon = 136071,
      note = { de = "Verwandlung auf dein Fokusziel, wenn es ein lebender Gegner ist, sonst auf dein Ziel. So hältst du einen zweiten Gegner fest, ohne das Ziel zu wechseln.", en = "Polymorph on your focus if it is a living enemy, otherwise on your target. This holds a second enemy without switching targets.", fr = "Métamorphose sur votre focalisation si c’est un ennemi vivant, sinon sur votre cible. Vous neutralisez ainsi un second ennemi sans changer de cible.", es = "Polimorfia sobre tu foco si es un enemigo vivo; si no, sobre tu objetivo. Así controlas a un segundo enemigo sin cambiar de objetivo.", pt = "Polimorfia no seu foco se for um inimigo vivo; senão, no seu alvo. Assim você controla um segundo inimigo sem trocar de alvo.", ru = "«Превращение» на фокус, если это живой враг, иначе на цель. Так вы удерживаете второго врага, не меняя цели." }
    },
    {
      key = "M02",
      level = 60,
      name = { de = "Schmuck", en = "Trinkets", fr = "Bijoux", es = "Abalorios", pt = "Berloques", ru = "Аксесс." },
      body = "#showtooltip\n/use 13\n/use 14",
      note = { de = "Benutzt beide Schmuckstücke auf einmal. Lohnt erst, wenn du Schmuckstücke mit einem Benutzen-Effekt trägst.", en = "Uses both trinkets at once. Only worth it once you wear trinkets with a use effect.", fr = "Utilise les deux bijoux d’un coup. Utile seulement si vous portez des bijoux avec un effet à utiliser.", es = "Usa los dos abalorios a la vez. Solo merece la pena si llevas abalorios con efecto de uso.", pt = "Usa os dois berloques de uma vez. Só vale a pena se você usar berloques com efeito de uso.", ru = "Использует оба аксессуара сразу. Имеет смысл, только если на вас аксессуары с эффектом при использовании." }
    }
  },
  tips = {
    {
      level = 1,
      text = { de = "Halte Arkane Intelligenz und Frostrüstung immer aktiv. Bis Stufe 4 ist Feuerball dein Hauptzauber.", en = "Keep Arcane Intellect and Frost Armor up at all times. Until level 4 Fireball is your main spell.", fr = "Gardez toujours Intelligence des arcanes et Armure de givre. Jusqu’au niveau 4, Boule de feu est votre sort principal.", es = "Mantén siempre Intelecto Arcano y Armadura de Escarcha. Hasta el nivel 4, Bola de Fuego es tu hechizo principal.", pt = "Mantenha sempre Inteligência Arcana e Armadura Gélida. Até o nível 4, Bola de Fogo é seu feitiço principal.", ru = "Всегда держите «Чародейский интеллект» и «Морозный доспех». До 4-го уровня «Огненный шар» — основное заклинание." }
    },
    {
      level = 4,
      text = { de = "Ab jetzt Frostblitz: Er verlangsamt das Ziel. Zaubere zwischen den Kämpfen mit Wasser herbeizaubern einen Vorrat, dann musst du kein Wasser kaufen.", en = "From now on Frostbolt: it slows the target. Conjure a supply with Conjure Water between fights so you never have to buy water.", fr = "Désormais Eclair de givre : il ralentit la cible. Entre les combats, invoquez une réserve avec Invocation d'eau pour ne jamais acheter d’eau.", es = "Desde ahora Descarga de Escarcha: ralentiza al objetivo. Entre combates conjura reservas con Conjurar agua y no tendrás que comprar agua.", pt = "De agora em diante Seta de Gelo: ele deixa o alvo lento. Entre os combates conjure estoque com Conjurar Água e você não precisa comprar água.", ru = "Отныне «Ледяная стрела»: он замедляет цель. Между боями создавайте запас «Сотворение воды», и воду покупать не придется." }
    },
    {
      level = 5,
      text = { de = "Ab 5 kannst du Geringer Magiezauberstab tragen (Verzauberkunst oder Auktionshaus). Vor jedem Schuss musst du 0,5 Sek. stillstehen.", en = "From 5 you can use Lesser Magic Wand (Enchanting or the auction house). You must stand still for 0.5 sec before each shot.", fr = "Dès 5, vous pouvez utiliser Baguette magique inférieure (Enchantement ou hôtel des ventes). Il faut rester immobile 0,5 s avant chaque tir.", es = "Desde el 5 puedes usar Varita mágica inferior (Encantamiento o casa de subastas). Debes estar quieto 0,5 s antes de cada disparo.", pt = "A partir do 5 você pode usar Varinha Mágica Inferior (Encantamento ou casa de leilões). É preciso ficar parado 0,5 s antes de cada disparo.", ru = "С 5-го можно использовать «Малый магический жезл» (наложение чар или аукцион). Перед каждым выстрелом нужно 0,5 сек. стоять на месте." }
    },
    {
      level = 6,
      text = { de = "Feuerschlag wirkt sofort: setz ihn ein, sobald er bereit ist.", en = "Fire Blast is instant: use it whenever it is ready.", fr = "Trait de feu est instantané : utilisez-le dès qu’il est prêt.", es = "Explosión de Fuego es instantáneo: úsalo en cuanto esté listo.", pt = "Impacto de Fogo é instantâneo: use assim que estiver pronto.", ru = "«Огненный взрыв» срабатывает мгновенно: применяйте, как только готов." }
    },
    {
      level = 8,
      text = { de = "Verwandlung nimmt einen gefährlichen zweiten Gegner aus dem Kampf. Das verwandelte Ziel heilt sich dabei schnell, erledige also zuerst den anderen.", en = "Polymorph takes a dangerous second enemy out of the fight. The polymorphed target heals quickly meanwhile, so finish the other one first.", fr = "Métamorphose met un second ennemi dangereux hors de combat. La cible métamorphosée se soigne vite pendant ce temps : achevez d’abord l’autre.", es = "Polimorfia saca del combate a un segundo enemigo peligroso. El objetivo polimorfado se cura rápido mientras tanto, así que acaba antes con el otro.", pt = "Polimorfia tira do combate um segundo inimigo perigoso. O alvo transformado se cura rápido enquanto isso, então derrote o outro primeiro.", ru = "«Превращение» выводит из боя опасного второго врага. Превращенная цель при этом быстро лечится, так что сначала добейте другого." }
    },
    {
      level = 10,
      text = { de = "Frostnova hält Gegner um dich herum fest: danach Abstand gewinnen und mit Frostblitz weitermachen. Dein Lehrer hat eine Klassenquest für dich (siehe Lehrer).", en = "Frost Nova roots enemies around you: then get distance and continue with Frostbolt. Your trainer has a class quest for you (see trainer).", fr = "Nova de givre immobilise les ennemis autour de vous : prenez ensuite de la distance et continuez avec Eclair de givre. Votre maître a une quête de classe pour vous (voir maître).", es = "Nova de Escarcha inmoviliza a los enemigos a tu alrededor: luego toma distancia y sigue con Descarga de Escarcha. Tu instructor tiene una misión de clase para ti (ver instructor).", pt = "Nova Congelante prende os inimigos ao seu redor: depois ganhe distância e continue com Seta de Gelo. Seu instrutor tem uma missão de classe para você (veja instrutor).", ru = "«Кольцо льда» удерживает врагов вокруг вас: затем отойдите и продолжайте «Ледяная стрела». У учителя есть для вас классовое задание (см. учителя)." }
    },
    {
      level = 10,
      text = { de = "Seit dem 1. Dezember löst Berührung des Grabes nicht mehr an Zielen aus, die du festhältst, etwa mit Frostnova.", en = "Since 1 December Touch of the Grave no longer triggers on targets you hold in place, for example with Frost Nova.", fr = "Depuis le 1er décembre, Toucher du tombeau ne se déclenche plus sur les cibles que vous immobilisez, par ex. avec Nova de givre.", es = "Desde el 1 de diciembre, Toque de la tumba ya no se activa en objetivos que inmovilizas, por ejemplo con Nova de Escarcha.", pt = "Desde 1º de dezembro, Toque do Túmulo não ativa mais em alvos que você prende, por exemplo com Nova Congelante.", ru = "С 1 декабря «Могильное касание» больше не срабатывает на целях, которых вы удерживаете, например «Кольцо льда»." },
      races = { "UNDEAD" }
    },
    {
      level = 13,
      text = { de = "Ab 13 passt Großer Magiezauberstab (Verzauberkunst oder Auktionshaus).", en = "From 13 Greater Magic Wand fits (Enchanting or the auction house).", fr = "Dès 13, Baguette magique supérieure convient (Enchantement ou hôtel des ventes).", es = "Desde el 13 sirve Varita mágica superior (Encantamiento o casa de subastas).", pt = "A partir do 13 serve Varinha Mágica Maior (Encantamento ou casa de leilões).", ru = "С 13-го подходит «Большой магический жезл» (наложение чар или аукцион)." }
    },
    {
      level = 15,
      text = { de = "Klassenquest für eine Robe: Dein Lehrer schickt dich los (siehe Lehrer).", en = "Class quest for a robe: your trainer sends you off (see trainer).", fr = "Quête de classe pour une robe : votre maître vous envoie en mission (voir maître).", es = "Misión de clase por una túnica: tu instructor te pone en camino (ver instructor).", pt = "Missão de classe por um manto: seu instrutor envia você (veja instrutor).", ru = "Классовое задание на одеяние: учитель отправит вас в путь (см. учителя)." }
    },
    {
      level = 18,
      text = { de = "Geringen Fluch aufheben entfernt Flüche, in Forever auch sogenannte „Banes“. In Gruppen deine Aufgabe.", en = "Remove Lesser Curse removes curses and, in Forever, also so-called banes. In groups that is your job.", fr = "Délivrance de la malédiction mineure retire les malédictions et, dans Forever, aussi les « banes ». En groupe, c’est votre rôle.", es = "Deshacer maldición inferior quita maldiciones y, en Forever, también los llamados «banes». En grupo es tarea tuya.", pt = "Remover Maldição Inferior remove maldições e, no Forever, também os chamados “banes”. Em grupo, é tarefa sua.", ru = "«Снятие малого проклятия» снимает проклятия, а в Forever и так называемые «banes». В группе это ваша задача." }
    },
    {
      level = 20,
      text = { de = "Die wichtigste Stufe: Blizzard, Eislanze, Blinzeln und Hervorrufung. Ab jetzt lehrt dich der Portallehrer in den Hauptstädten deiner Fraktion Teleports (siehe Lehrer).", en = "The most important level: Blizzard, Ice Lance, Blink and Evocation. From now on the portal trainers in your faction’s capitals teach you teleports (see trainer).", fr = "Le niveau le plus important : Blizzard, Javelot de glace, Transfert et Evocation. Désormais, les maîtres des portails des capitales de votre faction vous apprennent les téléportations (voir maître).", es = "El nivel más importante: Ventisca, Lanza de hielo, Traslación y Evocación. Desde ahora los instructores de portales de las capitales de tu facción te enseñan teletransportes (ver instructor).", pt = "O nível mais importante: Nevasca, Lança de Gelo, Lampejo e Evocação. A partir de agora os instrutores de portais das capitais da sua facção ensinam teleportes (veja instrutor).", ru = "Важнейший уровень: «Снежная буря», «Ледяное копье», «Скачок» и «Прилив сил». Отныне учителя порталов в столицах вашей фракции учат телепортам (см. учителя)." }
    },
    {
      level = 22,
      text = { de = "Frostzauberschutz nur je nach Lage gegen Gegner mit viel Frostschaden.", en = "Frost Ward only situationally against enemies with heavy Frost damage.", fr = "Gardien de givre seulement selon la situation, contre des ennemis à gros dégâts de Givre.", es = "Custodia de Escarcha solo según la situación, contra enemigos con mucho daño de Escarcha.", pt = "Proteção contra Gelo só conforme a situação, contra inimigos com muito dano de Gelo.", ru = "«Защита от магии льда» только по ситуации против врагов с сильным уроном от магии льда." }
    },
    {
      level = 24,
      text = { de = "Gegenzauber unterbricht feindliche Zauberer; spar ihn für gefährliche Zauber auf.", en = "Counterspell interrupts enemy casters; save it for dangerous spells.", fr = "Contresort interrompt les lanceurs de sorts ennemis ; gardez-le pour les sorts dangereux.", es = "Contrahechizo interrumpe a lanzadores enemigos; guárdalo para hechizos peligrosos.", pt = "Contrafeitiço interrompe lançadores inimigos; guarde para feitiços perigosos.", ru = "«Антимагия» прерывает вражеских заклинателей; берегите его для опасных заклинаний." }
    },
    {
      level = 25,
      text = { de = "Eisblock: 10 Sek. unverwundbar. Am meisten bringt er, wenn dich danach ein Heiler auffängt oder Heilung über Zeit auf dir liegt.", en = "Ice Block: 10 sec of invulnerability. It helps most when a healer catches you afterwards or a heal over time is on you.", fr = "Bloc de glace : 10 s d’invulnérabilité. Il sert le plus si un soigneur vous rattrape ensuite ou si des soins sur la durée sont sur vous.", es = "Bloqueo de hielo: 10 s de invulnerabilidad. Sirve más si después te recoge un sanador o llevas una sanación en el tiempo.", pt = "Bloco de Gelo: 10 s de invulnerabilidade. Ajuda mais se um curador socorrer você depois ou houver cura ao longo do tempo em você.", ru = "«Ледяная глыба»: 10 сек. неуязвимости. Полезнее всего, если потом вас подхватит лекарь или на вас висит исцеление со временем." }
    },
    {
      level = 26,
      text = { de = "Kältekegel verlangsamt alle Gegner vor dir. Dazu gibt es die nächste Robe als Klassenquest (siehe Lehrer).", en = "Cone of Cold slows all enemies in front of you. The next robe comes from a class quest (see trainer).", fr = "Cône de froid ralentit tous les ennemis devant vous. La robe suivante vient d’une quête de classe (voir maître).", es = "Cono de frío ralentiza a todos los enemigos delante de ti. La siguiente túnica viene de una misión de clase (ver instructor).", pt = "Cone de Frio deixa lentos todos os inimigos à sua frente. O próximo manto vem de uma missão de classe (veja instrutor).", ru = "«Конус холода» замедляет всех врагов перед вами. Следующее одеяние дает классовое задание (см. учителя)." }
    },
    {
      level = 28,
      text = { de = "Manaachat herbeizaubern: Manasteine haben nur eine Ladung, mach nach dem Kampf einen neuen.", en = "Conjure Mana Agate: mana gems have only one charge, conjure a new one after the fight.", fr = "Invocation d'une agate de mana : les pierres de mana n’ont qu’une charge, invoquez-en une nouvelle après le combat.", es = "Conjurar ágata de maná: las gemas de maná solo tienen una carga; conjura otra tras el combate.", pt = "Conjurar Ágata de Mana: gemas de mana têm só uma carga; conjure outra depois do combate.", ru = "«Сотворение агата маны»: у камней маны только один заряд, после боя создайте новый." }
    },
    {
      level = 30,
      text = { de = "Eisige Finger macht Eislanze auch ohne Einfrieren stark. Die Zauberstab-Klassenquest führt durch den Dungeon Scharlachrotes Kloster.", en = "Fingers of Frost makes Ice Lance strong even without a freeze. The wand class quest leads through the dungeon Scarlet Monastery.", fr = "Doigts de givre rend Javelot de glace puissant même sans gel. La quête de classe de la baguette passe par le donjon Monastère écarlate.", es = "Dedos de Escarcha hace fuerte a Lanza de hielo incluso sin congelar. La misión de clase de la varita pasa por la mazmorra Monasterio Escarlata.", pt = "Dedos Glaciais deixa Lança de Gelo forte mesmo sem congelar. A missão de classe da varinha passa pela masmorra Monastério Escarlate.", ru = "«Ледяные пальцы» делает «Ледяное копье» сильным и без заморозки. Классовое задание на жезл проходит через подземелье «Монастырь Алого ордена»." }
    },
    {
      level = 34,
      text = { de = "Magische Rüstung statt Eisrüstung in langen Kämpfen: mehr Manaregeneration beim Zaubern. Kälteeinbruch gibt dir einen zweiten Notfall.", en = "Mage Armor instead of Ice Armor in long fights: more Mana regeneration while casting. Cold Snap gives you a second emergency.", fr = "Armure du mage au lieu de Armure de glace dans les longs combats : plus de régénération de mana en incantant. Morsure du froid vous offre une seconde urgence.", es = "Armadura de mago en lugar de Armadura de hielo en combates largos: más regeneración de maná al lanzar. Mordedura helada te da una segunda emergencia.", pt = "Armadura de Mago no lugar de Armadura de Gelo em lutas longas: mais regeneração de mana ao lançar. Ruptura do Gelo dá uma segunda emergência.", ru = "«Магический доспех» вместо «Ледяной доспех» в долгих боях: больше восполнения маны при применении. «Холодная хватка» дает второй шанс в беде." }
    },
    {
      level = 35,
      text = { de = "Die nächste Klassenquest führt durch den Dungeon Uldaman; such dir eine Gruppe.", en = "The next class quest leads through the dungeon Uldaman; find a group.", fr = "La prochaine quête de classe passe par le donjon Uldaman ; trouvez un groupe.", es = "La siguiente misión de clase pasa por la mazmorra Uldaman; busca grupo.", pt = "A próxima missão de classe passa pela masmorra Uldaman; procure um grupo.", ru = "Следующее классовое задание проходит через подземелье «Ульдаман»; найдите группу." }
    },
    {
      level = 40,
      text = { de = "Eisbarriere immer aktiv halten. Ab jetzt lehrt dich der Portallehrer Portale für deine Gruppe, und es gibt die zweite Talentverteilung.", en = "Keep Ice Barrier up at all times. From now on the portal trainer teaches you portals for your group, and the second spec is available.", fr = "Gardez toujours Barrière de glace. Désormais, le maître des portails vous apprend des portails pour votre groupe, et la seconde spécialisation est disponible.", es = "Mantén siempre Barrera de hielo. Desde ahora el instructor de portales te enseña portales para tu grupo, y está disponible la segunda especialización.", pt = "Mantenha sempre Barreira de Gelo. A partir de agora o instrutor de portais ensina portais para seu grupo, e a segunda especialização está disponível.", ru = "Всегда держите «Ледяная преграда». Отныне учитель порталов учит порталам для группы, и доступна вторая специализация." }
    },
    {
      level = 50,
      text = { de = "Klassenquest mit dem Dungeon Versunkener Tempel; eine der Belohnungen ist eine Waffe für Frost.", en = "Class quest with the dungeon Sunken Temple; one of the rewards is a weapon for Frost.", fr = "Quête de classe avec le donjon Temple englouti ; l’une des récompenses est une arme pour le Givre.", es = "Misión de clase con la mazmorra Templo Sumergido; una de las recompensas es un arma para Escarcha.", pt = "Missão de classe com a masmorra Templo Submerso; uma das recompensas é uma arma para Gelo.", ru = "Классовое задание с подземельем «Затонувший храм»; одна из наград — оружие для льда." }
    },
    {
      level = 53,
      text = { de = "Geschosssalve: Löst es aus, sofort Arkane Geschosse wirken, solange es kein Mana kostet.", en = "Missile Barrage: when it triggers, cast Arcane Missiles right away while they cost no Mana.", fr = "Barrage de projectiles : quand il se déclenche, lancez aussitôt Projectiles des arcanes tant qu’ils ne coûtent pas de mana.", es = "Tromba de misiles: cuando se active, lanza enseguida Misiles Arcanos mientras no cuesten maná.", pt = "Salva de Mísseis: quando ativar, lance logo Mísseis Arcanos enquanto não custam mana.", ru = "«Заградительные стрелы»: когда срабатывает, сразу применяйте «Чародейские снаряды», пока они не тратят ману." }
    },
    {
      level = 55,
      text = { de = "Neuer Dungeon für die Höchststufe: Die Schwarzschlundfeste in Azshara (55–60).", en = "New dungeon for the level cap: Blackmaw Hold in Azshara (55–60).", fr = "Nouveau donjon du niveau maximum : Repaire des Noiregueules en Azshara (55–60).", es = "Mazmorra nueva de nivel máximo: Bastión Faucenegra en Azshara (55–60).", pt = "Masmorra nova do nível máximo: Gruta Bocanera em Azshara (55–60).", ru = "Новое подземелье максимального уровня: «Крепость Черночревов» в «Азшара» (55–60)." }
    },
    {
      level = 56,
      text = { de = "Arkane Brillanz gibt es nur aus einem Buch (siehe Lehrer); es wirkt auf den ganzen Schlachtzug.", en = "Arcane Brilliance only comes from a book (see trainer); it works on the whole raid.", fr = "Illumination des arcanes ne s’obtient que par un livre (voir maître) ; il agit sur tout le raid.", es = "Resplandor Arcano solo se obtiene de un libro (ver instructor); afecta a toda la banda.", pt = "Inteligência Arcana só vem de um livro (veja instrutor); afeta a raide inteira.", ru = "«Чародейская гениальность» дает только книга (см. учителя); действует на весь рейд." }
    },
    {
      level = 58,
      text = { de = "Zweiter neuer Dungeon für die Höchststufe: Die Terrasse des Formers im Un'Goro-Krater (58–60).", en = "Second new dungeon for the level cap: The Shaper's Terrace in Un'Goro Crater (58–60).", fr = "Second nouveau donjon du niveau maximum : La terrasse du Façonneur dans le Cratère d'Un'Goro (58–60).", es = "Segunda mazmorra nueva de nivel máximo: El Bancal del Creador en el Cráter de Un'Goro (58–60).", pt = "Segunda masmorra nova do nível máximo: O Terraço do Moldador na Cratera Un'Goro (58–60).", ru = "Второе новое подземелье максимального уровня: «Терраса Создателя» в «Кратер Ун'Горо» (58–60)." }
    },
    {
      level = 60,
      text = { de = "Die Ausrüstung vor dem Schlachtzug steht im Reiter „Spielweise“. Die ersten Schlachtzüge öffnen am 9. Dezember.", en = "The pre-raid gear is in the Playstyle tab. The first raids open on 9 December.", fr = "L’équipement d’avant raid est dans l’onglet Style de jeu. Les premiers raids ouvrent le 9 décembre.", es = "El equipo previo a la banda está en la pestaña Estilo de juego. Las primeras bandas abren el 9 de diciembre.", pt = "O equipamento antes da raide está na aba Estilo de jogo. As primeiras raides abrem em 9 de dezembro.", ru = "Экипировка до рейда — на вкладке «Стиль игры». Первые рейды открываются 9 декабря." }
    }
  },
  notes = {
    {
      title = { de = "Was in Forever anders ist", en = "What is different in Forever", fr = "Ce qui change dans Forever", es = "Qué cambia en Forever", pt = "O que muda no Forever", ru = "Что изменилось в Forever" },
      text = { de = "Neue Talente: Eislanze, Eisige Finger, Arkanschlag, Arkaner Zorn, Geschosssalve, Arkane Geometrie und Aufwärmen; neu beim Lehrer ist Frostfeuerblitz. Winterkälte gibt keine kritische Chance mehr, sondern verstärkt Kältekegel; Präzision gilt für alle Zauber. Arkane Intelligenz hält 1 Std., Magische Rüstung lässt 50 % der Manaregeneration beim Zaubern weiterlaufen. Viele Zauber haben weniger Grundschaden, ziehen dafür mehr aus Zauberschaden, und niedrige Ränge lösen Talente seltener aus. Zauberstäbe profitieren nicht mehr von Zauberschaden.", en = "New talents: Ice Lance, Fingers of Frost, Arcane Blast, Arcane Wrath, Missile Barrage, Arcane Geometry and Heating Up; new at the trainer is Frostfire Bolt. Winter's Chill no longer gives critical chance but strengthens Cone of Cold; Precision applies to all spells. Arcane Intellect lasts 1 hr, Mage Armor keeps 50% of Mana regeneration going while casting. Many spells have lower base damage but draw more from Spell Damage, and low ranks trigger talents less often. Wands no longer benefit from Spell Damage.", fr = "Nouveaux talents : Javelot de glace, Doigts de givre, Déflagration des arcanes, Colère des arcanes, Barrage de projectiles, Géométrie des arcanes et Réchauffement ; nouveau chez le maître : Éclair de givrefeu. Froid hivernal ne donne plus de critique mais renforce Cône de froid ; Précision vaut pour tous les sorts. Intelligence des arcanes dure 1 h, Armure du mage maintient 50 % de la régénération de mana en incantant. Beaucoup de sorts ont moins de dégâts de base mais profitent davantage des dégâts des sorts, et les rangs faibles déclenchent moins les talents. Les baguettes ne profitent plus des dégâts des sorts.", es = "Talentos nuevos: Lanza de hielo, Dedos de Escarcha, Explosión Arcana, Cólera Arcana, Tromba de misiles, Geometría Arcana y Calentamiento; nuevo en el instructor es Descarga de Pirofrío. Escalofrío del invierno ya no da crítico, sino que refuerza Cono de frío; Precisión vale para todos los hechizos. Intelecto Arcano dura 1 h, Armadura de mago mantiene el 50 % de la regeneración de maná al lanzar. Muchos hechizos tienen menos daño base pero sacan más del daño con hechizos, y los rangos bajos activan menos los talentos. Las varitas ya no se benefician del daño con hechizos.", pt = "Talentos novos: Lança de Gelo, Dedos Glaciais, Impacto Arcano, Ira Arcana, Salva de Mísseis, Geometria Arcana e Aquecendo; novo no instrutor é Seta de Fogofrio. Calafrio do Inverno não dá mais crítico, e sim reforça Cone de Frio; Precisão vale para todos os feitiços. Inteligência Arcana dura 1 h, Armadura de Mago mantém 50% da regeneração de mana ao lançar. Muitos feitiços têm menos dano base, mas tiram mais do dano mágico, e graus baixos ativam menos os talentos. Varinhas não se beneficiam mais de dano mágico.", ru = "Новые таланты: «Ледяное копье», «Ледяные пальцы», «Чародейская вспышка», «Чародейский гнев», «Заградительные стрелы», «Чародейская геометрия» и «Разогрев»; новое у учителя — «Стрела ледяного огня». «Зимняя стужа» больше не дает крит, а усиливает «Конус холода»; «Точность» действует на все заклинания. «Чародейский интеллект» длится 1 ч., «Магический доспех» сохраняет 50% восполнения маны при применении. У многих заклинаний меньше базового урона, зато больше от урона от заклинаний, а низкие ранги реже срабатывают с талантами. Жезлы больше не усиливаются уроном от заклинаний." }
    },
    {
      title = { de = "Talentpfad und Alternative", en = "Talent path and alternative", fr = "Voie de talents et variante", es = "Ruta de talentos y alternativa", pt = "Rota de talentos e alternativa", ru = "Путь талантов и вариант" },
      text = { de = "Bis 42 gehen alle Punkte in Frost: Eislanze auf 20, Eisige Finger auf 30, Eisbarriere auf 40. Danach Arkan für Mana, Geschosssalve und Arkanschlag; am Ende 18/0/33. Ein anderer Guide nimmt zuerst Geschosssalve (Stufe 10–16) und Eislanze erst auf 27. Ein dritter levelt lange Arkan mit Zauberstab-Spezialisierung und skillt später um. Wer viel mit Flächenzaubern farmt, kann ein bis zwei Punkte in Verbesserter Blizzard statt der letzten Punkte in Arkane Meditation setzen.", en = "Until 42 every point goes into Frost: Ice Lance at 20, Fingers of Frost at 30, Ice Barrier at 40. Then Arcane for Mana, Missile Barrage and Arcane Blast; it ends at 18/0/33. Another guide takes Missile Barrage first (levels 10–16) and Ice Lance only at 27. A third levels Arcane for a long time with Wand Specialization and respecs later. If you farm a lot with area spells, you can put one or two points into Improved Blizzard instead of the last points in Arcane Meditation.", fr = "Jusqu’à 42, tous les points vont en Givre : Javelot de glace à 20, Doigts de givre à 30, Barrière de glace à 40. Ensuite Arcanes pour le mana, Barrage de projectiles et Déflagration des arcanes ; fin à 18/0/33. Un autre guide prend d’abord Barrage de projectiles (niveaux 10–16) et Javelot de glace seulement à 27. Un troisième monte longtemps en Arcanes avec Spécialisation Baguette et change ensuite. Si vous farmez beaucoup avec des sorts de zone, mettez un ou deux points dans Blizzard amélioré au lieu des derniers points de Méditation des arcanes.", es = "Hasta el 42 todos los puntos van a Escarcha: Lanza de hielo en el 20, Dedos de Escarcha en el 30, Barrera de hielo en el 40. Después Arcano para el maná, Tromba de misiles y Explosión Arcana; termina en 18/0/33. Otra guía toma primero Tromba de misiles (niveles 10–16) e Lanza de hielo solo en el 27. Una tercera sube mucho tiempo con Arcano y Especialización en varitas y luego cambia. Si farmeas mucho con hechizos de área, puedes poner uno o dos puntos en Ventisca mejorada en vez de los últimos de Meditación Arcana.", pt = "Até o 42 todos os pontos vão para Gelo: Lança de Gelo no 20, Dedos Glaciais no 30, Barreira de Gelo no 40. Depois Arcano para mana, Salva de Mísseis e Impacto Arcano; termina em 18/0/33. Outro guia pega primeiro Salva de Mísseis (níveis 10–16) e Lança de Gelo só no 27. Um terceiro sobe muito tempo com Arcano e Especialização em Varinha e redistribui depois. Se você farma muito com feitiços em área, pode pôr um ou dois pontos em Nevasca Aprimorada no lugar dos últimos de Meditação Arcana.", ru = "До 42-го все очки идут в лед: «Ледяное копье» на 20-м, «Ледяные пальцы» на 30-м, «Ледяная преграда» на 40-м. Затем тайная магия ради маны, «Заградительные стрелы» и «Чародейская вспышка»; итог 18/0/33. Другой гайд сначала берет «Заградительные стрелы» (уровни 10–16), а «Ледяное копье» лишь на 27-м. Третий долго качается в тайной магии с «Специализация на жезлах» и потом меняет таланты. Если много фармите заклинаниями по площади, вложите одно-два очка в «Улучшенная снежная буря» вместо последних очков «Чародейская медитация»." }
    },
    {
      title = { de = "Mana, Wasser und Manasteine", en = "Mana, water and mana gems", fr = "Mana, eau et pierres de mana", es = "Maná, agua y gemas de maná", pt = "Mana, água e gemas de mana", ru = "Мана, вода и камни маны" },
      text = { de = "Wasser und Essen zauberst du selbst (Wasser herbeizaubern, Essen herbeizaubern), immer im höchsten Rang. Manasteine (Manaachat herbeizaubern ab 28, später Manajadestein herbeizaubern, Manacitrin herbeizaubern und Manarubin herbeizaubern) und Hervorrufung füllen dein Mana im Kampf auf. Nutze im Kampf nur die höchsten Ränge deiner Schadenszauber: Ein niedriger Rang von Frostblitz löst Erfrierung auf hoher Stufe kaum noch aus.", en = "You conjure your own water and food (Conjure Water, Conjure Food), always at the highest rank. Mana gems (Conjure Mana Agate from 28, later Conjure Mana Jade, Conjure Mana Citrine and Conjure Mana Ruby) and Evocation refill your Mana in combat. In combat use only the highest ranks of your damage spells: a low rank of Frostbolt hardly triggers Frostbite at high levels.", fr = "Vous invoquez vous-même eau et nourriture (Invocation d'eau, Invocation de nourriture), toujours au rang le plus élevé. Les pierres de mana (Invocation d'une agate de mana dès 28, puis Invocation d'une jade de mana, Invocation d'une citrine de mana et Invocation d'un rubis de mana) et Evocation rechargent votre mana en combat. En combat, n’utilisez que les rangs les plus élevés de vos sorts de dégâts : un rang faible de Eclair de givre ne déclenche presque plus Morsure de givre à haut niveau.", es = "Conjuras tu propia agua y comida (Conjurar agua, Conjurar comida), siempre en el rango más alto. Las gemas de maná (Conjurar ágata de maná desde el 28, luego Conjurar jade de maná, Conjurar citrino de maná y Conjurar rubí de maná) y Evocación recargan tu maná en combate. En combate usa solo los rangos más altos de tus hechizos de daño: un rango bajo de Descarga de Escarcha apenas activa Mordiescarcha a niveles altos.", pt = "Você conjura a própria água e comida (Conjurar Água, Conjurar Comida), sempre no grau mais alto. Gemas de mana (Conjurar Ágata de Mana a partir do 28, depois Conjurar Jade de Mana, Conjurar Citrino de Mana e Conjurar Rubi de Mana) e Evocação recarregam sua mana em combate. Em combate use só os graus mais altos dos seus feitiços de dano: um grau baixo de Seta de Gelo quase não ativa Queimadura de Frio em níveis altos.", ru = "Воду и еду вы создаете сами («Сотворение воды», «Сотворение пищи»), всегда высшего ранга. Камни маны («Сотворение агата маны» с 28-го, позже «Сотворение нефрита маны», «Сотворение цитрина маны» и «Сотворение рубина маны») и «Прилив сил» восполняют ману в бою. В бою используйте только высшие ранги боевых заклинаний: низкий ранг «Ледяная стрела» на высоком уровне почти не вызывает «Обморожение»." }
    },
    {
      title = { de = "Teleports und Portale", en = "Teleports and portals", fr = "Téléportations et portails", es = "Teletransportes y portales", pt = "Teleportes e portais", ru = "Телепорты и порталы" },
      text = { de = "Teleports (ab 20 und 30) und Portale (ab 40 und 50) lehrt nicht der Klassenlehrer, sondern ein Portallehrer; es gibt einen in jeder der sechs Hauptstädte. Jeder lehrt nur die Zauber seiner eigenen Stadt, also musst du alle drei Hauptstädte deiner Fraktion besuchen. Die Allianz reist nach Sturmwind, Ironforge und Darnassus, die Horde nach Orgrimmar, Undercity und Thunder Bluff. Dazu kommt auf Stufe 50 ein Teleport nach Dalaran für die Allianz; wo man ihn lernt, ist noch offen (zu prüfen).", en = "Teleports (from 20 and 30) and portals (from 40 and 50) are not taught by the class trainer but by a portal trainer; there is one in each of the six capitals. Each teaches only the spells of his own city, so you must visit all three capitals of your faction. The Alliance travels to Stormwind City, Ironforge and Darnassus, the Horde to Orgrimmar, Undercity and Thunder Bluff. At level 50 the Alliance also gets a teleport to Dalaran; where to learn it is still open (to verify).", fr = "Les téléportations (dès 20 et 30) et les portails (dès 40 et 50) ne s’apprennent pas chez le maître de classe mais chez un maître des portails ; il y en a un dans chacune des six capitales. Chacun n’enseigne que les sorts de sa ville : visitez donc les trois capitales de votre faction. L’Alliance se rend à Hurlevent, Forgefer et Darnassus, la Horde à Orgrimmar, Fossoyeuse et Thunder Bluff. Au niveau 50, l’Alliance obtient en plus une téléportation vers Dalaran ; où l’apprendre reste ouvert (à vérifier).", es = "Los teletransportes (desde el 20 y el 30) y los portales (desde el 40 y el 50) no los enseña el instructor de clase, sino un instructor de portales; hay uno en cada una de las seis capitales. Cada uno enseña solo los hechizos de su ciudad, así que debes visitar las tres capitales de tu facción. La Alianza viaja a Ciudad de Ventormenta, Forjaz y Darnassus; la Horda, a Orgrimmar, Entrañas y Cima del Trueno. En el nivel 50 la Alianza recibe además un teletransporte a Dalaran; dónde se aprende sigue abierto (por comprobar).", pt = "Teleportes (a partir do 20 e do 30) e portais (a partir do 40 e do 50) não são ensinados pelo instrutor de classe, e sim por um instrutor de portais; há um em cada uma das seis capitais. Cada um ensina só os feitiços da própria cidade, então visite as três capitais da sua facção. A Aliança vai a Ventobravo, Altaforja e Darnassus; a Horda, a Orgrimmar, Cidade Baixa e Penhasco do Trovão. No nível 50 a Aliança ganha ainda um teleporte para Dalaran; onde aprender ainda está em aberto (a verificar).", ru = "Телепортам (с 20-го и 30-го) и порталам (с 40-го и 50-го) учит не учитель класса, а учитель порталов; он есть в каждой из шести столиц. Каждый учит лишь заклинаниям своего города, поэтому посетите все три столицы своей фракции. Альянс отправляется в «Штормград», «Стальгорн» и «Дарнасс», Орда — в «Оргриммар», «Подгород» и «Громовой Утес». На 50-м уровне Альянс получает еще телепорт в Даларан; где ему учат, пока неясно (требует проверки)." }
    },
    {
      title = { de = "Schriftrollen und Bibliothek", en = "Scrolls and the library", fr = "Parchemins et bibliothèque", es = "Pergaminos y biblioteca", pt = "Pergaminhos e biblioteca", ru = "Свитки и библиотека" },
      text = { de = "Neu in Forever: Ab 6 entzifferst du mit einem eigenen Zauber Schriftrollen, die du in der Welt findest; dafür gibt es eine eigene Nebenfertigkeit. Nach der Bibliotheksquest (siehe Lehrer, Stufe 20) holst du dir in der Bibliothek deiner Fraktion einmal pro Stunde für 1 Leichte Feder ein Bündel Schriftrollen.", en = "New in Forever: from 6 you decipher scrolls found in the world with a spell of your own; it has its own secondary skill. After the library quest (see trainer, level 20) you get a bundle of scrolls in your faction’s library once per hour for 1 Light Feather.", fr = "Nouveau dans Forever : dès 6, vous déchiffrez avec un sort dédié les parchemins trouvés dans le monde ; une compétence secondaire y est liée. Après la quête de la bibliothèque (voir maître, niveau 20), vous obtenez une fois par heure, dans la bibliothèque de votre faction, un lot de parchemins contre 1 Plume légère.", es = "Nuevo en Forever: desde el 6 descifras con un hechizo propio los pergaminos que encuentras por el mundo; tiene su propia habilidad secundaria. Tras la misión de la biblioteca (ver instructor, nivel 20) obtienes una vez por hora en la biblioteca de tu facción un lote de pergaminos por 1 Pluma ligera.", pt = "Novo no Forever: a partir do 6 você decifra com um feitiço próprio os pergaminhos encontrados pelo mundo; há uma habilidade secundária própria para isso. Depois da missão da biblioteca (veja instrutor, nível 20) você ganha, uma vez por hora, na biblioteca da sua facção, um lote de pergaminhos por 1 Pluma.", ru = "Новое в Forever: с 6-го вы особым заклинанием расшифровываете свитки, найденные в мире; для этого есть отдельный вторичный навык. После задания библиотеки (см. учителя, 20-й уровень) раз в час получайте в библиотеке своей фракции пачку свитков за 1 шт. «Легкое перышко»." }
    },
    {
      title = { de = "Volk: Mensch", en = "Race: Human", fr = "Race : Humain", es = "Raza: Humano", pt = "Raça: Humano", ru = "Раса: Человек" },
      text = { de = "Gnadenlos gibt +1 % kritische Chance für Zauber und Angriffe, Unbeugsamkeit +10 % Willenskraft. Überlebenswille befreit dich aus Betäubungen (3 Min.), dazu Wachsamkeit. Guides werten das eine Prozent kritische Chance hoch, vor allem zusammen mit Magische Rüstung.", en = "Ruthless gives +1% critical chance for spells and attacks, The Human Spirit +10% Spirit. Will to Survive frees you from stuns (3 min), plus Perception. Guides rate the one percent critical chance highly, especially together with Mage Armor.", fr = "Impitoyabilité donne +1 % de chances de critique aux sorts et attaques, L'esprit humain +10 % d’Esprit. Volonté de survie vous libère des étourdissements (3 min), plus Perception. Les guides apprécient ce pour cent de critique, surtout avec Armure du mage.", es = "Crueldad da +1 % de prob. de crítico a hechizos y ataques, El espíritu humano +10 % de Espíritu. Voluntad de supervivencia te libra de aturdimientos (3 min), además de Percepción. Las guías valoran mucho ese uno por ciento de crítico, sobre todo con Armadura de mago.", pt = "Impiedoso dá +1% de chance de crítico para feitiços e ataques, O Espírito Humano +10% de Espírito. Desejo de Sobreviver livra você de atordoamentos (3 min), além de Percepção. Os guias valorizam esse um por cento de crítico, sobretudo com Armadura de Mago.", ru = "«Беспощадность» дает +1% к шансу крита для заклинаний и атак, «Человеческий дух» +10% к духу. «Воля к жизни» снимает оглушения (3 мин.), плюс «Внимательность». Гайды высоко ценят этот процент крита, особенно вместе с «Магический доспех»." },
      races = { "HUMAN" }
    },
    {
      title = { de = "Volk: Gnom", en = "Race: Gnome", fr = "Race : Gnome", es = "Raza: Gnomo", pt = "Raça: Gnomo", ru = "Раса: Гном" },
      text = { de = "Heureka! macht 8 Sek. lang direkte Zauber 10 % billiger und 10 % stärker (2 Min.); kanalisierte Zauber wie Blizzard zählen dabei als direkt. Wacher Geist gibt +5 % Mana, Entfesselungskünstler löst Verlangsamungen, dazu Technologist. Die Guides sind uneins: Einer hält Heureka! für sehr stark mit Eislanze, Blizzard und Arkane Explosion, ein anderer nennt Gnome die schwächste Wahl für Frost im Schlachtzug.", en = "Eureka! makes direct spells 10% cheaper and 10% stronger for 8 sec (2 min); channelled spells such as Blizzard count as direct. Expansive Mind gives +5% Mana, Escape Artist breaks slows, plus Engineering Specialization. Guides disagree: one rates Eureka! very strong with Ice Lance, Blizzard and Arcane Explosion, another calls Gnomes the weakest choice for Frost in raids.", fr = "Eurêka ! rend les sorts directs 10 % moins chers et 10 % plus forts pendant 8 s (2 min) ; les sorts canalisés comme Blizzard comptent comme directs. Pensée expansive donne +5 % de mana, Maître de l'évasion libère des ralentissements, plus Spécialisation (Ingénierie). Les guides divergent : l’un juge Eurêka ! très fort avec Javelot de glace, Blizzard et Explosion des arcanes, un autre fait des Gnomes le choix le plus faible pour le Givre en raid.", es = "¡Eureka! hace los hechizos directos un 10 % más baratos y un 10 % más fuertes durante 8 s (2 min); los canalizados como Ventisca cuentan como directos. Mente expansiva da +5 % de maná, Artista del escape rompe ralentizaciones, además de Especialización de ingeniería. Las guías no coinciden: una ve ¡Eureka! muy fuerte con Lanza de hielo, Ventisca y Deflagración Arcana; otra llama a los Gnomos la opción más floja para Escarcha en banda.", pt = "Eureca! deixa feitiços diretos 10% mais baratos e 10% mais fortes por 8 s (2 min); canalizados como Nevasca contam como diretos. Mente Expansiva dá +5% de mana, Artista da Fuga quebra lentidão, além de Especialização em Engenharia. Os guias discordam: um acha Eureca! muito forte com Lança de Gelo, Nevasca e Explosão Arcana; outro chama os Gnomos de pior escolha para Gelo em raide.", ru = "«Эврика!» на 8 сек. удешевляет прямые заклинания на 10% и усиливает их на 10% (2 мин.); поддерживаемые, как «Снежная буря», считаются прямыми. «Пытливый ум» дает +5% маны, «Мастер побега» снимает замедления, плюс «Инженерное дело, специализация». Гайды расходятся: один считает «Эврика!» очень сильным с «Ледяное копье», «Снежная буря» и «Чародейский взрыв», другой называет гномов самым слабым выбором для льда в рейде." },
      races = { "GNOME" }
    },
    {
      title = { de = "Volk: Himmelsgeborener der Windformer", en = "Race: Windshaper Skyborne", fr = "Race : Éolide sculpte-vents", es = "Raza: Cielonato Formavientos", pt = "Raça: Celonato Moldavento", ru = "Раса: Небеснорожденный из Ваятелей ветра" },
      text = { de = "Magier spielst du bei den Himmelsgeborenen der Allianz, die auf ihrer eigenen Startinsel beginnen. Windgesegnet gibt dauerhaft +2 % Tempo. Leylinie lesen steigert 15 Sek. lang deine Gesundheits- und Manaregeneration um 50 % (an einer Leylinie 100 %, endet beim Betreten eines Schlachtzugs) und passt gut zu Hervorrufung. Elementareinblick gibt +5 % Schaden gegen Elementare, Luftwandeln fängt Stürze ab. Ein Guide nennt sie die beste Wahl der Allianz.", en = "You play a mage with the Alliance Skyborne, who start on their own island. Wind Blessed gives a permanent +2% Haste. Read Leyline raises your Health and Mana regeneration by 50% for 15 sec (100% at a leyline, ends when you enter a raid) and goes well with Evocation. Elemental Insight gives +5% damage against elementals, Walk on Air breaks falls. One guide calls them the Alliance’s best choice.", fr = "Vous jouez le mage chez les Éolides de l’Alliance, qui commencent sur leur propre île. Bénédiction du vent donne +2 % de hâte en permanence. Lecture des lignes telluriques augmente de 50 % votre régénération de vie et de mana pendant 15 s (100 % sur une ligne tellurique, prend fin en entrant dans un raid) et se combine bien avec Evocation. Connaissance élémentaire donne +5 % de dégâts contre les élémentaires, Marche sur l’air amortit les chutes. Un guide en fait le meilleur choix de l’Alliance.", es = "Juegas al mago con los Cielonatos de la Alianza, que empiezan en su propia isla. Bendición del viento da +2 % de celeridad permanente. Leer línea Ley sube un 50 % tu regeneración de salud y maná durante 15 s (100 % en una línea ley; termina al entrar en una banda) y combina bien con Evocación. Perspicacia elemental da +5 % de daño contra elementales, Caminar sobre el aire frena las caídas. Una guía los considera la mejor opción de la Alianza.", pt = "Você joga de mago com os Celonatos da Aliança, que começam na própria ilha. Benção do Vento dá +2% de Aceleração permanente. Ler Meridiano aumenta em 50% sua regeneração de vida e mana por 15 s (100% numa linha ley; termina ao entrar numa raide) e combina bem com Evocação. Percepção Elemental dá +5% de dano contra elementais, Andar no Ar amortece quedas. Um guia os considera a melhor escolha da Aliança.", ru = "Магом вы играете за небеснорожденных Альянса, которые начинают на собственном острове. «Благословение ветра» навсегда дает +2% к скорости. «Чтение силовой линии» на 15 сек. повышает восполнение здоровья и маны на 50% (у лей-линии на 100%, прекращается при входе в рейд) и хорошо сочетается с «Прилив сил». «Знание элементалей» дает +5% урона по элементалям, «Левитация» смягчает падения. Один гайд считает их лучшим выбором Альянса." },
      races = { "SKYBORNE" }
    },
    {
      title = { de = "Volk: Orc", en = "Race: Orc", fr = "Race : Orc", es = "Raza: Orco", pt = "Raça: Orc", ru = "Раса: Орк" },
      text = { de = "Orcs können in Forever erstmals Magier werden. Kochendes Blut gibt 15 Sek. lang +10 % Angriffs- und Zaubermacht (2 Min.). Fluch brechen entfernt Flüche und senkt 8 Sek. lang erlittenen Magieschaden um 5 %, Zähigkeit verkürzt Betäubungen um 20 %; Befehlsgewalt bringt dir als Magier nichts. Guides nennen Orcs die beste Horde-Wahl für Frost.", en = "In Forever Orcs can be mages for the first time. Blood Fury gives +10% attack and spell power for 15 sec (2 min). Shatter Curse removes curses and lowers magic damage taken by 5% for 8 sec, Hardiness shortens stuns by 20%; Command does nothing for a mage. Guides call Orcs the best Horde choice for Frost.", fr = "Dans Forever, les Orcs peuvent être mages pour la première fois. Fureur sanguinaire donne +10 % de puissance d’attaque et des sorts pendant 15 s (2 min). Bris de malédictions retire les malédictions et réduit de 5 % les dégâts magiques subis pendant 8 s, Solidité raccourcit les étourdissements de 20 % ; Ordre ne sert à rien à un mage. Les guides font des Orcs le meilleur choix de la Horde pour le Givre.", es = "En Forever los Orcos pueden ser magos por primera vez. Furia sangrienta da +10 % de poder de ataque y de hechizos durante 15 s (2 min). Trizar maldición quita maldiciones y reduce un 5 % el daño mágico recibido durante 8 s, Firmeza acorta los aturdimientos un 20 %; Ordenar no le sirve a un mago. Las guías consideran a los Orcos la mejor opción de la Horda para Escarcha.", pt = "No Forever os Orcs podem ser magos pela primeira vez. Fúria Sangrenta dá +10% de poder de ataque e mágico por 15 s (2 min). Estilhaçar Maldição remove maldições e reduz em 5% o dano mágico sofrido por 8 s, Robustez encurta atordoamentos em 20%; Comando não serve para um mago. Os guias consideram os Orcs a melhor escolha da Horda para Gelo.", ru = "В Forever орки впервые могут быть магами. «Кровавое неистовство» на 15 сек. дает +10% к силе атаки и заклинаний (2 мин.). «Разбивание проклятий» снимает проклятия и на 8 сек. снижает получаемый магический урон на 5%, «Твердость» сокращает оглушения на 20%; «Властность» магу ничего не дает. Гайды называют орков лучшим выбором Орды для льда." },
      races = { "ORC" }
    },
    {
      title = { de = "Volk: Troll", en = "Race: Troll", fr = "Race : Troll", es = "Raza: Trol", pt = "Raça: Troll", ru = "Раса: Тролль" },
      text = { de = "Berserker gibt 15 Sek. lang +10 % Zauber- und Angriffstempo (3 Min.). Regeneration lässt 20 % deiner Gesundheitsregeneration im Kampf weiterlaufen, Rasche Regeneration heilt 50 % Gesundheit in 6 Sek. (kanalisiert), Wildtierschlächter gibt +5 % Schaden gegen Wildtiere. Guides nennen Trolle die zweitbeste Horde-Wahl für Frost.", en = "Berserking gives +10% casting and attack speed for 15 sec (3 min). Regeneration keeps 20% of your Health regeneration going in combat, Rapid Regeneration heals 50% Health in 6 sec (channelled), Beast Slaying gives +5% damage against beasts. Guides call Trolls the second-best Horde choice for Frost.", fr = "Berserker donne +10 % de vitesse d’incantation et d’attaque pendant 15 s (3 min). Régénération maintient 20 % de votre régénération de vie en combat, Régénération rapide rend 50 % de la vie en 6 s (canalisé), Tueur de bêtes donne +5 % de dégâts contre les bêtes. Les guides font des Trolls le deuxième choix de la Horde pour le Givre.", es = "Iracundia da +10 % de velocidad de lanzamiento y de ataque durante 15 s (3 min). Regeneración mantiene el 20 % de tu regeneración de salud en combate, Regeneración rápida cura un 50 % de salud en 6 s (canalizado), Matanza de bestias da +5 % de daño contra bestias. Las guías ven a los Trols como segunda mejor opción de la Horda para Escarcha.", pt = "Berserk dá +10% de velocidade de lançamento e de ataque por 15 s (3 min). Regeneração mantém 20% da sua regeneração de vida em combate, Regeneração Rápida cura 50% da vida em 6 s (canalizado), Matança de Feras dá +5% de dano contra feras. Os guias veem os Trolls como segunda melhor escolha da Horda para Gelo.", ru = "«Боевое исступление» на 15 сек. дает +10% к скорости применения заклинаний и атаки (3 мин.). «Регенерация» сохраняет 20% восполнения здоровья в бою, «Быстрая регенерация» лечит 50% здоровья за 6 сек. (поддерживаемое), «Убийство животных» дает +5% урона по животным. Гайды называют троллей вторым по силе выбором Орды для льда." },
      races = { "TROLL" }
    },
    {
      title = { de = "Volk: Untoter", en = "Race: Undead", fr = "Race : Mort-vivant", es = "Raza: No-muerto", pt = "Raça: Morto-vivo", ru = "Раса: Нежить" },
      text = { de = "Berührung des Grabes entzieht Gegnern mit 30 % Chance bis zu 5 % ihrer maximalen Gesundheit (15 Sek. interne Abklingzeit), seit dem 1. Dezember aber nicht mehr an Zielen unter brechbarer Kontrolle oder Wurzeln, etwa durch Frostnova. Kannibalismus stellt an Leichen alle 2 Sek. 7 % Gesundheit und Mana her, Wille der Verlassenen bricht Furcht, Bezauberung und Schlaf. Guides sehen den Vorteil eher im PvP.", en = "Touch of the Grave has a 30% chance to drain up to 5% of an enemy’s maximum Health (15 sec internal cooldown), but since 1 December not on targets under breakable control or roots, for example from Frost Nova. Cannibalize restores 7% Health and Mana every 2 sec at corpses, Will of the Forsaken breaks fear, charm and sleep. Guides see the advantage mostly in PvP.", fr = "Toucher du tombeau a 30 % de chances de drainer jusqu’à 5 % de la vie maximale d’un ennemi (recharge interne de 15 s), mais depuis le 1er décembre plus sur les cibles sous contrôle cassable ou immobilisées, par ex. par Nova de givre. Cannibalisme rend 7 % de vie et de mana toutes les 2 s sur un cadavre, Volonté des Réprouvés rompt peur, charme et sommeil. Les guides y voient surtout un avantage en JcJ.", es = "Toque de la tumba tiene un 30 % de prob. de drenar hasta un 5 % de la salud máxima de un enemigo (15 s de reutilización interna), pero desde el 1 de diciembre ya no en objetivos bajo control rompible o inmovilizados, p. ej. por Nova de Escarcha. Canibalizar recupera un 7 % de salud y maná cada 2 s en cadáveres, Voluntad de los Renegados rompe miedo, hechizo y sueño. Las guías ven la ventaja sobre todo en JcJ.", pt = "Toque do Túmulo tem 30% de chance de drenar até 5% da vida máxima de um inimigo (recarga interna de 15 s), mas desde 1º de dezembro não mais em alvos sob controle quebrável ou enraizados, p. ex. por Nova Congelante. Canibalizar recupera 7% de vida e mana a cada 2 s em cadáveres, Determinação dos Renegados quebra medo, encanto e sono. Os guias veem a vantagem sobretudo no JxJ.", ru = "«Могильное касание» с шансом 30% похищает до 5% максимального здоровья врага (внутреннее восстановление 15 сек.), но с 1 декабря не срабатывает на целях под прерываемым контролем или обездвиживанием, например от «Кольцо льда». «Каннибализм» у трупов восполняет 7% здоровья и маны каждые 2 сек., «Воля Отрекшихся» снимает страх, подчинение и сон. Гайды видят преимущество скорее в PvP." },
      races = { "UNDEAD" }
    },
    {
      title = { de = "Endgame: Schlachtzüge in Forever", en = "Endgame: raids in Forever", fr = "Endgame : raids dans Forever", es = "Endgame: bandas en Forever", pt = "Endgame: raides no Forever", ru = "Endgame: рейды в Forever" },
      text = { de = "Ab 9. Dezember öffnen drei Schlachtzüge der Stufe 60 mit wöchentlicher Sperre: „Barrow Deeps“ (10 Spieler, 8 Bosse) im Hyjal, „Hyjal Summit“ (20 Spieler, 13 Bosse) und Onyxias Hort (40 Spieler) in den Marschen von Dustwallow; die beiden neuen Namen stehen noch nicht im Client (zu prüfen). Für Onyxia braucht jedes Mitglied Drachenfeueramulett im Inventar, und Feuerwiderstand hilft. Geschmolzener Kern ist zum Start nicht dabei.", en = "From 9 December three level 60 raids open with a weekly lockout: “Barrow Deeps” (10 players, 8 bosses) inside Mount Hyjal, “Hyjal Summit” (20 players, 13 bosses) and Onyxia's Lair (40 players) in Dustwallow Marsh; the two new names are not in the client yet (to verify). For Onyxia every member needs Drakefire Amulet in their bags, and Fire resistance helps. Molten Core is not part of the start.", fr = "Dès le 9 décembre, trois raids de niveau 60 ouvrent avec un verrouillage hebdomadaire : « Barrow Deeps » (10 joueurs, 8 boss) dans Mont Hyjal, « Hyjal Summit » (20 joueurs, 13 boss) et Repaire d'Onyxia (40 joueurs) dans le Marécage d'Âprefange ; les deux nouveaux noms ne sont pas encore dans le client (à vérifier). Pour Onyxia, chaque membre doit avoir Amulette drakefeu dans ses sacs, et la résistance au Feu aide. Cœur du Magma ne fait pas partie du lancement.", es = "Desde el 9 de diciembre abren tres bandas de nivel 60 con bloqueo semanal: «Barrow Deeps» (10 jugadores, 8 jefes) en Monte Hyjal, «Hyjal Summit» (20 jugadores, 13 jefes) y Guarida de Onyxia (40 jugadores) en Marjal Revolcafango; los dos nombres nuevos aún no están en el cliente (por comprobar). Para Onyxia cada miembro necesita Amuleto Pirodraco en las bolsas, y la resistencia al Fuego ayuda. Núcleo de Magma no forma parte del inicio.", pt = "A partir de 9 de dezembro abrem três raides de nível 60 com bloqueio semanal: “Barrow Deeps” (10 jogadores, 8 chefes) em Monte Hyjal, “Hyjal Summit” (20 jogadores, 13 chefes) e Covil de Onyxia (40 jogadores) em Pântano Vadeoso; os dois nomes novos ainda não estão no cliente (a verificar). Para Onyxia cada membro precisa de Amuleto da Chama Dracônica na bolsa, e resistência a Fogo ajuda. Núcleo Derretido não faz parte do início.", ru = "С 9 декабря открываются три рейда 60-го уровня с еженедельным сохранением: «Barrow Deeps» (10 игроков, 8 боссов) внутри «Гора Хиджал», «Hyjal Summit» (20 игроков, 13 боссов) и «Логово Ониксии» (40 игроков) в «Пылевые топи»; двух новых названий еще нет в клиенте (требует проверки). Для Ониксии каждому участнику нужен «Амулет Пламени дракона» в сумке, помогает сопротивление огню. «Огненные Недра» к старту не входит." }
    },
    {
      title = { de = "Endgame: Aufgabe des Magiers", en = "Endgame: the mage’s job", fr = "Endgame : rôle du mage", es = "Endgame: tarea del mago", pt = "Endgame: papel do mago", ru = "Endgame: задача мага" },
      text = { de = "Im Schlachtzug machst du Fernkampfschaden. Dazu kommen Verwandlung, Gegenzauber, Geringen Fluch aufheben (Flüche sofort entfernen), Arkane Intelligenz bzw. Arkane Brillanz, Magie verstärken und Magie dämpfen sowie Wasser, Essen und Portale. Achte auf deine Bedrohung: Frost-Kanalisierung, Arkanes Feingefühl und Brennende Seele senken sie, Eisblock setzt sie zurück.", en = "In raids you deal ranged damage. On top come Polymorph, Counterspell, Remove Lesser Curse (remove curses at once), Arcane Intellect or Arcane Brilliance, Amplify Magic and Dampen Magic, plus water, food and portals. Watch your threat: Frost Channeling, Arcane Subtlety and Burning Soul lower it, Ice Block resets it.", fr = "En raid, vous infligez des dégâts à distance. S’y ajoutent Métamorphose, Contresort, Délivrance de la malédiction mineure (retirer les malédictions aussitôt), Intelligence des arcanes ou Illumination des arcanes, Amplification de la magie et Atténuation de la magie, ainsi que l’eau, la nourriture et les portails. Surveillez votre menace : Canalisation du givre, Subtilité des arcanes et Ame ardente la réduisent, Bloc de glace la remet à zéro.", es = "En banda haces daño a distancia. Se suman Polimorfia, Contrahechizo, Deshacer maldición inferior (quitar maldiciones al momento), Intelecto Arcano o Resplandor Arcano, Amplificar magia y Empapar magia, además de agua, comida y portales. Vigila tu amenaza: Canalización de Escarcha, Sutileza Arcana y Alma ardiente la reducen, Bloqueo de hielo la reinicia.", pt = "Em raides você causa dano à distância. Somam-se Polimorfia, Contrafeitiço, Remover Maldição Inferior (remover maldições na hora), Inteligência Arcana ou Inteligência Arcana, Amplificar Magia e Atenuar Magia, além de água, comida e portais. Cuide da ameaça: Canalização Glacial, Subterfúgio Arcano e Alma Ardente a reduzem, Bloco de Gelo a zera.", ru = "В рейде вы наносите урон издалека. Плюс «Превращение», «Антимагия», «Снятие малого проклятия» (сразу снимать проклятия), «Чародейский интеллект» или «Чародейская гениальность», «Усиление магии» и «Ослабление магии», а также вода, еда и порталы. Следите за угрозой: «Направленная сила льда», «Искусные чары» и «Пылающая душа» снижают ее, «Ледяная глыба» сбрасывает." }
    },
    {
      title = { de = "Endgame: Frost-Talente für Schlachtzüge (18/0/33)", en = "Endgame: Frost raid talents (18/0/33)", fr = "Endgame : talents Givre pour les raids (18/0/33)", es = "Endgame: talentos de Escarcha para bandas (18/0/33)", pt = "Endgame: talentos de Gelo para raides (18/0/33)", ru = "Endgame: ледяные таланты для рейдов (18/0/33)" },
      text = { de = "Frost 33: Verbesserter Frostblitz 5, Präzision 3, Eissplitter 5, Eislanze 1, Verbesserter Blizzard 1, Arktische Reichweite 2, Eisblock 1, Zertrümmern 3, Verbesserter Kältekegel 3, Kälteeinbruch 1, Eisige Finger 2, Winterkälte 5, Eisbarriere 1. Arkan 18: Zauberstab-Spezialisierung 2, Arkane Widerstandsfähigkeit 3, Arkanes Feingefühl 2, Magische Vereinnahmung 2, Arkane Konzentration 5, Arkane Geometrie 1, Arkane Meditation 3. Zwei Guides sind sich beim Kern einig (Verbesserter Frostblitz, Präzision, Eissplitter, Eislanze, Zertrümmern, Eisblock, Eisige Finger, Kälteeinbruch, Eisbarriere, Arkane Konzentration); der Rest ist austauschbar, z. B. Frost-Kanalisierung gegen Bedrohung oder Geschosssalve mit Verbrennung für mehr Schaden gegen ein Ziel.", en = "Frost 33: Improved Frostbolt 5, Precision 3, Ice Shards 5, Ice Lance 1, Improved Blizzard 1, Arctic Reach 2, Ice Block 1, Shatter 3, Improved Cone of Cold 3, Cold Snap 1, Fingers of Frost 2, Winter's Chill 5, Ice Barrier 1. Arcane 18: Wand Specialization 2, Arcane Resilience 3, Arcane Subtlety 2, Magic Absorption 2, Arcane Concentration 5, Arcane Geometry 1, Arcane Meditation 3. Two guides agree on the core (Improved Frostbolt, Precision, Ice Shards, Ice Lance, Shatter, Ice Block, Fingers of Frost, Cold Snap, Ice Barrier, Arcane Concentration); the rest can be swapped, e.g. Frost Channeling against threat or Missile Barrage with Incineration for more single-target damage.", fr = "Givre 33 : Eclair de givre amélioré 5, Précision 3, Eclats de glace 5, Javelot de glace 1, Blizzard amélioré 1, Allonge arctique 2, Bloc de glace 1, Fracasser 3, Cône de froid amélioré 3, Morsure du froid 1, Doigts de givre 2, Froid hivernal 5, Barrière de glace 1. Arcanes 18 : Spécialisation Baguette 2, Résistance des arcanes 3, Subtilité des arcanes 2, Absorption de magie 2, Concentration des arcanes 5, Géométrie des arcanes 1, Méditation des arcanes 3. Deux guides s’accordent sur le cœur (Eclair de givre amélioré, Précision, Eclats de glace, Javelot de glace, Fracasser, Bloc de glace, Doigts de givre, Morsure du froid, Barrière de glace, Concentration des arcanes) ; le reste est interchangeable, par ex. Canalisation du givre contre la menace ou Barrage de projectiles avec Incinération pour plus de dégâts sur une cible.", es = "Escarcha 33: Descarga de Escarcha mejorada 5, Precisión 3, Fragmentos de hielo 5, Lanza de hielo 1, Ventisca mejorada 1, Alcance ártico 2, Bloqueo de hielo 1, Trizar 3, Cono de frío mejorado 3, Mordedura helada 1, Dedos de Escarcha 2, Escalofrío del invierno 5, Barrera de hielo 1. Arcano 18: Especialización en varitas 2, Recuperación Arcana 3, Sutileza Arcana 2, Absorción mágica 2, Concentración Arcana 5, Geometría Arcana 1, Meditación Arcana 3. Dos guías coinciden en el núcleo (Descarga de Escarcha mejorada, Precisión, Fragmentos de hielo, Lanza de hielo, Trizar, Bloqueo de hielo, Dedos de Escarcha, Mordedura helada, Barrera de hielo, Concentración Arcana); el resto es intercambiable, p. ej. Canalización de Escarcha contra la amenaza o Tromba de misiles con Incineración para más daño a un objetivo.", pt = "Gelo 33: Seta de Gelo Aprimorada 5, Precisão 3, Estilhaços de Gelo 5, Lança de Gelo 1, Nevasca Aprimorada 1, Alcance Ártico 2, Bloco de Gelo 1, Estilhaçar 3, Cone de Frio Aprimorado 3, Ruptura do Gelo 1, Dedos Glaciais 2, Calafrio do Inverno 5, Barreira de Gelo 1. Arcano 18: Especialização em Varinha 2, Resiliência Arcana 3, Subterfúgio Arcano 2, Absorção Mágica 2, Concentração Arcana 5, Geometria Arcana 1, Meditação Arcana 3. Dois guias concordam no núcleo (Seta de Gelo Aprimorada, Precisão, Estilhaços de Gelo, Lança de Gelo, Estilhaçar, Bloco de Gelo, Dedos Glaciais, Ruptura do Gelo, Barreira de Gelo, Concentração Arcana); o resto é trocável, p. ex. Canalização Glacial contra ameaça ou Salva de Mísseis com Incineração para mais dano em alvo único.", ru = "Лед 33: «Улучшенная ледяная стрела» 5, «Точность» 3, «Ледяные осколки» 5, «Ледяное копье» 1, «Улучшенная снежная буря» 1, «Предел льда» 2, «Ледяная глыба» 1, «Обледенение» 3, «Улучшенный конус холода» 3, «Холодная хватка» 1, «Ледяные пальцы» 2, «Зимняя стужа» 5, «Ледяная преграда» 1. Тайная магия 18: «Специализация на жезлах» 2, «Чародейская стойкость» 3, «Искусные чары» 2, «Магическое поглощение» 2, «Чародейская сосредоточенность» 5, «Чародейская геометрия» 1, «Чародейская медитация» 3. В ядре два гайда сходятся («Улучшенная ледяная стрела», «Точность», «Ледяные осколки», «Ледяное копье», «Обледенение», «Ледяная глыба», «Ледяные пальцы», «Холодная хватка», «Ледяная преграда», «Чародейская сосредоточенность»); остальное взаимозаменяемо, например «Направленная сила льда» против угрозы или «Заградительные стрелы» с «Испепеление» ради урона по одной цели." }
    },
    {
      title = { de = "Endgame: Feuer und Arkan", en = "Endgame: Fire and Arcane", fr = "Endgame : Feu et Arcanes", es = "Endgame: Fuego y Arcano", pt = "Endgame: Fogo e Arcano", ru = "Endgame: огонь и тайная магия" },
      text = { de = "Laut einem Guide macht Frost im Schlachtzug meist weniger Schaden als die beiden anderen Talentbäume. Feuer spielt dort z. B. 16/32/3 oder 0/29/22, Arkan 32/16/3 oder 38/10/3. Arkan setzt auf Arkane Macht, Pyroschlag mit Aufwärmen, Stapel von Arkanschlag, Arkaner Zorn und Geistesgegenwart. Mit der zweiten Talentverteilung (ab 40) behältst du Frost zum Farmen.", en = "According to one guide Frost usually deals less damage in raids than the other two trees. Fire plays e.g. 16/32/3 or 0/29/22 there, Arcane 32/16/3 or 38/10/3. Arcane relies on Arcane Power, Pyroblast with Heating Up, stacks of Arcane Blast, Arcane Wrath and Presence of Mind. With the second spec (from 40) you keep Frost for farming.", fr = "Selon un guide, le Givre inflige en général moins de dégâts en raid que les deux autres arbres. Le Feu y joue par ex. 16/32/3 ou 0/29/22, les Arcanes 32/16/3 ou 38/10/3. Les Arcanes misent sur Pouvoir des arcanes, Explosion pyrotechnique avec Réchauffement, les cumuls de Déflagration des arcanes, Colère des arcanes et Présence spirituelle. Avec la seconde spécialisation (dès 40), vous gardez le Givre pour farmer.", es = "Según una guía, Escarcha suele hacer menos daño en banda que los otros dos árboles. Fuego juega allí, p. ej., 16/32/3 o 0/29/22; Arcano, 32/16/3 o 38/10/3. Arcano se basa en Poder Arcano, Piroexplosión con Calentamiento, acumulaciones de Explosión Arcana, Cólera Arcana y Presencia mental. Con la segunda especialización (desde el 40) conservas Escarcha para farmear.", pt = "Segundo um guia, Gelo costuma causar menos dano em raides que as outras duas árvores. Fogo joga lá, p. ex., 16/32/3 ou 0/29/22; Arcano, 32/16/3 ou 38/10/3. Arcano aposta em Poder Arcano, Ignimpacto com Aquecendo, acúmulos de Impacto Arcano, Ira Arcana e Presença de Espírito. Com a segunda especialização (a partir do 40) você mantém Gelo para farmar.", ru = "По одному гайду, лед в рейде обычно наносит меньше урона, чем две другие ветки. Огонь играет там, например, 16/32/3 или 0/29/22, тайная магия — 32/16/3 или 38/10/3. Тайная магия опирается на «Мощь тайной магии», «Огненная глыба» с «Разогрев», эффекты «Чародейская вспышка», «Чародейский гнев» и «Присутствие разума». Со второй специализацией (с 40-го) лед остается для фарма." }
    },
    {
      title = { de = "Endgame: Vorbereitung", en = "Endgame: preparation", fr = "Endgame : préparation", es = "Endgame: preparación", pt = "Endgame: preparação", ru = "Endgame: подготовка" },
      text = { de = "Farme Die Schwarzschlundfeste und Die Terrasse des Formers, die beiden neuen Dungeons für die Höchststufe; dazu Stratholme, Blackrockspitze, Blackrocktiefen, Scholomance und das Alteractal für Ausrüstung. Starte früh die Onyxia-Questreihe (Brennende Steppe für die Allianz, Ödland für die Horde). Halte Manatränke, Zauberöl, Elixiere und Manarubine bereit. Die höchsten Ränge von Frostblitz, Arkane Geschosse und Frostzauberschutz kommen aus Büchern (Fundort zu prüfen). Ausrüstung aus den neuen Schlachtzügen ist noch nicht bekannt.", en = "Farm Blackmaw Hold and The Shaper's Terrace, the two new dungeons for the level cap, plus Stratholme, Blackrock Spire, Blackrock Depths, Scholomance and Alterac Valley for gear. Start the Onyxia quest chain early (Burning Steppes for the Alliance, Badlands for the Horde). Keep Mana potions, wizard oil, elixirs and mana rubies ready. The top ranks of Frostbolt, Arcane Missiles and Frost Ward come from books (source to verify). Gear from the new raids is not known yet.", fr = "Farmez Repaire des Noiregueules et La terrasse du Façonneur, les deux nouveaux donjons du niveau maximum, ainsi que Stratholme, Pic Rochenoire, Profondeurs de Rochenoire, Scholomance et la Vallée d’Alterac pour l’équipement. Commencez tôt la suite de quêtes d’Onyxia (Steppes ardentes pour l’Alliance, Terres ingrates (Badlands) pour la Horde). Prévoyez potions de mana, huile de sorcier, élixirs et rubis de mana. Les rangs les plus élevés de Eclair de givre, Projectiles des arcanes et Gardien de givre viennent de livres (provenance à vérifier). L’équipement des nouveaux raids n’est pas encore connu.", es = "Farmea Bastión Faucenegra y El Bancal del Creador, las dos mazmorras nuevas de nivel máximo, además de Stratholme, Cumbre de Roca Negra, Profundidades de Roca Negra, Scholomance y el Valle de Alterac para equipo. Empieza pronto la cadena de Onyxia (Las Estepas Ardientes para la Alianza, Tierras Inhóspitas para la Horda). Ten listas pociones de maná, aceite de zahorí, elixires y rubíes de maná. Los rangos más altos de Descarga de Escarcha, Misiles Arcanos y Custodia de Escarcha vienen de libros (origen por comprobar). El equipo de las bandas nuevas aún no se conoce.", pt = "Farme Gruta Bocanera e O Terraço do Moldador, as duas masmorras novas do nível máximo, além de Stratholme, Pico da Rocha Negra, Abismo Rocha Negra, Scolomântia e o Vale Alterac para equipamento. Comece cedo a série de Onyxia (Estepes Ardentes para a Aliança, Ermos para a Horda). Tenha poções de mana, óleo de mago, elixires e rubis de mana. Os graus mais altos de Seta de Gelo, Mísseis Arcanos e Proteção contra Gelo vêm de livros (origem a verificar). O equipamento das raides novas ainda não é conhecido.", ru = "Фармите «Крепость Черночревов» и «Терраса Создателя» — два новых подземелья максимального уровня, а также «Стратхольм», «Вершина Черной горы», «Глубины Черной горы», «Некроситет» и Альтеракскую долину ради экипировки. Заранее начните цепочку Ониксии («Пылающие степи» для Альянса, «Бесплодные земли» для Орды). Держите зелья маны, волшебное масло, эликсиры и рубины маны. Высшие ранги «Ледяная стрела», «Чародейские снаряды» и «Защита от магии льда» дают книги (источник требует проверки). Экипировка новых рейдов пока неизвестна." }
    },
    {
      title = { de = "Endgame: Umskillen", en = "Endgame: respeccing", fr = "Endgame : changer de talents", es = "Endgame: reasignar talentos", pt = "Endgame: redistribuir talentos", ru = "Endgame: смена талантов" },
      text = { de = "Talente setzt du beim Klassenlehrer einer Hauptstadt zurück. Mit der zweiten Talentverteilung (ab 40, 50 Gold) hast du Frost zum Questen und Farmen und eine Schlachtzug-Verteilung, zwischen denen du außerhalb des Kampfes wechselst.", en = "You reset talents at a class trainer in a capital. With the second spec (from 40, 50 gold) you keep Frost for questing and farming plus a raid spec, and switch between them out of combat.", fr = "Vous réinitialisez vos talents chez un maître de classe d’une capitale. Avec la seconde spécialisation (dès 40, 50 pièces d’or), vous gardez le Givre pour les quêtes et le farm et une spécialisation de raid, et changez hors combat.", es = "Reasignas talentos con un instructor de clase de una capital. Con la segunda especialización (desde el 40, 50 de oro) tienes Escarcha para misiones y farmeo y otra para banda, y cambias fuera de combate.", pt = "Você redistribui talentos com um instrutor de classe de uma capital. Com a segunda especialização (a partir do 40, 50 de ouro) você fica com Gelo para missões e farm e outra para raide, trocando fora de combate.", ru = "Таланты сбрасываются у учителя класса в столице. Со второй специализацией (с 40-го, 50 золотых) у вас лед для заданий и фарма и рейдовая специализация, переключение вне боя." }
    }
  },
  playstyle = {
    about = { de = "Dieser Guide levelt dich als Frostmagier. Frostblitz ist bis 60 dein Hauptzauber: Er verlangsamt, darum erreichen dich Gegner selten. Ab 20 trifft Eislanze eingefrorene Ziele mit 300 % mehr Schaden; einfrieren kannst du mit Frostnova und über das Talent Erfrierung, ab 30 wirkt Eisige Finger wie ein Einfrieren. Ab 35 sammelt Frostblitz Stapel von Winterkälte für einen kräftigen Kältekegel, ab 40 schützt dich Eisbarriere und verstärkt deinen Frostschaden. Die Arkanpunkte ab 43 sparen Mana und bringen mit Geschosssalve kostenlose Arkane Geschosse. Bis 40 ist Mana dein Engpass: Wasser und Essen zauberst du selbst, den Rest erledigt der Zauberstab. Zauber weit unter deiner Stufe lösen Talente seltener aus, nutze also immer den höchsten Rang. Auf 60 spielt Frost auch im Schlachtzug, macht laut Guides aber meist weniger Schaden als Feuer oder Arkan; dafür gibt es ab 40 die zweite Talentverteilung.", en = "This guide levels you as a Frost mage. Frostbolt is your main spell until 60: it slows, so enemies rarely reach you. From 20 Ice Lance hits frozen targets for 300% more damage; you freeze them with Frost Nova and through the talent Frostbite, and from 30 Fingers of Frost acts like a freeze. From 35 Frostbolt builds stacks of Winter's Chill for a strong Cone of Cold, and from 40 Ice Barrier protects you and raises your Frost damage. The Arcane points from 43 save Mana and bring free Arcane Missiles through Missile Barrage. Until 40 Mana is your bottleneck: you conjure your own water and food, and the wand does the rest. Spells far below your level trigger talents less often, so always use the highest rank. At 60 Frost still works in raids, but according to guides it usually deals less damage than Fire or Arcane; the second spec from 40 covers that.", fr = "Ce guide vous fait monter en mage Givre. Eclair de givre est votre sort principal jusqu’à 60 : il ralentit, si bien que les ennemis vous atteignent rarement. Dès 20, Javelot de glace inflige 300 % de dégâts en plus aux cibles gelées ; vous les gelez avec Nova de givre et grâce au talent Morsure de givre, et dès 30 Doigts de givre agit comme un gel. Dès 35, Eclair de givre cumule Froid hivernal pour un Cône de froid puissant, et dès 40 Barrière de glace vous protège et augmente vos dégâts de Givre. Les points d’Arcanes dès 43 économisent le mana et offrent des Projectiles des arcanes gratuits grâce à Barrage de projectiles. Jusqu’à 40, le mana est votre limite : vous invoquez eau et nourriture vous-même, la baguette fait le reste. Les sorts très en dessous de votre niveau déclenchent moins souvent les talents : utilisez toujours le rang le plus élevé. Au niveau 60, le Givre fonctionne aussi en raid, mais selon les guides il inflige en général moins de dégâts que le Feu ou les Arcanes ; la seconde spécialisation dès 40 y répond.", es = "Esta guía te sube como mago de Escarcha. Descarga de Escarcha es tu hechizo principal hasta el 60: ralentiza, así que los enemigos rara vez te alcanzan. Desde el 20, Lanza de hielo hace un 300 % más de daño a objetivos congelados; los congelas con Nova de Escarcha y con el talento Mordiescarcha, y desde el 30 Dedos de Escarcha actúa como un congelamiento. Desde el 35, Descarga de Escarcha acumula Escalofrío del invierno para un Cono de frío fuerte, y desde el 40 Barrera de hielo te protege y aumenta tu daño de Escarcha. Los puntos de Arcano desde el 43 ahorran maná y traen Misiles Arcanos gratis con Tromba de misiles. Hasta el 40 el maná es tu límite: conjuras tu propia agua y comida, y la varita hace el resto. Los hechizos muy por debajo de tu nivel activan menos los talentos, así que usa siempre el rango más alto. En el 60 Escarcha también sirve en banda, pero según las guías suele hacer menos daño que Fuego o Arcano; para eso está la segunda especialización desde el 40.", pt = "Este guia leva você ao 60 como mago de Gelo. Seta de Gelo é seu feitiço principal até o 60: ele deixa o alvo lento, então os inimigos raramente alcançam você. A partir do 20, Lança de Gelo causa 300% a mais de dano em alvos congelados; você os congela com Nova Congelante e com o talento Queimadura de Frio, e a partir do 30 Dedos Glaciais funciona como um congelamento. A partir do 35, Seta de Gelo acumula Calafrio do Inverno para um Cone de Frio forte, e a partir do 40 Barreira de Gelo protege você e aumenta seu dano de Gelo. Os pontos de Arcano a partir do 43 poupam mana e trazem Mísseis Arcanos grátis com Salva de Mísseis. Até o 40 a mana é seu limite: você conjura a própria água e comida, e a varinha faz o resto. Feitiços muito abaixo do seu nível ativam menos os talentos, então use sempre o grau mais alto. No 60 Gelo também funciona em raides, mas segundo os guias costuma causar menos dano que Fogo ou Arcano; para isso existe a segunda especialização a partir do 40.", ru = "Этот гайд ведет вас до 60-го магом льда. «Ледяная стрела» — ваше главное заклинание до 60-го: он замедляет, поэтому враги редко до вас добираются. С 20-го «Ледяное копье» наносит замороженным целям на 300% больше урона; замораживайте их «Кольцо льда» и талантом «Обморожение», а с 30-го «Ледяные пальцы» действует как заморозка. С 35-го «Ледяная стрела» накапливает «Зимняя стужа» для сильного «Конус холода», а с 40-го «Ледяная преграда» защищает вас и усиливает урон от магии льда. Очки в тайной магии с 43-го экономят ману и дают бесплатные «Чародейские снаряды» через «Заградительные стрелы». До 40-го мана — ваше слабое место: воду и еду вы создаете сами, остальное делает жезл. Заклинания намного ниже вашего уровня реже срабатывают с талантами, поэтому всегда используйте высший ранг. На 60-м лед годится и для рейда, но, по гайдам, обычно уступает огню и тайной магии; для этого с 40-го есть вторая специализация." },
    phases = {
      {
        level = 1,
        title = { de = "Stufe 1–9", en = "Levels 1–9", fr = "Niveaux 1–9", es = "Niveles 1–9", pt = "Níveis 1–9", ru = "Уровни 1–9" },
        text = { de = "Arkane Intelligenz und Frostrüstung immer aktiv halten.\n1. Feuerball bis Stufe 4, danach Frostblitz aus größter Entfernung als Hauptzauber; er verlangsamt das Ziel.\n2. Feuerschlag, sobald bereit und der Gegner in Reichweite ist.\n3. Wird das Mana knapp, den Rest mit dem Zauberstab erledigen.\nZwischen den Kämpfen mit Wasser herbeizaubern und Essen herbeizaubern Vorrat herstellen, das spart Gold.", en = "Keep Arcane Intellect and Frost Armor up at all times.\n1. Fireball until level 4, then Frostbolt from maximum range as your main spell; it slows the target.\n2. Fire Blast as soon as it is ready and the enemy is in range.\n3. When Mana runs low, finish with the wand.\nBetween fights make a supply with Conjure Water and Conjure Food; it saves gold.", fr = "Gardez toujours Intelligence des arcanes et Armure de givre.\n1. Boule de feu jusqu’au niveau 4, ensuite Eclair de givre à portée maximale comme sort principal ; il ralentit la cible.\n2. Trait de feu dès qu’il est prêt et que l’ennemi est à portée.\n3. Quand le mana baisse, achevez à la baguette.\nEntre les combats, faites des réserves avec Invocation d'eau et Invocation de nourriture : cela économise de l’or.", es = "Mantén siempre Intelecto Arcano y Armadura de Escarcha.\n1. Bola de Fuego hasta el nivel 4; después Descarga de Escarcha desde el alcance máximo como hechizo principal; ralentiza al objetivo.\n2. Explosión de Fuego en cuanto esté listo y el enemigo esté a tu alcance.\n3. Si te queda poco maná, remata con la varita.\nEntre combates haz reservas con Conjurar agua y Conjurar comida; ahorra oro.", pt = "Mantenha sempre Inteligência Arcana e Armadura Gélida.\n1. Bola de Fogo até o nível 4; depois Seta de Gelo do alcance máximo como feitiço principal; ele deixa o alvo lento.\n2. Impacto de Fogo assim que pronto e com o inimigo no alcance.\n3. Com pouca mana, finalize com a varinha.\nEntre os combates faça estoque com Conjurar Água e Conjurar Comida; isso poupa ouro.", ru = "Всегда держите «Чародейский интеллект» и «Морозный доспех».\n1. «Огненный шар» до 4-го уровня, затем «Ледяная стрела» с максимальной дистанции как основное заклинание; он замедляет цель.\n2. «Огненный взрыв», как только готов и враг в радиусе.\n3. Когда мана на исходе, добивайте жезлом.\nМежду боями делайте запас с «Сотворение воды» и «Сотворение пищи» — это экономит золото." },
        spells = { 1459, 168, 133, 116, 2136, 5504, 587 }
      },
      {
        level = 10,
        title = { de = "Stufe 10–19 (Frostnova)", en = "Levels 10–19 (Frost Nova)", fr = "Niveaux 10–19 (Nova de givre)", es = "Niveles 10–19 (Nova de Escarcha)", pt = "Níveis 10–19 (Nova Congelante)", ru = "Уровни 10–19 (кольцо льда)" },
        text = { de = "1. Frostblitz als Hauptzauber.\n2. Feuerschlag bei jeder Gelegenheit.\n3. Kommt ein Gegner heran: Frostnova, Abstand gewinnen, weiter mit Frostblitz.\n4. Ein zweiter Gegner: Verwandlung.\n5. Zauberstab bei wenig Mana.\nAb 18 friert Erfrierung Gegner gelegentlich ein, und Geringen Fluch aufheben entfernt Flüche.", en = "1. Frostbolt as your main spell.\n2. Fire Blast whenever it is ready.\n3. An enemy closes in: Frost Nova, get distance, continue with Frostbolt.\n4. A second enemy: Polymorph.\n5. Wand when Mana is low.\nFrom 18 Frostbite freezes enemies now and then, and Remove Lesser Curse removes curses.", fr = "1. Eclair de givre comme sort principal.\n2. Trait de feu dès qu’il est prêt.\n3. Un ennemi approche : Nova de givre, prenez de la distance, continuez avec Eclair de givre.\n4. Un second ennemi : Métamorphose.\n5. Baguette quand le mana baisse.\nDès 18, Morsure de givre gèle parfois les ennemis et Délivrance de la malédiction mineure retire les malédictions.", es = "1. Descarga de Escarcha como hechizo principal.\n2. Explosión de Fuego siempre que esté listo.\n3. Se acerca un enemigo: Nova de Escarcha, toma distancia y sigue con Descarga de Escarcha.\n4. Un segundo enemigo: Polimorfia.\n5. Varita con poco maná.\nDesde el 18, Mordiescarcha congela de vez en cuando y Deshacer maldición inferior quita maldiciones.", pt = "1. Seta de Gelo como feitiço principal.\n2. Impacto de Fogo sempre que pronto.\n3. Um inimigo se aproxima: Nova Congelante, ganhe distância e continue com Seta de Gelo.\n4. Um segundo inimigo: Polimorfia.\n5. Varinha com pouca mana.\nA partir do 18, Queimadura de Frio congela de vez em quando e Remover Maldição Inferior remove maldições.", ru = "1. «Ледяная стрела» как основное заклинание.\n2. «Огненный взрыв» при каждой возможности.\n3. Враг подходит: «Кольцо льда», отойдите и продолжайте «Ледяная стрела».\n4. Второй враг: «Превращение».\n5. Жезл, когда мало маны.\nС 18-го «Обморожение» иногда замораживает врагов, а «Снятие малого проклятия» снимает проклятия." },
        spells = { 116, 2136, 122, 118, 11071, 475 }
      },
      {
        level = 20,
        title = { de = "Stufe 20–29 (Eislanze)", en = "Levels 20–29 (Ice Lance)", fr = "Niveaux 20–29 (Javelot de glace)", es = "Niveles 20–29 (Lanza de Hielo)", pt = "Níveis 20–29 (Lança de Gelo)", ru = "Уровни 20–29 (ледяное копье)" },
        text = { de = "1. Eislanze auf ein eingefrorenes Ziel (Erfrierung oder Frostnova): +300 % Schaden.\n2. Friert nichts ein: Frostnova, dann Eislanze.\n3. Frostblitz als Füller.\n4. Feuerschlag statt Eislanze, wenn das Ziel nicht eingefroren ist (gemeinsame Abklingzeit).\nAb 3 Gegnern: Frostnova, dann Flammenstoß und Arkane Explosion; Blizzard, wenn Nahkampf zu gefährlich ist. Notfall: Blinzeln, ab 25 Eisblock, ab 26 Kältekegel zum Verlangsamen.", en = "1. Ice Lance on a frozen target (Frostbite or Frost Nova): +300% damage.\n2. Nothing froze: Frost Nova, then Ice Lance.\n3. Frostbolt as filler.\n4. Fire Blast instead of Ice Lance when the target is not frozen (shared cooldown).\nFrom 3 enemies: Frost Nova, then Flamestrike and Arcane Explosion; Blizzard when melee range is too dangerous. Emergency: Blink, from 25 Ice Block, from 26 Cone of Cold to slow.", fr = "1. Javelot de glace sur une cible gelée (Morsure de givre ou Nova de givre) : +300 % de dégâts.\n2. Rien n’a gelé : Nova de givre, puis Javelot de glace.\n3. Eclair de givre pour combler.\n4. Trait de feu au lieu de Javelot de glace si la cible n’est pas gelée (temps de recharge commun).\nÀ partir de 3 ennemis : Nova de givre, puis Choc de flammes et Explosion des arcanes ; Blizzard si la mêlée est trop dangereuse. Urgence : Transfert, dès 25 Bloc de glace, dès 26 Cône de froid pour ralentir.", es = "1. Lanza de hielo sobre un objetivo congelado (Mordiescarcha o Nova de Escarcha): +300 % de daño.\n2. No se congeló nada: Nova de Escarcha y luego Lanza de hielo.\n3. Descarga de Escarcha como relleno.\n4. Explosión de Fuego en lugar de Lanza de hielo si el objetivo no está congelado (reutilización compartida).\nDesde 3 enemigos: Nova de Escarcha, luego Fogonazo y Deflagración Arcana; Ventisca si el cuerpo a cuerpo es demasiado peligroso. Emergencia: Traslación, desde el 25 Bloqueo de hielo, desde el 26 Cono de frío para ralentizar.", pt = "1. Lança de Gelo num alvo congelado (Queimadura de Frio ou Nova Congelante): +300% de dano.\n2. Nada congelou: Nova Congelante, depois Lança de Gelo.\n3. Seta de Gelo como preenchimento.\n4. Impacto de Fogo no lugar de Lança de Gelo se o alvo não estiver congelado (recarga compartilhada).\nA partir de 3 inimigos: Nova Congelante, depois Golpe Flamejante e Explosão Arcana; Nevasca se o corpo a corpo for perigoso demais. Emergência: Lampejo, a partir do 25 Bloco de Gelo, a partir do 26 Cone de Frio para deixar lento.", ru = "1. «Ледяное копье» по замороженной цели («Обморожение» или «Кольцо льда»): +300% урона.\n2. Ничего не замерзло: «Кольцо льда», затем «Ледяное копье».\n3. «Ледяная стрела» как заполнитель.\n4. «Огненный взрыв» вместо «Ледяное копье», если цель не заморожена (общее восстановление).\nС 3 врагов: «Кольцо льда», затем «Огненный столб» и «Чародейский взрыв»; «Снежная буря», если ближний бой слишком опасен. На крайний случай: «Скачок», с 25-го «Ледяная глыба», с 26-го «Конус холода» для замедления." },
        spells = { 1312002, 11071, 122, 116, 2136, 2120, 1449, 10 }
      },
      {
        level = 30,
        title = { de = "Stufe 30–39 (Eisige Finger, Winterkälte)", en = "Levels 30–39 (Fingers of Frost, Winter's Chill)", fr = "Niveaux 30–39 (Doigts de givre, Froid hivernal)", es = "Niveles 30–39 (Dedos de Escarcha, Frío invernal)", pt = "Níveis 30–39 (Dedos Congelados, Calafrio Invernal)", ru = "Уровни 30–39 (ледяные пальцы, зимняя стужа)" },
        text = { de = "1. Eislanze, wenn Eisige Finger auslöst oder das Ziel eingefroren ist; einen laufenden Frostblitz dafür abbrechen.\n2. Ab 35: Kältekegel bei 5 Stapeln Winterkälte, auch gegen ein einzelnes Ziel.\n3. Frostblitz.\n4. Ab 34 setzt Kälteeinbruch Frostnova, Kältekegel und Eisblock zurück.\nAb 3 Gegnern: Kältekegel, Eislanze auf eingefrorene Ziele, Frostnova für neue. Ab 5: Kältekegel, sobald bereit, Blizzard dazwischen, Arkane Explosion, wenn Blizzard nicht sicher kanalisiert werden kann.", en = "1. Ice Lance when Fingers of Frost triggers or the target is frozen; cancel a Frostbolt in progress for it.\n2. From 35: Cone of Cold at 5 stacks of Winter's Chill, even on a single target.\n3. Frostbolt.\n4. From 34 Cold Snap resets Frost Nova, Cone of Cold and Ice Block.\nFrom 3 enemies: Cone of Cold, Ice Lance on frozen targets, Frost Nova for new ones. From 5: Cone of Cold whenever ready, Blizzard in between, Arcane Explosion when Blizzard cannot be channelled safely.", fr = "1. Javelot de glace quand Doigts de givre se déclenche ou que la cible est gelée ; interrompez pour cela un Eclair de givre en cours.\n2. Dès 35 : Cône de froid à 5 cumuls de Froid hivernal, même contre une seule cible.\n3. Eclair de givre.\n4. Dès 34, Morsure du froid réinitialise Nova de givre, Cône de froid et Bloc de glace.\nÀ partir de 3 ennemis : Cône de froid, Javelot de glace sur les cibles gelées, Nova de givre pour les nouvelles. À partir de 5 : Cône de froid dès qu’il est prêt, Blizzard entre-temps, Explosion des arcanes si Blizzard ne peut pas être canalisé sans risque.", es = "1. Lanza de hielo cuando se active Dedos de Escarcha o el objetivo esté congelado; cancela para ello un Descarga de Escarcha en curso.\n2. Desde el 35: Cono de frío con 5 acumulaciones de Escalofrío del invierno, incluso contra un solo objetivo.\n3. Descarga de Escarcha.\n4. Desde el 34, Mordedura helada reinicia Nova de Escarcha, Cono de frío e Bloqueo de hielo.\nDesde 3 enemigos: Cono de frío, Lanza de hielo sobre los congelados, Nova de Escarcha para los nuevos. Desde 5: Cono de frío en cuanto esté listo, Ventisca entre medias, Deflagración Arcana si no puedes canalizar Ventisca con seguridad.", pt = "1. Lança de Gelo quando Dedos Glaciais ativar ou o alvo estiver congelado; cancele para isso um Seta de Gelo em andamento.\n2. A partir do 35: Cone de Frio com 5 acúmulos de Calafrio do Inverno, mesmo contra um único alvo.\n3. Seta de Gelo.\n4. A partir do 34, Ruptura do Gelo reinicia Nova Congelante, Cone de Frio e Bloco de Gelo.\nA partir de 3 inimigos: Cone de Frio, Lança de Gelo nos congelados, Nova Congelante para os novos. A partir de 5: Cone de Frio assim que pronto, Nevasca no meio, Explosão Arcana se não der para canalizar Nevasca com segurança.", ru = "1. «Ледяное копье», когда срабатывает «Ледяные пальцы» или цель заморожена; ради этого прерывайте текущий «Ледяная стрела».\n2. С 35-го: «Конус холода» при 5 эффектах «Зимняя стужа», даже против одной цели.\n3. «Ледяная стрела».\n4. С 34-го «Холодная хватка» сбрасывает «Кольцо льда», «Конус холода» и «Ледяная глыба».\nС 3 врагов: «Конус холода», «Ледяное копье» по замороженным, «Кольцо льда» для новых. С 5: «Конус холода» по готовности, между ними «Снежная буря», «Чародейский взрыв», если «Снежная буря» нельзя безопасно поддерживать." },
        spells = { 1312002, 400647, 116, 120, 11180, 12472, 122, 11958 }
      },
      {
        level = 40,
        title = { de = "Stufe 40–52 (Eisbarriere)", en = "Levels 40–52 (Ice Barrier)", fr = "Niveaux 40–52 (Barrière de glace)", es = "Niveles 40–52 (Barrera de Hielo)", pt = "Níveis 40–52 (Barreira de Gelo)", ru = "Уровни 40–52 (ледяная преграда)" },
        text = { de = "1. Eisbarriere immer aufrechterhalten: Schutz und +15 % Frostschaden.\n2. Eislanze bei Eisige Finger oder eingefrorenem Ziel.\n3. Kältekegel bei 5 Stapeln Winterkälte.\n4. Frostblitz.\nMagische Rüstung in langen Kämpfen. Ab 48 gibt Arkane Konzentration Gratiszauber und spart Mana.", en = "1. Keep Ice Barrier up at all times: protection and +15% Frost damage.\n2. Ice Lance on Fingers of Frost or a frozen target.\n3. Cone of Cold at 5 stacks of Winter's Chill.\n4. Frostbolt.\nMage Armor in long fights. From 48 Arcane Concentration gives free casts and saves Mana.", fr = "1. Gardez toujours Barrière de glace : protection et +15 % de dégâts de Givre.\n2. Javelot de glace avec Doigts de givre ou sur une cible gelée.\n3. Cône de froid à 5 cumuls de Froid hivernal.\n4. Eclair de givre.\nArmure du mage dans les longs combats. Dès 48, Concentration des arcanes offre des sorts gratuits et économise le mana.", es = "1. Mantén siempre Barrera de hielo: protección y +15 % de daño de Escarcha.\n2. Lanza de hielo con Dedos de Escarcha o sobre un objetivo congelado.\n3. Cono de frío con 5 acumulaciones de Escalofrío del invierno.\n4. Descarga de Escarcha.\nArmadura de mago en combates largos. Desde el 48, Concentración Arcana da hechizos gratis y ahorra maná.", pt = "1. Mantenha sempre Barreira de Gelo: proteção e +15% de dano de Gelo.\n2. Lança de Gelo com Dedos Glaciais ou num alvo congelado.\n3. Cone de Frio com 5 acúmulos de Calafrio do Inverno.\n4. Seta de Gelo.\nArmadura de Mago em lutas longas. A partir do 48, Concentração Arcana dá feitiços grátis e poupa mana.", ru = "1. Всегда держите «Ледяная преграда»: защита и +15% к урону от магии льда.\n2. «Ледяное копье» при «Ледяные пальцы» или по замороженной цели.\n3. «Конус холода» при 5 эффектах «Зимняя стужа».\n4. «Ледяная стрела».\n«Магический доспех» в долгих боях. С 48-го «Чародейская сосредоточенность» дает бесплатные заклинания и экономит ману." },
        spells = { 11426, 1312002, 400647, 120, 11180, 116, 6117, 11213 }
      },
      {
        level = 53,
        title = { de = "Stufe 53–59 (Geschosssalve, Arkanschlag)", en = "Levels 53–59 (Missile Barrage, Arcane Blast)", fr = "Niveaux 53–59 (Barrage de projectiles, Déflagration des Arcanes)", es = "Niveles 53–59 (Tromba de misiles, Explosión Arcana)", pt = "Níveis 53–59 (Barragem de Mísseis, Explosão Arcana)", ru = "Уровни 53–59 (шквал ракет, чародейская вспышка)" },
        text = { de = "1. Eisbarriere aktiv halten.\n2. Eislanze bei Eisige Finger oder eingefrorenem Ziel.\n3. Arkane Geschosse, wenn Geschosssalve auslöst: dann ohne Manakosten und in halber Zeit.\n4. Kältekegel bei 5 Stapeln Winterkälte.\n5. Ab 57: Arkanschlag, wenn seine Wirkung nicht aktiv ist; sie erhöht den Zauberschaden der folgenden Zauber.\n6. Frostblitz.", en = "1. Keep Ice Barrier up.\n2. Ice Lance on Fingers of Frost or a frozen target.\n3. Arcane Missiles when Missile Barrage triggers: then at no Mana cost and in half the time.\n4. Cone of Cold at 5 stacks of Winter's Chill.\n5. From 57: Arcane Blast when its effect is not active; it raises the Spell Damage of the following spells.\n6. Frostbolt.", fr = "1. Gardez Barrière de glace.\n2. Javelot de glace avec Doigts de givre ou sur une cible gelée.\n3. Projectiles des arcanes quand Barrage de projectiles se déclenche : sans coût en mana et en deux fois moins de temps.\n4. Cône de froid à 5 cumuls de Froid hivernal.\n5. Dès 57 : Déflagration des arcanes quand son effet n’est pas actif ; il augmente les dégâts des sorts suivants.\n6. Eclair de givre.", es = "1. Mantén Barrera de hielo.\n2. Lanza de hielo con Dedos de Escarcha o sobre un objetivo congelado.\n3. Misiles Arcanos cuando se active Tromba de misiles: sin coste de maná y en la mitad de tiempo.\n4. Cono de frío con 5 acumulaciones de Escalofrío del invierno.\n5. Desde el 57: Explosión Arcana cuando su efecto no esté activo; aumenta el daño con hechizos de los siguientes.\n6. Descarga de Escarcha.", pt = "1. Mantenha Barreira de Gelo.\n2. Lança de Gelo com Dedos Glaciais ou num alvo congelado.\n3. Mísseis Arcanos quando Salva de Mísseis ativar: sem custo de mana e na metade do tempo.\n4. Cone de Frio com 5 acúmulos de Calafrio do Inverno.\n5. A partir do 57: Impacto Arcano quando o efeito não estiver ativo; ele aumenta o dano mágico dos feitiços seguintes.\n6. Seta de Gelo.", ru = "1. Держите «Ледяная преграда».\n2. «Ледяное копье» при «Ледяные пальцы» или по замороженной цели.\n3. «Чародейские снаряды», когда срабатывает «Заградительные стрелы»: тогда без затрат маны и вдвое быстрее.\n4. «Конус холода» при 5 эффектах «Зимняя стужа».\n5. С 57-го: «Чародейская вспышка», если его эффект не активен; он повышает урон от следующих заклинаний.\n6. «Ледяная стрела»." },
        spells = { 11426, 1312002, 400647, 5143, 400588, 120, 11180, 400574 }
      },
      {
        level = 60,
        title = { de = "Stufe 60: Schlachtzug (Frost)", en = "Level 60: raid (Frost)", fr = "Niveau 60 : raid (Givre)", es = "Nivel 60: banda (Escarcha)", pt = "Nível 60: raide (Gelo)", ru = "Уровень 60: рейд (лед)" },
        text = { de = "1. Eisbarriere, wenn der Kampf noch über 25 Sek. dauert.\n2. Manarubin aus Manarubin herbeizaubern unter 80 % Mana.\n3. Hervorrufung unter 20 % Mana, wenn der Kampf noch über 25 Sek. dauert.\n4. Eislanze mit 2 Stapeln Eisige Finger, oder mit einem, während ein Frostblitz unterwegs ist.\n5. Kältekegel mit 5 Stapeln Winterkälte.\n6. Endet der Kampf vor dem nächsten Frostblitz: Feuerschlag, dann Eislanze.\n7. Frostblitz.\nMagische Rüstung in Bosskämpfen.", en = "1. Ice Barrier when the fight lasts more than another 25 sec.\n2. Mana ruby from Conjure Mana Ruby below 80% Mana.\n3. Evocation below 20% Mana when the fight lasts more than another 25 sec.\n4. Ice Lance with 2 stacks of Fingers of Frost, or with one while a Frostbolt is in flight.\n5. Cone of Cold with 5 stacks of Winter's Chill.\n6. If the fight ends before the next Frostbolt: Fire Blast, then Ice Lance.\n7. Frostbolt.\nMage Armor in boss fights.", fr = "1. Barrière de glace si le combat dure encore plus de 25 s.\n2. Rubis de mana de Invocation d'un rubis de mana sous 80 % de mana.\n3. Evocation sous 20 % de mana si le combat dure encore plus de 25 s.\n4. Javelot de glace avec 2 cumuls de Doigts de givre, ou avec un seul pendant qu’un Eclair de givre est en vol.\n5. Cône de froid avec 5 cumuls de Froid hivernal.\n6. Si le combat se termine avant le prochain Eclair de givre : Trait de feu, puis Javelot de glace.\n7. Eclair de givre.\nArmure du mage contre les boss.", es = "1. Barrera de hielo si al combate le quedan más de 25 s.\n2. Rubí de maná de Conjurar rubí de maná por debajo del 80 % de maná.\n3. Evocación por debajo del 20 % de maná si al combate le quedan más de 25 s.\n4. Lanza de hielo con 2 acumulaciones de Dedos de Escarcha, o con una mientras vuela un Descarga de Escarcha.\n5. Cono de frío con 5 acumulaciones de Escalofrío del invierno.\n6. Si el combate acaba antes del próximo Descarga de Escarcha: Explosión de Fuego y luego Lanza de hielo.\n7. Descarga de Escarcha.\nArmadura de mago contra jefes.", pt = "1. Barreira de Gelo se a luta ainda durar mais de 25 s.\n2. Rubi de mana de Conjurar Rubi de Mana abaixo de 80% de mana.\n3. Evocação abaixo de 20% de mana se a luta ainda durar mais de 25 s.\n4. Lança de Gelo com 2 acúmulos de Dedos Glaciais, ou com um enquanto um Seta de Gelo estiver a caminho.\n5. Cone de Frio com 5 acúmulos de Calafrio do Inverno.\n6. Se a luta acabar antes do próximo Seta de Gelo: Impacto de Fogo, depois Lança de Gelo.\n7. Seta de Gelo.\nArmadura de Mago contra chefes.", ru = "1. «Ледяная преграда», если бой продлится еще больше 25 сек.\n2. Рубин маны от «Сотворение рубина маны» при мане ниже 80%.\n3. «Прилив сил» при мане ниже 20%, если бой продлится еще больше 25 сек.\n4. «Ледяное копье» при 2 эффектах «Ледяные пальцы» или при одном, пока летит «Ледяная стрела».\n5. «Конус холода» при 5 эффектах «Зимняя стужа».\n6. Если бой закончится раньше следующего «Ледяная стрела»: «Огненный взрыв», затем «Ледяное копье».\n7. «Ледяная стрела».\n«Магический доспех» в боях с боссами." },
        spells = { 11426, 10054, 12051, 1312002, 400647, 116, 120, 11180 }
      },
      {
        level = 60,
        title = { de = "Stufe 60: Gruppe und Flächenschaden", en = "Level 60: groups and area damage", fr = "Niveau 60 : groupe et dégâts de zone", es = "Nivel 60: grupo y daño en área", pt = "Nível 60: grupo e dano em área", ru = "Уровень 60: группа и урон по площади" },
        text = { de = "Flammenstoß, wenn die Bedrohung es erlaubt, dann Blizzard, Kältekegel (möglichst mit Winterkälte) und Arkane Explosion; Frostnova hält die Gegner fest. In der Gruppe: Verwandlung auf Ansage, Gegenzauber und Geringen Fluch aufheben; Eisblock setzt deine Bedrohung zurück.", en = "Flamestrike when threat allows, then Blizzard, Cone of Cold (with Winter's Chill if possible) and Arcane Explosion; Frost Nova holds the enemies in place. In groups: Polymorph on call, Counterspell and Remove Lesser Curse; Ice Block resets your threat.", fr = "Choc de flammes si la menace le permet, puis Blizzard, Cône de froid (si possible avec Froid hivernal) et Explosion des arcanes ; Nova de givre immobilise les ennemis. En groupe : Métamorphose sur demande, Contresort et Délivrance de la malédiction mineure ; Bloc de glace remet votre menace à zéro.", es = "Fogonazo si la amenaza lo permite, luego Ventisca, Cono de frío (a ser posible con Escalofrío del invierno) y Deflagración Arcana; Nova de Escarcha inmoviliza a los enemigos. En grupo: Polimorfia cuando te lo pidan, Contrahechizo y Deshacer maldición inferior; Bloqueo de hielo reinicia tu amenaza.", pt = "Golpe Flamejante se a ameaça permitir, depois Nevasca, Cone de Frio (se possível com Calafrio do Inverno) e Explosão Arcana; Nova Congelante prende os inimigos. Em grupo: Polimorfia quando pedirem, Contrafeitiço e Remover Maldição Inferior; Bloco de Gelo zera sua ameaça.", ru = "«Огненный столб», если позволяет угроза, затем «Снежная буря», «Конус холода» (по возможности с «Зимняя стужа») и «Чародейский взрыв»; «Кольцо льда» удерживает врагов на месте. В группе: «Превращение» по команде, «Антимагия» и «Снятие малого проклятия»; «Ледяная глыба» сбрасывает вашу угрозу." },
        spells = { 2120, 10, 120, 11180, 1449, 122, 118, 2139 }
      }
    },
    stats = {
      {
        level = 1,
        order = { "SPELLDMG", "INT", "STA", "SPI", "ARMOR" },
        note = { de = "Zauberschaden und Intelligenz sind etwa gleich wichtig; die wichtigsten Plätze sind Waffe und Zauberstab.", en = "Spell Damage and Intellect matter about equally; your most important slots are the weapon and the wand.", fr = "Dégâts des sorts et Intelligence comptent à peu près autant ; vos emplacements les plus importants sont l’arme et la baguette.", es = "El daño con hechizos y la Inteligencia importan más o menos lo mismo; tus huecos más importantes son el arma y la varita.", pt = "Dano mágico e Intelecto importam quase o mesmo; seus espaços mais importantes são a arma e a varinha.", ru = "Урон от заклинаний и интеллект примерно равноценны; важнейшие ячейки — оружие и жезл." }
      },
      {
        level = 10,
        order = { "SPELLDMG", "INT", "MP5", "STA", "SPI", "ARMOR" },
        note = { de = "Ein Guide setzt dagegen die Zaubertrefferchance bis zur Obergrenze an die Spitze, danach Zauberschaden, kritische Treffer, Willenskraft, Intelligenz und Ausdauer. Präzision gibt bis zu 6 % Trefferchance.", en = "One guide instead puts Spell Hit Chance first up to the cap, then Spell Damage, critical strikes, Spirit, Intellect and Stamina. Precision gives up to 6% hit chance.", fr = "Un guide place au contraire les chances de toucher des sorts en tête jusqu’au plafond, puis les dégâts des sorts, le critique, l’Esprit, l’Intelligence et l’Endurance. Précision donne jusqu’à 6 % de toucher.", es = "Una guía pone en cambio la probabilidad de golpear con hechizos primero hasta el tope, luego daño con hechizos, golpe crítico, Espíritu, Inteligencia y Aguante. Precisión da hasta un 6 % de golpe.", pt = "Um guia põe, ao contrário, a chance de acerto de feitiço em primeiro até o limite, depois dano mágico, acerto crítico, Espírito, Intelecto e Vigor. Precisão dá até 6% de acerto.", ru = "Один гайд, напротив, ставит вероятность попадания заклинаний на первое место до предела, затем урон от заклинаний, критический удар, дух, интеллект и выносливость. «Точность» дает до 6% меткости." },
        title = { de = "Frost (Leveln)", en = "Frost (levelling)", fr = "Givre (montée de niveau)", es = "Escarcha (subida)", pt = "Gelo (subida)", ru = "Лед (прокачка)" }
      },
      {
        level = 60,
        order = { "SPELLHIT", "SPELLDMG", "SPELLCRIT", "HASTE", "INT", "SPI", "STA" },
        note = { de = "Zaubertrefferchance gegen Schlachtzugbosse bis 17 %, Präzision gibt 6 %. Werte, die Widerstände des Ziels senken, stehen zwischen Intelligenz und Willenskraft. Ein zweiter, noch vorläufiger Guide setzt Zauberschaden vor Tempo und kritische Treffer und nennt keine Trefferchance.", en = "Spell Hit Chance against raid bosses up to 17%, Precision gives 6%. Stats that lower the target’s resistances rank between Intellect and Spirit. A second, still provisional guide puts Spell Damage above Haste and critical strikes and names no hit chance.", fr = "Chances de toucher des sorts contre les boss de raid jusqu’à 17 %, Précision en donne 6 %. Les caractéristiques qui réduisent les résistances de la cible se placent entre Intelligence et Esprit. Un second guide, encore provisoire, met les dégâts des sorts avant la hâte et le critique et ne cite pas le toucher.", es = "Probabilidad de golpear con hechizos contra jefes de banda hasta el 17 %; Precisión da un 6 %. Los atributos que reducen las resistencias del objetivo van entre Inteligencia y Espíritu. Una segunda guía, aún provisional, pone el daño con hechizos por delante de la celeridad y el crítico y no cita el golpe.", pt = "Chance de acerto de feitiço contra chefes de raide até 17%; Precisão dá 6%. Atributos que reduzem as resistências do alvo ficam entre Intelecto e Espírito. Um segundo guia, ainda provisório, põe dano mágico à frente de Aceleração e crítico e não cita acerto.", ru = "Вероятность попадания заклинаний против рейдовых боссов до 17%, «Точность» дает 6%. Характеристики, снижающие сопротивления цели, стоят между интеллектом и духом. Второй, пока предварительный гайд ставит урон от заклинаний выше скорости и крита и меткость не называет." },
        title = { de = "Frost (Schlachtzug)", en = "Frost (raid)", fr = "Givre (raid)", es = "Escarcha (banda)", pt = "Gelo (raide)", ru = "Лед (рейд)" }
      }
    },
    gear = {
      {
        level = 1,
        title = { de = "Leveln ab Stufe 1", en = "Levelling from level 1", fr = "Montée de niveau dès le niveau 1", es = "Subida desde el nivel 1", pt = "Subida a partir do nível 1", ru = "Прокачка с 1-го уровня" },
        items = {
          {
            slot = "RANGED",
            item = 11287,
            alt = { 247789 },
            how = "craft",
            note = { de = "Verzauberkunst oder Auktionshaus, ab Stufe 5; die Alternative ab Stufe 1. Nur ein Guide nennt das (zu prüfen).", en = "Enchanting or the auction house, from level 5; the alternative from level 1. Only one guide names this (to verify).", fr = "Enchantement ou hôtel des ventes, dès le niveau 5 ; l’alternative dès le niveau 1. Un seul guide le cite (à vérifier).", es = "Encantamiento o casa de subastas, desde el nivel 5; la alternativa desde el nivel 1. Solo una guía lo cita (por comprobar).", pt = "Encantamento ou casa de leilões, a partir do nível 5; a alternativa a partir do nível 1. Só um guia cita isso (a verificar).", ru = "Наложение чар или аукцион, с 5-го уровня; альтернатива с 1-го. Это называет лишь один гайд (требует проверки)." }
          }
        }
      },
      {
        level = 10,
        title = { de = "Leveln ab Stufe 10", en = "Levelling from level 10", fr = "Montée de niveau dès le niveau 10", es = "Subida desde el nivel 10", pt = "Subida a partir do nível 10", ru = "Прокачка с 10-го уровня" },
        items = {
          {
            slot = "HOLDABLE",
            item = 7508,
            alt = { 7507 },
            how = "quest",
            note = { de = "Klassenquest auf Stufe 10: Menschen, Orcs und Trolle bekommen die erste Belohnung, Gnome und Untote die Alternative.", en = "Class quest at level 10: Humans, Orcs and Trolls get the first reward, Gnomes and Undead the alternative.", fr = "Quête de classe au niveau 10 : Humains, Orcs et Trolls obtiennent la première récompense, Gnomes et Morts-vivants l’alternative.", es = "Misión de clase al nivel 10: Humanos, Orcos y Trols reciben la primera recompensa; Gnomos y No-muertos, la alternativa.", pt = "Missão de classe no nível 10: Humanos, Orcs e Trolls recebem a primeira recompensa; Gnomos e Mortos-vivos, a alternativa.", ru = "Классовое задание на 10-м уровне: люди, орки и тролли получают первую награду, гномы и нежить — альтернативу." }
          },
          {
            slot = "TWOHAND",
            item = 9513,
            alt = { 9514 },
            how = "quest",
            note = { de = "Statt der Kugel aus derselben Klassenquest.", en = "Instead of the orb, from the same class quest.", fr = "À la place de l’orbe, de la même quête de classe.", es = "En lugar del orbe, de la misma misión de clase.", pt = "No lugar do orbe, da mesma missão de classe.", ru = "Вместо сферы, из того же классового задания." }
          },
          {
            slot = "RANGED",
            item = 11288,
            alt = { 263430 },
            how = "craft",
            note = { de = "Verzauberkunst oder Auktionshaus, ab Stufe 13. Himmelsgeborene bekommen die Alternative aus ihrer Klassenquest auf Stufe 10.", en = "Enchanting or the auction house, from level 13. Skyborne get the alternative from their class quest at level 10.", fr = "Enchantement ou hôtel des ventes, dès le niveau 13. Les Éolides obtiennent l’alternative par leur quête de classe du niveau 10.", es = "Encantamiento o casa de subastas, desde el nivel 13. Los Cielonatos reciben la alternativa en su misión de clase del nivel 10.", pt = "Encantamento ou casa de leilões, a partir do nível 13. Os Celonatos recebem a alternativa na missão de classe do nível 10.", ru = "Наложение чар или аукцион, с 13-го уровня. Небеснорожденные получают альтернативу за классовое задание на 10-м уровне." }
          },
          {
            slot = "CHEST",
            item = 7509,
            alt = { 7510 },
            how = "quest",
            note = { de = "Klassenquest auf Stufe 15: die Allianz bekommt die Robe, die Horde die Alternative.", en = "Class quest at level 15: the Alliance gets the robe, the Horde the alternative.", fr = "Quête de classe au niveau 15 : l’Alliance obtient la robe, la Horde l’alternative.", es = "Misión de clase al nivel 15: la Alianza recibe la túnica; la Horda, la alternativa.", pt = "Missão de classe no nível 15: a Aliança recebe o manto; a Horda, a alternativa.", ru = "Классовое задание на 15-м уровне: Альянс получает одеяние, Орда — альтернативу." }
          }
        }
      },
      {
        level = 19,
        title = { de = "Leveln ab Stufe 19", en = "Levelling from level 19", fr = "Montée de niveau dès le niveau 19", es = "Subida desde el nivel 19", pt = "Subida a partir do nível 19", ru = "Прокачка с 19-го уровня" },
        items = {
          {
            slot = "TWOHAND",
            item = 271215,
            place = { de = "Ruinen von Lordaeron", en = "Ruins of Lordaeron", fr = "Ruines de Lordaeron", es = "Ruinas de Lordaeron", pt = "Ruínas de Lordaeron", ru = "Руины Лордерона" },
            how = "drop",
            note = { de = "Beute eines Bosses, ab Stufe 19.", en = "Boss loot, from level 19.", fr = "Butin d’un boss, dès le niveau 19.", es = "Botín de un jefe, desde el nivel 19.", pt = "Saque de um chefe, a partir do nível 19.", ru = "Добыча с босса, с 19-го уровня." }
          },
          {
            slot = "LEGS",
            item = 253939,
            how = "craft",
            note = { de = "Schneiderei, ab Stufe 20. Nur ein Guide nennt das (zu prüfen).", en = "Tailoring, from level 20. Only one guide names this (to verify).", fr = "Couture, dès le niveau 20. Un seul guide le cite (à vérifier).", es = "Sastrería, desde el nivel 20. Solo una guía lo cita (por comprobar).", pt = "Alfaiataria, a partir do nível 20. Só um guia cita isso (a verificar).", ru = "Портняжное дело, с 20-го уровня. Это называет лишь один гайд (требует проверки)." }
          }
        }
      },
      {
        level = 24,
        title = { de = "Leveln ab Stufe 24", en = "Levelling from level 24", fr = "Montée de niveau dès le niveau 24", es = "Subida desde el nivel 24", pt = "Subida a partir do nível 24", ru = "Прокачка с 24-го уровня" },
        items = {
          {
            slot = "RANGED",
            item = 7001,
            place = { de = "Blackfathom-Tiefe", en = "Blackfathom Deeps", fr = "Profondeurs de Brassenoire", es = "Cavernas de Brazanegra", pt = "Profundezas Negras", ru = "Непроглядная Пучина" },
            how = "quest",
            note = { de = "Questbelohnung, ab Stufe 24.", en = "Quest reward, from level 24.", fr = "Récompense de quête, dès le niveau 24.", es = "Recompensa de misión, desde el nivel 24.", pt = "Recompensa de missão, a partir do nível 24.", ru = "Награда за задание, с 24-го уровня." }
          },
          {
            slot = "HEAD",
            item = 253977,
            how = "craft",
            note = { de = "Schneiderei, ab Stufe 25. Nur ein Guide nennt das (zu prüfen).", en = "Tailoring, from level 25. Only one guide names this (to verify).", fr = "Couture, dès le niveau 25. Un seul guide le cite (à vérifier).", es = "Sastrería, desde el nivel 25. Solo una guía lo cita (por comprobar).", pt = "Alfaiataria, a partir do nível 25. Só um guia cita isso (a verificar).", ru = "Портняжное дело, с 25-го уровня. Это называет лишь один гайд (требует проверки)." }
          },
          {
            slot = "CHEST",
            item = 7511,
            alt = { 9516, 7512, 9515 },
            how = "quest",
            note = { de = "Klassenquest auf Stufe 26: Allianz Robe oder Bluse, Horde Robe oder Tunika (die beiden letzten Alternativen).", en = "Class quest at level 26: Alliance robe or blouse, Horde robe or tunic (the last two alternatives).", fr = "Quête de classe au niveau 26 : Alliance robe ou blouse, Horde robe ou tunique (les deux dernières alternatives).", es = "Misión de clase al nivel 26: Alianza túnica o blusa, Horda túnica o casaca (las dos últimas alternativas).", pt = "Missão de classe no nível 26: Aliança manto ou blusa, Horda manto ou túnica (as duas últimas alternativas).", ru = "Классовое задание на 26-м уровне: Альянс — одеяние или блуза, Орда — одеяние или туника (две последние альтернативы)." }
          }
        }
      },
      {
        level = 30,
        title = { de = "Leveln ab Stufe 30", en = "Levelling from level 30", fr = "Montée de niveau dès le niveau 30", es = "Subida desde el nivel 30", pt = "Subida a partir do nível 30", ru = "Прокачка с 30-го уровня" },
        items = {
          {
            slot = "RANGED",
            item = 7514,
            alt = { 11263, 7513 },
            place = { de = "Marschen von Dustwallow", en = "Dustwallow Marsh", fr = "Marécage d'Âprefange", es = "Marjal Revolcafango", pt = "Pântano Vadeoso", ru = "Пылевые топи" },
            how = "quest",
            note = { de = "Klassenquest (Queststufe 38–40, mit dem Dungeon Scharlachrotes Kloster); Frost nimmt den ersten Zauberstab.", en = "Class quest (quest level 38–40, with the dungeon Scarlet Monastery); Frost takes the first wand.", fr = "Quête de classe (niveau de quête 38–40, avec le donjon Monastère écarlate) ; le Givre prend la première baguette.", es = "Misión de clase (nivel de misión 38–40, con la mazmorra Monasterio Escarlata); Escarcha elige la primera varita.", pt = "Missão de classe (nível de missão 38–40, com a masmorra Monastério Escarlate); Gelo escolhe a primeira varinha.", ru = "Классовое задание (уровень задания 38–40, с подземельем «Монастырь Алого ордена»); лед берет первый жезл." }
          },
          {
            slot = "HOLDABLE",
            item = 7685,
            place = { de = "Scharlachrotes Kloster", en = "Scarlet Monastery", fr = "Monastère écarlate", es = "Monasterio Escarlata", pt = "Monastério Escarlate", ru = "Монастырь Алого ордена" },
            how = "drop",
            note = { de = "Bossbeute, ab Stufe 32. Nur ein Guide nennt das (zu prüfen).", en = "Boss loot, from level 32. Only one guide names this (to verify).", fr = "Butin de boss, dès le niveau 32. Un seul guide le cite (à vérifier).", es = "Botín de jefe, desde el nivel 32. Solo una guía lo cita (por comprobar).", pt = "Saque de chefe, a partir do nível 32. Só um guia cita isso (a verificar).", ru = "Добыча с босса, с 32-го уровня. Это называет лишь один гайд (требует проверки)." }
          },
          {
            slot = "MAINHAND",
            item = 7714,
            place = { de = "Scharlachrotes Kloster", en = "Scarlet Monastery", fr = "Monastère écarlate", es = "Monasterio Escarlata", pt = "Monastério Escarlate", ru = "Монастырь Алого ордена" },
            how = "drop",
            note = { de = "Bossbeute, ab Stufe 34. Nur ein Guide nennt das (zu prüfen).", en = "Boss loot, from level 34. Only one guide names this (to verify).", fr = "Butin de boss, dès le niveau 34. Un seul guide le cite (à vérifier).", es = "Botín de jefe, desde el nivel 34. Solo una guía lo cita (por comprobar).", pt = "Saque de chefe, a partir do nível 34. Só um guia cita isso (a verificar).", ru = "Добыча с босса, с 34-го уровня. Это называет лишь один гайд (требует проверки)." }
          }
        }
      },
      {
        level = 40,
        title = { de = "Leveln ab Stufe 40", en = "Levelling from level 40", fr = "Montée de niveau dès le niveau 40", es = "Subida desde el nivel 40", pt = "Subida a partir do nível 40", ru = "Прокачка с 40-го уровня" },
        items = {
          {
            slot = "HOLDABLE",
            item = 7515,
            place = { de = "Marschen von Dustwallow", en = "Dustwallow Marsh", fr = "Marécage d'Âprefange", es = "Marjal Revolcafango", pt = "Pântano Vadeoso", ru = "Пылевые топи" },
            how = "quest",
            note = { de = "Klassenquest (Queststufe 40, mit dem Dungeon Uldaman).", en = "Class quest (quest level 40, with the dungeon Uldaman).", fr = "Quête de classe (niveau de quête 40, avec le donjon Uldaman).", es = "Misión de clase (nivel de misión 40, con la mazmorra Uldaman).", pt = "Missão de classe (nível de missão 40, com a masmorra Uldaman).", ru = "Классовое задание (уровень задания 40, с подземельем «Ульдаман»)." }
          },
          {
            slot = "TWOHAND",
            item = 9517,
            place = { de = "Marschen von Dustwallow", en = "Dustwallow Marsh", fr = "Marécage d'Âprefange", es = "Marjal Revolcafango", pt = "Pântano Vadeoso", ru = "Пылевые топи" },
            how = "quest",
            note = { de = "Statt der Kugel aus derselben Quest.", en = "Instead of the orb, from the same quest.", fr = "À la place de l’orbe, de la même quête.", es = "En lugar del orbe, de la misma misión.", pt = "No lugar do orbe, da mesma missão.", ru = "Вместо сферы, из того же задания." }
          }
        }
      },
      {
        level = 49,
        title = { de = "Leveln ab Stufe 49", en = "Levelling from level 49", fr = "Montée de niveau dès le niveau 49", es = "Subida desde el nivel 49", pt = "Subida a partir do nível 49", ru = "Прокачка с 49-го уровня" },
        items = {
          {
            slot = "WAIST",
            item = 11662,
            place = { de = "Blackrocktiefen", en = "Blackrock Depths", fr = "Profondeurs de Rochenoire", es = "Profundidades de Roca Negra", pt = "Abismo Rocha Negra", ru = "Глубины Черной горы" },
            how = "drop",
            note = { de = "Bossbeute, ab Stufe 49. Nur ein Guide nennt das (zu prüfen).", en = "Boss loot, from level 49. Only one guide names this (to verify).", fr = "Butin de boss, dès le niveau 49. Un seul guide le cite (à vérifier).", es = "Botín de jefe, desde el nivel 49. Solo una guía lo cita (por comprobar).", pt = "Saque de chefe, a partir do nível 49. Só um guia cita isso (a verificar).", ru = "Добыча с босса, с 49-го уровня. Это называет лишь один гайд (требует проверки)." }
          },
          {
            slot = "MAINHAND",
            item = 20035,
            place = { de = "Azshara", en = "Azshara", fr = "Azshara", es = "Azshara", pt = "Azshara", ru = "Азшара" },
            how = "quest",
            note = { de = "Klassenquest (Queststufe 52, mit dem Dungeon Versunkener Tempel); eine von drei Belohnungen.", en = "Class quest (quest level 52, with the dungeon Sunken Temple); one of three rewards.", fr = "Quête de classe (niveau de quête 52, avec le donjon Temple englouti) ; une des trois récompenses.", es = "Misión de clase (nivel de misión 52, con la mazmorra Templo Sumergido); una de tres recompensas.", pt = "Missão de classe (nível de missão 52, com a masmorra Templo Submerso); uma de três recompensas.", ru = "Классовое задание (уровень задания 52, с подземельем «Затонувший храм»); одна из трех наград." }
          },
          {
            slot = "NECK",
            item = 20037,
            place = { de = "Azshara", en = "Azshara", fr = "Azshara", es = "Azshara", pt = "Azshara", ru = "Азшара" },
            how = "quest",
            note = { de = "Andere Wahl derselben Quest.", en = "Another choice from the same quest.", fr = "Autre choix de la même quête.", es = "Otra opción de la misma misión.", pt = "Outra escolha da mesma missão.", ru = "Другой вариант награды того же задания." }
          },
          {
            slot = "TRINKET",
            item = 20036,
            place = { de = "Azshara", en = "Azshara", fr = "Azshara", es = "Azshara", pt = "Azshara", ru = "Азшара" },
            how = "quest",
            note = { de = "Andere Wahl derselben Quest.", en = "Another choice from the same quest.", fr = "Autre choix de la même quête.", es = "Otra opción de la misma misión.", pt = "Outra escolha da mesma missão.", ru = "Другой вариант награды того же задания." }
          },
          {
            slot = "CHEST",
            item = 14136,
            how = "craft",
            note = { de = "Schneiderei, ab Stufe 52. Nur ein Guide nennt das (zu prüfen).", en = "Tailoring, from level 52. Only one guide names this (to verify).", fr = "Couture, dès le niveau 52. Un seul guide le cite (à vérifier).", es = "Sastrería, desde el nivel 52. Solo una guía lo cita (por comprobar).", pt = "Alfaiataria, a partir do nível 52. Só um guia cita isso (a verificar).", ru = "Портняжное дело, с 52-го уровня. Это называет лишь один гайд (требует проверки)." }
          },
          {
            slot = "WRIST",
            item = 16683,
            place = { de = "Blackrockspitze", en = "Blackrock Spire", fr = "Pic Rochenoire", es = "Cumbre de Roca Negra", pt = "Pico da Rocha Negra", ru = "Вершина Черной горы" },
            how = "drop",
            note = { de = "Beute im unteren Teil, ab Stufe 52. Nur ein Guide nennt das (zu prüfen).", en = "Loot in the lower part, from level 52. Only one guide names this (to verify).", fr = "Butin de la partie inférieure, dès le niveau 52. Un seul guide le cite (à vérifier).", es = "Botín de la parte inferior, desde el nivel 52. Solo una guía lo cita (por comprobar).", pt = "Saque da parte inferior, a partir do nível 52. Só um guia cita isso (a verificar).", ru = "Добыча в нижней части, с 52-го уровня. Это называет лишь один гайд (требует проверки)." }
          },
          {
            slot = "FEET",
            item = 16682,
            place = { de = "Stratholme", en = "Stratholme", fr = "Stratholme", es = "Stratholme", pt = "Stratholme", ru = "Стратхольм" },
            how = "drop",
            note = { de = "Bossbeute, ab Stufe 54. Nur ein Guide nennt das (zu prüfen).", en = "Boss loot, from level 54. Only one guide names this (to verify).", fr = "Butin de boss, dès le niveau 54. Un seul guide le cite (à vérifier).", es = "Botín de jefe, desde el nivel 54. Solo una guía lo cita (por comprobar).", pt = "Saque de chefe, a partir do nível 54. Só um guia cita isso (a verificar).", ru = "Добыча с босса, с 54-го уровня. Это называет лишь один гайд (требует проверки)." }
          },
          {
            slot = "HANDS",
            item = 13253,
            place = { de = "Blackrockspitze", en = "Blackrock Spire", fr = "Pic Rochenoire", es = "Cumbre de Roca Negra", pt = "Pico da Rocha Negra", ru = "Вершина Черной горы" },
            how = "drop",
            note = { de = "Bossbeute, ab Stufe 55. Nur ein Guide nennt das (zu prüfen).", en = "Boss loot, from level 55. Only one guide names this (to verify).", fr = "Butin de boss, dès le niveau 55. Un seul guide le cite (à vérifier).", es = "Botín de jefe, desde el nivel 55. Solo una guía lo cita (por comprobar).", pt = "Saque de chefe, a partir do nível 55. Só um guia cita isso (a verificar).", ru = "Добыча с босса, с 55-го уровня. Это называет лишь один гайд (требует проверки)." }
          },
          {
            slot = "LEGS",
            item = 16687,
            place = { de = "Stratholme", en = "Stratholme", fr = "Stratholme", es = "Stratholme", pt = "Stratholme", ru = "Стратхольм" },
            how = "drop",
            note = { de = "Bossbeute, ab Stufe 56. Nur ein Guide nennt das (zu prüfen).", en = "Boss loot, from level 56. Only one guide names this (to verify).", fr = "Butin de boss, dès le niveau 56. Un seul guide le cite (à vérifier).", es = "Botín de jefe, desde el nivel 56. Solo una guía lo cita (por comprobar).", pt = "Saque de chefe, a partir do nível 56. Só um guia cita isso (a verificar).", ru = "Добыча с босса, с 56-го уровня. Это называет лишь один гайд (требует проверки)." }
          },
          {
            slot = "TWOHAND",
            item = 944,
            how = "world",
            note = { de = "Weltbeute, ab Stufe 56; statt Waffe und Nebenhand. Nur ein Guide nennt das (zu prüfen).", en = "World drop, from level 56; instead of weapon and off-hand. Only one guide names this (to verify).", fr = "Butin aléatoire, dès le niveau 56 ; à la place de l’arme et de la main gauche. Un seul guide le cite (à vérifier).", es = "Botín del mundo, desde el nivel 56; en lugar de arma y mano izquierda. Solo una guía lo cita (por comprobar).", pt = "Saque do mundo, a partir do nível 56; no lugar de arma e mão secundária. Só um guia cita isso (a verificar).", ru = "Случайная добыча, с 56-го уровня; вместо оружия и левой руки. Это называет лишь один гайд (требует проверки)." }
          }
        }
      },
      {
        level = 60,
        title = { de = "Vor dem Schlachtzug: Frost (Stufe 60, ein Guide, zu prüfen)", en = "Pre-raid: Frost (level 60, one guide, to verify)", fr = "Avant le raid : Givre (niveau 60, un guide, à vérifier)", es = "Antes de la banda: Escarcha (nivel 60, una guía, por comprobar)", pt = "Antes da raide: Gelo (nível 60, um guia, a verificar)", ru = "До рейда: лед (уровень 60, один гайд, требует проверки)" },
        items = {
          {
            slot = "HEAD",
            item = 226935,
            alt = { 22065, 22267 },
            how = "quest",
            note = { de = "Tier-0,5-Questreihe; die erste Alternative ist eine ältere Nummer desselben Teils, die zweite Bossbeute in Blackrockspitze.", en = "Tier 0.5 quest line; the first alternative is an older number of the same item, the second is boss loot in Blackrock Spire.", fr = "Suite de quêtes Tier 0.5 ; la première alternative est un ancien numéro du même objet, la seconde un butin de boss à Pic Rochenoire.", es = "Cadena Tier 0.5; la primera alternativa es un número antiguo del mismo objeto, la segunda botín de jefe en Cumbre de Roca Negra.", pt = "Série Tier 0.5; a primeira alternativa é um número antigo do mesmo item, a segunda é saque de chefe em Pico da Rocha Negra.", ru = "Цепочка Tier 0.5; первая альтернатива — старый номер того же предмета, вторая — добыча с босса в «Вершина Черной горы»." }
          },
          {
            slot = "NECK",
            item = 22403,
            place = { de = "Stratholme", en = "Stratholme", fr = "Stratholme", es = "Stratholme", pt = "Stratholme", ru = "Стратхольм" },
            how = "drop"
          },
          {
            slot = "SHOULDER",
            item = 226936,
            alt = { 22068, 19050 },
            how = "quest",
            note = { de = "Tier-0,5-Questreihe; die erste Alternative ist eine ältere Nummer desselben Teils, die zweite kommt aus der Schneiderei.", en = "Tier 0.5 quest line; the first alternative is an older number of the same item, the second comes from Tailoring.", fr = "Suite de quêtes Tier 0.5 ; la première alternative est un ancien numéro du même objet, la seconde vient de la Couture.", es = "Cadena Tier 0.5; la primera alternativa es un número antiguo del mismo objeto, la segunda viene de Sastrería.", pt = "Série Tier 0.5; a primeira alternativa é um número antigo do mesmo item, a segunda vem da Alfaiataria.", ru = "Цепочка Tier 0.5; первая альтернатива — старый номер того же предмета, вторая — из портняжного дела." }
          },
          {
            slot = "BACK",
            item = 272411,
            how = "vendor",
            note = { de = "Händler in der Hafenstadt im südlichen Schlingendorntal, für 75 Angelaufener Real aus Undermine.", en = "Vendor in the port town in southern Stranglethorn Vale, for 75 Tarnished Undermine Real.", fr = "Marchand de la ville portuaire au sud de Vallée de Strangleronce, contre 75 Réal de Terremine terni.", es = "Vendedor del puerto del sur de Vega de Tuercespina, a cambio de 75 Real deslustrado de Minahonda.", pt = "Vendedor da cidade portuária no sul de Selva do Espinhaço, por 75 Real da Inframina Desgastado.", ru = "Торговец в портовом городе на юге локации «Тернистая долина», за 75 шт. «Потускневший реал Нижней шахты»." }
          },
          {
            slot = "CHEST",
            item = 14152,
            alt = { 14136 },
            how = "craft",
            note = { de = "Schneiderei (wird beim Aufheben gebunden), ab Stufe 57.", en = "Tailoring (binds when picked up), from level 57.", fr = "Couture (lié quand ramassé), dès le niveau 57.", es = "Sastrería (se liga al recogerlo), desde el nivel 57.", pt = "Alfaiataria (vinculado ao pegar), a partir do nível 57.", ru = "Портняжное дело (персональный при поднятии), с 57-го уровня." }
          },
          {
            slot = "WRIST",
            item = 226929,
            alt = { 22063, 16683 },
            how = "quest",
            note = { de = "Aus der Tier-0,5-Questreihe.", en = "From the Tier 0.5 quest line.", fr = "De la suite de quêtes Tier 0.5.", es = "De la cadena de misiones Tier 0.5.", pt = "Da série de missões Tier 0.5.", ru = "Из цепочки заданий Tier 0.5." }
          },
          {
            slot = "HANDS",
            item = 226930,
            alt = { 13253 },
            how = "quest",
            note = { de = "Aus der Tier-0,5-Questreihe.", en = "From the Tier 0.5 quest line.", fr = "De la suite de quêtes Tier 0.5.", es = "De la cadena de misiones Tier 0.5.", pt = "Da série de missões Tier 0.5.", ru = "Из цепочки заданий Tier 0.5." }
          },
          {
            slot = "WAIST",
            item = 18405,
            alt = { 11662 },
            how = "craft",
            note = { de = "Schneiderei, ab Stufe 57.", en = "Tailoring, from level 57.", fr = "Couture, dès le niveau 57.", es = "Sastrería, desde el nivel 57.", pt = "Alfaiataria, a partir do nível 57.", ru = "Портняжное дело, с 57-го уровня." }
          },
          {
            slot = "LEGS",
            item = 226933,
            alt = { 22067, 16687 },
            how = "quest",
            note = { de = "Aus der Tier-0,5-Questreihe.", en = "From the Tier 0.5 quest line.", fr = "De la suite de quêtes Tier 0.5.", es = "De la cadena de misiones Tier 0.5.", pt = "Da série de missões Tier 0.5.", ru = "Из цепочки заданий Tier 0.5." }
          },
          {
            slot = "FEET",
            item = 226931,
            alt = { 16682 },
            how = "quest",
            note = { de = "Aus der Tier-0,5-Questreihe.", en = "From the Tier 0.5 quest line.", fr = "De la suite de quêtes Tier 0.5.", es = "De la cadena de misiones Tier 0.5.", pt = "Da série de missões Tier 0.5.", ru = "Из цепочки заданий Tier 0.5." }
          },
          {
            slot = "FINGER",
            item = 272406,
            how = "vendor",
            note = { de = "Händler in der Hafenstadt im südlichen Schlingendorntal, für 75 Angelaufener Real aus Undermine.", en = "Vendor in the port town in southern Stranglethorn Vale, for 75 Tarnished Undermine Real.", fr = "Marchand de la ville portuaire au sud de Vallée de Strangleronce, contre 75 Réal de Terremine terni.", es = "Vendedor del puerto del sur de Vega de Tuercespina, a cambio de 75 Real deslustrado de Minahonda.", pt = "Vendedor da cidade portuária no sul de Selva do Espinhaço, por 75 Real da Inframina Desgastado.", ru = "Торговец в портовом городе на юге локации «Тернистая долина», за 75 шт. «Потускневший реал Нижней шахты»." }
          },
          {
            slot = "FINGER",
            item = 22339,
            place = { de = "Blackrockspitze", en = "Blackrock Spire", fr = "Pic Rochenoire", es = "Cumbre de Roca Negra", pt = "Pico da Rocha Negra", ru = "Вершина Черной горы" },
            how = "drop",
            note = { de = "Bossbeute im oberen Teil, ab Stufe 58.", en = "Boss loot in the upper part, from level 58.", fr = "Butin de boss dans la partie supérieure, dès le niveau 58.", es = "Botín de jefe en la parte superior, desde el nivel 58.", pt = "Saque de chefe na parte superior, a partir do nível 58.", ru = "Добыча с босса в верхней части, с 58-го уровня." }
          },
          {
            slot = "TRINKET",
            item = 272438,
            how = "vendor",
            note = { de = "Händler in der Hafenstadt im südlichen Schlingendorntal, für 125 Angelaufener Real aus Undermine.", en = "Vendor in the port town in southern Stranglethorn Vale, for 125 Tarnished Undermine Real.", fr = "Marchand de la ville portuaire au sud de Vallée de Strangleronce, contre 125 Réal de Terremine terni.", es = "Vendedor del puerto del sur de Vega de Tuercespina, a cambio de 125 Real deslustrado de Minahonda.", pt = "Vendedor da cidade portuária no sul de Selva do Espinhaço, por 125 Real da Inframina Desgastado.", ru = "Торговец в портовом городе на юге локации «Тернистая долина», за 125 шт. «Потускневший реал Нижней шахты»." }
          },
          {
            slot = "TRINKET",
            item = 13968,
            place = { de = "Blackrockspitze", en = "Blackrock Spire", fr = "Pic Rochenoire", es = "Cumbre de Roca Negra", pt = "Pico da Rocha Negra", ru = "Вершина Черной горы" },
            how = "quest",
            note = { de = "Questbelohnung für Allianz und Horde (je eine eigene Quest).", en = "Quest reward for Alliance and Horde (one quest each).", fr = "Récompense de quête pour l’Alliance et la Horde (une quête chacune).", es = "Recompensa de misión para Alianza y Horda (una misión cada una).", pt = "Recompensa de missão para Aliança e Horda (uma missão cada).", ru = "Награда за задание для Альянса и Орды (у каждой свое)." }
          },
          {
            slot = "MAINHAND",
            item = 22383,
            how = "craft",
            note = { de = "Schmiedekunst (wird beim Anlegen gebunden), ab Stufe 59.", en = "Blacksmithing (binds when equipped), from level 59.", fr = "Forge (lié quand équipé), dès le niveau 59.", es = "Herrería (se liga al equiparlo), desde el nivel 59.", pt = "Ferraria (vinculado ao equipar), a partir do nível 59.", ru = "Кузнечное дело (персональный при надевании), с 59-го уровня." }
          },
          {
            slot = "HOLDABLE",
            item = 19310,
            how = "pvp",
            note = { de = "Ruf „Ehrfürchtig“ im Alteractal.", en = "Exalted in Alterac Valley.", fr = "Exalté dans la Vallée d’Alterac.", es = "Exaltado en el Valle de Alterac.", pt = "Exaltado no Vale Alterac.", ru = "Превознесение в Альтеракской долине." }
          },
          {
            slot = "TWOHAND",
            item = 944,
            how = "world",
            note = { de = "Statt Waffe und Nebenhand.", en = "Instead of weapon and off-hand.", fr = "À la place de l’arme et de la main gauche.", es = "En lugar de arma y mano izquierda.", pt = "No lugar de arma e mão secundária.", ru = "Вместо оружия и левой руки." }
          },
          {
            slot = "RANGED",
            item = 19108,
            how = "pvp",
            note = { de = "Questbelohnung im Alteractal.", en = "Quest reward in Alterac Valley.", fr = "Récompense de quête dans la Vallée d’Alterac.", es = "Recompensa de misión en el Valle de Alterac.", pt = "Recompensa de missão no Vale Alterac.", ru = "Награда за задание в Альтеракской долине." }
          }
        }
      }
    },
    sources = { "Method", "Warcraft Tavern", "Icy Veins", "Blizzard", "talentsforever.com", "ForeverChanges" }
  }
})
