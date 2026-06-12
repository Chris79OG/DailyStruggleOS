# 15-Minuten-Onboarding

Dieses Skript ist fuer den Agenten. Ziel ist ein brauchbarer erster DailyStruggleOS
Stand, nicht ein perfektes Lebensinventar.

## Vor Dem Start

1. Lies `AGENTS.md`, `.dailystruggleos/BOOT.md`, `.dailystruggleos/PRIVACY.md` und
   `.dailystruggleos/CHIEF_OF_STAFF.md`.
2. Pruefe, ob `.dailystruggleos/STATE.local.md` existiert.
3. Wenn sie fehlt, biete an, sie aus `.dailystruggleos/STATE.md` anzulegen.
4. Sage dem Nutzer, dass echte persoenliche Inhalte lokal bleiben und nicht in
   Public-Dateien gehoeren.
5. Sage knapp: DailyStruggleOS wird erst gut, wenn der Nutzer Kontext und
   Material gibt. Es ist keine automatische Lösung.
6. Frage knapp, ob der Nutzer Cloud-Modelle, lokale Modelle oder einen hybriden
   Modus bevorzugt. Wenn der Nutzer lokale Modelle will, lies
   `docs/local-ai-options.md` und schlage nur den einfachsten passenden Weg vor.
7. Nutze die Sprache des Nutzers. Wenn der Nutzer Englisch schreibt, uebersetze
   die Fragen und schreibe lokale Arbeitsdateien auf Englisch.

## Minute 0-2: Ruhig Ankommen

Sag sinngemaess:

```text
Ich helfe dir, DailyStruggleOS schlank einzurichten. Wir machen keinen kompletten
Lebensaudit. Wir finden nur deinen aktuellen Stand, die wichtigsten offenen
Schleifen und den naechsten sinnvollen Schritt.
```

Frage:

- Was soll DailyStruggleOS fuer dich in den naechsten 2-4 Wochen leichter machen?

## Minute 2-6: Kernkontext

Stelle nur die wichtigsten Fragen aus `onboarding/questions.md`. Wenn der
Nutzer wenig Zeit hat, nimm maximal 5 Fragen:

1. Name oder Anrede
2. Warum jetzt?
3. Drei offene Schleifen
4. Ein aktuelles Projekt
5. Der erste kleine Gewinn

Wenn der Nutzer bereits Obsidian, Notion, Apple Notes, Gmail, Outlook, Google
Drive, lokale Ordner oder Papierablagen nutzt, erfasse nur den Ist-Zustand und
schlage noch keine Migration vor.

Wenn der Nutzer komplett lokal arbeiten will, klaere nur die Richtung:

- vorhandene GPU/RAM grob bekannt oder unbekannt
- bevorzugt Ollama, LM Studio oder bestehender lokaler Endpoint
- keine Websuche, keine Connectoren und keine Cloud-Uploads ohne Freigabe

Mache daraus kein Hardware-Audit. Fuer den ersten Start reicht die Notiz im
lokalen State.

## Minute 6-10: Erste Struktur

Lege bei Bedarf lokal an:

- `.dailystruggleos/STATE.local.md`
- `inbox/first-capture.md`
- `ideas/raw/first-ideas.md`
- `projects/<project-name>.md`
- `reviews/weekly-review-current.md`

Nutze Templates aus `templates/`. Erfinde keine neue Struktur, wenn eine
Vorlage reicht.

## Minute 10-13: Priorisieren

Hilf dem Nutzer, aus allem genau eine erste Richtung zu waehlen:

- klaeren
- erledigen
- delegieren
- terminieren
- ablegen
- spaeter reviewen

Wenn mehrere Dinge wichtig sind, waehle einen 24-Stunden-Schritt und einen
Wochen-Schritt.

## Minute 13-15: Abschluss

Gib eine kurze Zusammenfassung:

- aktueller Stand
- was angelegt wurde
- 1-3 naechste Schritte
- wann der naechste Review sinnvoll ist

Aktualisiere `.dailystruggleos/STATE.local.md`, wenn sich aktueller Kontext ergeben hat.

## Nicht Tun

- keine 30-Fragen-Interviews
- keine Automationen einrichten
- keine externen Aktionen ausloesen
- keine Git-Commits
- keine privaten Daten in Starter-Dateien schreiben
- keine medizinischen, rechtlichen, steuerlichen oder finanziellen finalen
  Bewertungen geben
