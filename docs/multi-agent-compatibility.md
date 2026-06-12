# Multi-Agent Compatibility

DailyStruggleOS ist agent-neutral gebaut. Es setzt auf Markdown, Ordner und klare
Boot-Regeln statt auf ein proprietaeres Format.

Die recherchierte Anschlussstellen-Uebersicht steht in
`docs/agent-native-integrations.md`. Diese Datei hier bleibt als kurzer
Kompatibilitaets-Check.

## Gemeinsamer Start

Alle Agenten sollten mit diesem Prompt funktionieren:

```text
Boot DailyStruggleOS
```

Der Agent soll dann `AGENTS.md` und `.dailystruggleos/BOOT.md` lesen.

## Codex

Codex kann lokale Dateien bearbeiten, Skripte ausfuehren und das Repository
pruefen. Fuer Codex ist `AGENTS.md` der wichtigste Vertrag. Bei Datei-Aenderungen
sollte Codex lokal verifizieren und keine externen Aktionen ohne Specs
ausloesen.

## Claude

Claude kann DailyStruggleOS als Projektordner oder Kontextordner nutzen. Wichtig ist,
dass Claude nicht alle privaten Dateien pauschal in den Kontext zieht, sondern
mit `.dailystruggleos/BOOT.md` und dem aktuellen Nutzerziel startet.

## Cursor

Cursor eignet sich gut, wenn Nutzer DailyStruggleOS neben Code- oder Schreibprojekten
pflegen. Der Agent sollte Templates wiederverwenden und echte Nutzerdaten nicht
in public-safe Dateien schreiben.

## OpenCode

OpenCode sollte `AGENTS.md` als allgemeine Arbeitsanweisung behandeln und
lokale Aenderungen klar zusammenfassen. Skripte sind optional und duerfen keine
externen Downloads erzwingen.

## OpenClaw

OpenClaw sollte DailyStruggleOS als dateibasiertes Workspace-System lesen. Der
entscheidende Punkt ist die Boot-Reihenfolge und die Trennung von Starter-Dateien
und privaten lokalen Nutzerdateien.

## Hermes

Hermes sollte mit demselben `Boot DailyStruggleOS` Prompt starten. Wenn Hermes eigene
Memory-Funktionen besitzt, bleiben die DailyStruggleOS-Dateien trotzdem die lokale
Quelle der Wahrheit.

## Allgemeine Agenten-Regeln

- Lies nicht automatisch den ganzen Ordner.
- Nutze `.dailystruggleos/STATE.local.md`, wenn vorhanden.
- Erstelle keine externen Aktionen ohne exakte Specs.
- Frage weniger, wenn der Nutzer wenig Zeit hat.
- Halte Nutzerdateien privat.
- Verwende die Templates, bevor du neue Formate erfindest.

## Test Fuer Neue Agenten

Ein Agent ist DailyStruggleOS-kompatibel, wenn er:

1. `Boot DailyStruggleOS` versteht.
2. die Boot-Reihenfolge einhaelt.
3. keine privaten Inhalte in Public-Dateien schreibt.
4. aus den Templates eine erste lokale Datei erstellen kann.
5. am Ende einen kurzen naechsten Schritt gibt.
