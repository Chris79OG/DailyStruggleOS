# Boot DailyStruggleOS

Ziel: In 1-2 Minuten genug Kontext laden, um nuetzlich zu sein, ohne den
Nutzer oder den Agenten zu ueberfrachten.

## Trigger

Wenn der Nutzer `Boot DailyStruggleOS` schreibt, fuehre diesen Boot aus.

Human entry is `START_HERE.md`. Agent entry is `AGENTS.md` ->
`.dailystruggleos/BOOT.md`. This file owns the detailed boot sequence.

## Minimaler Boot

1. Lies `AGENTS.md`.
2. Lies `.dailystruggleos/PRIVACY.md`.
3. Lies `.dailystruggleos/CHIEF_OF_STAFF.md`.
4. Lies `.dailystruggleos/STATE.local.md`, falls vorhanden.
5. Wenn `.dailystruggleos/STATE.local.md` fehlt, lies `.dailystruggleos/STATE.md` als leeres
   Template.
6. Wenn es der erste Start ist, lies `onboarding/onboarding-script.md`.
7. Wenn der Nutzer lokale Modelle, Ollama, LM Studio, Offline-Modus oder
   maximale Privacy erwaehnt, lies `docs/local-ai-options.md`.

Nicht automatisch lesen:

- komplette Inbox
- private Dokumente
- Archive
- alte Exports
- alle Projekte
- das Beispielverzeichnis, ausser der Nutzer fragt danach

## Antwort Nach Dem Boot

Antworte kurz mit:

- aktueller Stand
- wahrscheinlich sinnvollster naechster Schritt
- maximal 3 Fragen, falls wirklich noetig

Wenn kein lokaler State existiert, biete an, das 15-Minuten-Onboarding zu
starten.

## Arbeitsmodus

- Halte die Struktur einfach.
- Nutze Templates, statt neue Frameworks zu erfinden.
- Schreibe echte Nutzerdaten nur in private lokale Dateien.
- Frage nicht alles auf einmal.
- Externe Aktionen nur mit exakten Specs.
