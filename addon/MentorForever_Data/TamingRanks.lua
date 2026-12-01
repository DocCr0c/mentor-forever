-- Mentor Forever – Zähm-Tiere für Begleiter-Ränge, die in Taming.lua (erzeugt) noch kein Tier hatten.
-- Von Hand gepflegt, nur Fakten mit Quelle (src = Quelle des gelehrten Rangs, loc = Quelle der Koordinaten).
-- Gleiches Format wie Taming (docs/mentor/schnittstellen.md); die Einträge werden an MentorForever_Data.Taming
-- angehängt, damit Karte, Fenster und Guide sie wie alle anderen Zähm-Orte nutzen.
-- check = true: noch nicht im Spiel bestätigt.

MentorForever_Data = MentorForever_Data or {}
local D = MentorForever_Data
D.Taming = D.Taming or {}
for _, e in ipairs({
  { npc = 4724, family = "Tallstrider", minLevel = 30, maxLevel = 31, map = 1443, x = 0.376, y = 0.318, abilities = { { spell = 1265901 }, { spell = 23099 } }, name = { enUS = "Sandstrider" }, src = "petopia", loc = "wiki", check = true }, -- nur ein Punkt (Wiki, Forever-Karte); Desolace in Forever stark verändert
  { npc = 4725, family = "Tallstrider", minLevel = 39, maxLevel = 40, map = 1443, x = 0.31, y = 0.748, abilities = { { spell = 1265902 }, { spell = 1755 }, { spell = 23099 } }, name = { enUS = "Crazed Sandstrider" }, src = "petopia", loc = "wiki", check = true }, -- Stufe: Petopia 39–40, Wiki 37–39; nur ein Punkt (Wiki, Forever-Karte)
  { npc = 4342, family = "Crocolisk", minLevel = 36, maxLevel = 37, map = 1445, x = 0.292, y = 0.484, abilities = { { spell = 1264929 } }, name = { enUS = "Drywallow Vicejaw" }, src = "petopia", loc = "wiki", check = true }, -- Punkt von der Classic-Karte (Wiki); in Forever nur durch Petopia belegt
}) do
  table.insert(D.Taming, e)
end
