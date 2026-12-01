# Grafiken von Mentor Forever

Alle Dateien sind TGA mit 32 Bit (Farbe plus Alphakanal), unkomprimiert, Größen als Zweierpotenz. Erzeugt mit `tools/media/build_media.py` aus den freigegebenen Vorlagen in `tools/media/src/`. Nicht von Hand ändern, sondern Vorlage tauschen und das Skript neu laufen lassen. Keine Grafiken von Blizzard.

Pfad im Spiel: `Interface\AddOns\MentorForever\Media\<Ordner>\<slug>.tga`. Welche Dateien fertig sind, steht in `Ready.lua` (`ns.MediaReady`).

## Ordner

| Ordner | Größe | Inhalt |
|---|---|---|
| `Icons/<slug>.tga` | 64 × 64 | 30 Symbole. Das Addon-Symbol heißt `mentor`. |
| `Icons/Small/<slug>.tga` | 32 × 32 | Dieselben Symbole klein, für Anzeigen bis etwa 24 Pixel (Statusmarken, Kartenpins, Listen). Bleibt beim starken Verkleinern ruhiger. |
| `Frames/<slug>.tga` | 128 × 128 | 8 Rahmen. Leinwand doppelt so groß wie das Symbol, Symbol liegt im Bereich 32..96. Also Rahmen doppelt so groß wie das Symbol und mittig darauf legen. |
| `Flipbooks/<slug>.tga` | 1024 × 1024 oder 1024 × 512 | Die 3 bewegten Rahmen als Bildfolge, Zellen 128 × 128 wie `Frames`. Ersetzt beim Abspielen den Standrahmen. |
| `Glow/schein.tga` | 128 × 128 | Weißer, weicher Schein um das Symbol (Mitte frei), zum Einfärben mit `SetVertexColor` und Mischmodus `ADD`, falls ein Leuchten im Code animiert werden soll. |
| `Glow/funke.tga` | 32 × 32 | Einzelner goldener Funke, wie er beim nächsten Schritt um den Rahmen läuft. |

## Flipbooks

| Slug | Raster | Bilder | Dauer | Bewegung |
|---|---|---|---|---|
| `naechster-schritt` | 8 × 8 | 64 | 2,8 s | pulsiert zweimal hellgrün mit goldenem Schein, zwei Funken laufen einmal um |
| `empfohlen` | 8 × 4 | 32 | 3,2 s | schimmert langsam (Deckkraft 0,8 bis 1) |
| `nachholen` | 8 × 4 | 32 | 2,6 s | pulsiert langsam orange mit goldenem Schein |

Jede Schleife ist nahtlos. Beispiel:

```lua
local tex = button:CreateTexture(nil, "OVERLAY")
tex:SetTexture([[Interface\AddOns\MentorForever\Media\Flipbooks\naechster-schritt.tga]])
tex:SetSize(iconSize * 2, iconSize * 2)
tex:SetPoint("CENTER", button.Icon)
local group = tex:CreateAnimationGroup()
group:SetLooping("REPEAT")
local anim = group:CreateAnimation("FlipBook")
anim:SetFlipBookRows(8)
anim:SetFlipBookColumns(8)
anim:SetFlipBookFrames(64)
anim:SetDuration(2.8)
group:Play()
```

Werte für Raster, Bilder und Dauer stehen auch in `ns.MediaReady.flipbook`.

## Slugs

Symbole (`Icons`):

