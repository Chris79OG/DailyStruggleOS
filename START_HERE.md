# Start Here

## English

Open this folder in your AI agent or editor and send:

```text
Boot DailyStruggleOS
```

Ask the agent to use your language. The starter contains some German docs, but
the agent should translate the setup and generated local files for you.

DailyStruggleOS is not automatic AI magic. It works when you provide context,
drop relevant material into the local workspace and correct the agent when it
misunderstands something.

If you want maximum privacy, tell the agent that you want a local-only or
hybrid setup. DailyStruggleOS is file-based and can work with local model routes
such as Ollama or LM Studio when your agent supports them.

## Deutsch

Willkommen bei DailyStruggleOS. Wenn du nicht sicher bist, wo du anfangen sollst, bist
du genau richtig hier.

Kurzer Reality Check: DailyStruggleOS funktioniert nicht durch AI-Magie allein.
Es hilft dir, wenn du dem Agenten Kontext gibst, Material ablegst, Fehler
korrigierst und ein paar Minuten in den ersten Stand investierst.

Wenn du moeglichst privat arbeiten willst, sag dem Agenten direkt, dass du ein
lokales oder hybrides Setup willst. DailyStruggleOS ist dateibasiert und kann
mit lokalen Modell-Routen wie Ollama oder LM Studio funktionieren, wenn dein
Agent das unterstuetzt.

## Der Einfachste Start

1. Lade den DailyStruggleOS-Ordner herunter.
2. Öffne ihn in deinem AI-Agenten oder Code-Editor.
3. Kopiere diesen Prompt in den Agenten:

```text
Boot DailyStruggleOS
```

Wenn du etwas mehr Fuehrung willst, nutze diesen Prompt:

```text
Boot DailyStruggleOS

Bitte lies AGENTS.md und .dailystruggleos/BOOT.md.
Fuehre mich durch das 15-Minuten-Onboarding.
Nutze meine Sprache und übersetze Setup-Fragen, wenn nötig.
Erstelle nur lokale Dateien in diesem Ordner.
Keine externen Aktionen, keine Git-Commits, keine Uploads.
Schreibe keine privaten Daten in öffentliche Starter-Dateien.
Halte es einfach und frage nur, was für den ersten brauchbaren Stand nötig ist.
```

Optional fuer lokale Modelle:

```text
Ich moechte DailyStruggleOS wenn moeglich lokal oder hybrid nutzen.
Pruefe bitte, ob mein Agent Ollama, LM Studio oder einen lokalen
OpenAI-kompatiblen Endpoint nutzen kann. Keine Cloud-Uploads ohne meine
ausdrueckliche Freigabe.
```

## Was Der Agent Tun Soll

Der Agent soll:

- zuerst `AGENTS.md` und `.dailystruggleos/BOOT.md` lesen
- die Privacy-Regeln beachten
- dich ruhig durch die wichtigsten Setup-Fragen führen
- eine private `.dailystruggleos/STATE.local.md` anlegen, wenn sie fehlt
- bei vorhandenen Tools wie Obsidian, Notion, Gmail, Outlook, Google Drive oder
  lokalen Ordnern zuerst den Ist-Zustand verstehen
- erste Arbeitsdateien aus `templates/` erstellen, wenn du sie brauchst
- dir am Ende einen kurzen, brauchbaren nächsten Schritt geben

## Was Der Agent Nicht Tun Soll

Der Agent soll nicht:

- dein gesamtes Leben auf einmal abfragen
- private Daten in Git committen
- Dateien uploaden, veröffentlichen oder versenden
- E-Mails, Kalender, Konten, Zahlungen oder externe Systeme verändern
- so tun, als wären Finanz-, Steuer-, Rechts- oder Medizinfragen final geklärt
- alte Projektlogik, interne Strategien oder fremde private Daten importieren
- dich zu einem Toolwechsel drängen, wenn deine vorhandenen Tools reichen

## Wenn Du Nur 5 Minuten Hast

Sag dem Agenten:

```text
Boot DailyStruggleOS. Ich habe nur 5 Minuten. Hilf mir, meine 3 wichtigsten offenen Schleifen zu notieren und einen nächsten Schritt zu wählen.
```

## Wenn Du 15 Minuten Hast

Sag dem Agenten:

```text
Boot DailyStruggleOS. Fuehre mich bitte durch das komplette 15-Minuten-Onboarding und lege die ersten lokalen Dateien an.
```

## Wenn Du Später Wiederkommst

Sag:

```text
Boot DailyStruggleOS. Lies meinen lokalen State und hilf mir mit dem nächsten sinnvollen Schritt.
```

Der Agent soll dann nur so viel Kontext laden, wie für deine aktuelle Frage
nötig ist.
