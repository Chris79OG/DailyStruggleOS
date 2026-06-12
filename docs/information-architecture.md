# Information Architecture

DailyStruggleOS nutzt eine einfache Top-Level-Struktur. Der Nutzer soll den richtigen
Ort erraten koennen, ohne ein Handbuch zu lesen.

## Gewaehlte Struktur

| Folder | Zweck |
| --- | --- |
| `.dailystruggleos/` | Agenten-Boot, Privacy, Chief-of-Staff-Regeln, lokaler State |
| `apps/` | optionale lokale Mini-Apps und Goodies |
| `inbox/` | alles Neue, Unsortierte und Rohe |
| `ideas/` | rohe Einfaelle, spaetere Bewertung und geparkte Ideen |
| `projects/` | Vorhaben mit Ergebnis, naechstem Schritt und Review |
| `work/` | Arbeitskontext, Verpflichtungen, berufliche offene Schleifen |
| `life/` | Privatleben, Zuhause, Routinen, Energie, Unterstuetzung |
| `finance/` | Budget, Rechnungen, Vertraege, Abos, Steuer-/Geldadmin |
| `documents/` | Papierkram, Dokumentenlog, Fristen, Ablagehinweise |
| `decisions/` | Entscheidungen, Optionen, Gruende, Revisit-Daten |
| `reviews/` | Weekly/Monthly Reviews und Chief-of-Staff-Briefs |
| `archive/` | erledigt, pausiert, abgelegt |
| `templates/` | wiederverwendbare Vorlagen |
| `onboarding/` | gefuehrter Erststart |
| `docs/` | Produkt- und Release-Dokumentation |
| `example/` | synthetisches Beispiel |
| `scripts/` | optionale lokale Setup-Hilfen |

## Warum `.dailystruggleos/` Statt `00-system/`

`.dailystruggleos/` ist fuer Agenten klar als Systembereich erkennbar und bleibt fuer
Nutzer im Alltag aus dem Weg. `START_HERE.md` und `AGENTS.md` bleiben sichtbar,
damit der Einstieg trotzdem leicht ist.

Power User koennen spaeter `00-system/` ergaenzen, aber das Starter Kit braucht
es nicht.

## Warum Diese Kategorien

Die Kategorien folgen typischen Lebensfragen:

- Was kam neu rein? -> `inbox/`
- Was ist nur ein Einfall? -> `ideas/`
- Woran arbeite ich? -> `projects/`
- Was betrifft Arbeit? -> `work/`
- Was betrifft Privatleben? -> `life/`
- Was betrifft Geld und Admin? -> `finance/`
- Wo ist welcher Papierkram? -> `documents/`
- Was muss ich entscheiden? -> `decisions/`
- Was habe ich gelernt oder geklaert? -> `reviews/`
- Was muss aus dem Blickfeld? -> `archive/`

## Erweiterungsregel

Neue Ordner nur anlegen, wenn mindestens drei Dateien dort realistisch landen
werden oder der Nutzer ein klares eigenes System will. Sonst lieber mit Tags
oder Abschnitten arbeiten.

## Anti-Overwhelm-Regel

Wenn der Nutzer unsicher ist, immer mit drei Dingen starten:

1. `inbox/first-capture.md`
2. `.dailystruggleos/STATE.local.md`
3. `reviews/weekly-review-current.md`

## Optionale Goodies

`apps/inbox-swipe/` ist bewusst nicht der Kern des Systems. Es ist eine kleine
lokale Oberflaeche fuer Menschen, die Inbox-Triage lieber als schnelle
links/rechts-Entscheidung testen wollen. Wenn sie hilft, nutzen. Wenn nicht,
bei Markdown bleiben.