| Slug | Wofür |
|---|---|
| `mentor` | Addon-Symbol in der Addon-Liste und im Fenstertitel (Kompassrose, klassenneutral) |
| `minimap` | Minimap-Knopf, öffnet Mentor |
| `minimap-offen` | Minimap-Knopf mit roter Zählmarke für offene Aufgaben (Zahl ist fest „3“ eingezeichnet, siehe Hinweis) |
| `talentpunkt` | Talentpunkt der Stufe |
| `lehrer` | Was beim Klassenlehrer wartet |
| `begleiter` | Tier zähmen, Fähigkeiten des Begleiters |
| `tipp` | Hinweis zur Stufe |
| `makro` | Makro, das ab dieser Stufe nützt |
| `stufenaufstieg` | Kopf der Stufen-Karte beim Aufstieg |
| `umskillen` | Mit 60 Talente beim Lehrer neu verteilen |
| `status-lernen` | Statusmarke: empfohlen, jetzt lernen (grün) |
| `status-ueberspringen` | Statusmarke: lohnt nicht, überspringen (rot) |
| `status-optional` | Statusmarke: nützlich, kein Muss (silber) |
| `status-erledigt` | Statusmarke: abgehakt (gold) |
| `status-nachholen` | Statusmarke: von früherer Stufe offen (orange) |
| `punkte-setzen` | Knopf: fällige Talentpunkte nach dem Pfad setzen |
| `empfohlenes-lernen` | Knopf: beim Lehrer nur Empfohlenes lernen |
| `makro-anlegen` | Knopf: Makro im Spiel anlegen |
| `auf-karte-zeigen` | Knopf: Zähm-Ort auf der Karte markieren |
| `lehrer-finden` | Knopf: nächsten Klassenlehrer suchen und markieren |
| `plan-leveln` | Knopf: Talentplan fürs Leveln |
| `plan-raid` | Knopf: Raid-Build |
| `pin-zaehm-ort` | Kartenpin für einen Zähm-Ort |
| `pin-lehrer` | Kartenpin für den Klassenlehrer |
| `nachschlagen` | Reiter: Nachschlage-Fenster öffnen |
| `rotation` | Reiter: Reihenfolge der Fähigkeiten im Kampf |
| `raid-build` | Reiter: Talentverteilung für Schlachtzüge |
| `werte` | Reiter: wichtige Werte |
| `ausruestung` | Reiter: empfohlene Ausrüstung |
| `zaehm-ort` | Reiter: wo ein Tier zu finden ist |

Rahmen (`Frames`, ohne Vorsilbe „rahmen-“):

| Slug | Wofür |
|---|---|
| `naechster-schritt` | Das eine, was jetzt zu tun ist. Hellgrün, bewegt (Flipbook) |
| `empfohlen` | Vom Guide empfohlen, jetzt lernen oder setzen. Grün, bewegt (Flipbook) |
| `optional` | Kann man lernen, muss man nicht. Silber |
| `nachholen` | Von einer früheren Stufe offen. Orange, bewegt (Flipbook) |
| `gelernt` | Schon gelernt, gesetzt oder erledigt. Gold |
| `maximal` | Talent auf höchstem Rang. Gold mit Eckzier |
| `gesperrt` | Noch nicht verfügbar. Grau, Symbol darunter abdunkeln (`SetDesaturated(true)` plus `SetVertexColor(.5,.5,.5)`) |
| `ueberspringen` | Lohnt nicht. Rot gedämpft, durchgestrichen |

## Hinweise

- `minimap-offen` hat die Zahl „3“ fest im Bild, wie in der Vorlage. Für eine echte Zahl besser `minimap` plus eine Schrift über der Marke verwenden.
- Im Spiel selbst noch nicht geprüft (kein Spielclient beim Bau). Geprüft sind Dateikopf, Größe, Alphakanal, Ausrichtung und das Aussehen in einer Vorschau.

## Lizenz der Motive

Viele Motive stammen von game-icons.net und wurden im Spielstil neu gezeichnet. Lizenz CC BY 3.0 (https://creativecommons.org/licenses/by/3.0/):

- Lorc (https://lorcblog.blogspot.com): `lehrer`, `begleiter`, `tipp`, `stufenaufstieg`, `umskillen`, `empfohlenes-lernen`, `auf-karte-zeigen`, `lehrer-finden`, `plan-raid`, `pin-zaehm-ort`, `pin-lehrer`, `raid-build`, `ausruestung`, `zaehm-ort`
- Delapouite (https://delapouite.com): `talentpunkt`, `makro`, `punkte-setzen`, `makro-anlegen`, `plan-leveln`, `nachschlagen`, `rotation`, `werte`

Eigene Zeichnungen: `mentor`, `minimap`, `minimap-offen`, alle `status-*`, alle Rahmen, Flipbooks und Leucht-Texturen. Die grünen und roten Marken auf den Knöpfen sind ebenfalls eigene Zeichnungen.
