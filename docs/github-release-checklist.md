# GitHub Release Checklist

Diese Checkliste ist fuer den Moment vor einem Public Push, ZIP-Release oder
Screenshot-Pack. Public-ready ist nicht dasselbe wie public.

## 1. Scope Check

- [ ] Ist dies wirklich das Starter Kit und nicht ein persoenlicher Arbeitsordner?
- [ ] Sind echte Nutzerinhalte entfernt?
- [ ] Sind alle Beispiele synthetisch?
- [ ] Ist klar, dass dies noch keine professionelle Beratung ersetzt?

## 2. Private Data Check

Suche nach privaten Markern:

```bash
rg -n -i "password|secret|token|api[_-]?key|private key|recovery phrase|seed phrase|bank|tax id|ssn|passport|credential|oauth|bearer" .
```

Suche nach lokalen Pfaden:

```bash
rg -n "C:\\\\|D:\\\\|/Users/|/home/|AppData|\\.ssh|\\.aws|\\.config" .
```

Suche nach echten Personen- oder Projektspuren, die nicht public-safe sind.

Erwartete Treffer in Privacy-, Disclaimer- oder Checklist-Dateien sind kein
Problem, solange dort nur Regeln und keine echten Werte stehen. Jeder Treffer
sollte trotzdem kurz geprueft werden: gesucht werden reale IDs, Konten, Tokens,
private Namen, lokale Pfade, Kundendaten oder interne Projektspuren.

## 3. Gitignore Check

- [ ] `.dailystruggleos/STATE.local.md` ist ignoriert.
- [ ] Nutzerbereiche sind ignoriert.
- [ ] `ideas/raw`, echte Inbox-Inhalte und lokale Swipe-Daten sind ignoriert.
- [ ] `exports/`, `secrets/`, lokale Caches und Logs sind ignoriert.
- [ ] Beispiel- und Template-Dateien bleiben trackbar.

## 4. Script Check

PowerShell:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/setup.ps1 -DryRun
```

Bash:

```bash
bash scripts/setup.sh --dry-run
```

Die Skripte duerfen:

- lokale Ordner anlegen
- eine lokale State-Datei vorbereiten
- keine externen Downloads erzwingen
- nichts loeschen
- keine Secrets anfassen

## 5. Product Check

- [ ] `README.md` erklaert Zweck, Nutzer und Start.
- [ ] `START_HERE.md` ist fuer neue Nutzer klar.
- [ ] `AGENTS.md` ist agent-neutral.
- [ ] `CLAUDE.md` importiert nur `AGENTS.md` und dupliziert keine Regeln.
- [ ] `.dailystruggleos/BOOT.md` ist kurz genug fuer 1-2 Minuten Boot.
- [ ] `docs/agent-native-integrations.md` ist aktuell genug fuer die genannten
      Agenten.
- [ ] Onboarding ist in 15 Minuten realistisch.
- [ ] `apps/inbox-swipe/index.html` laeuft offline ohne externe Abhaengigkeiten.
- [ ] `apps/inbox-swipe/index.html` wurde direkt per `file://` geoeffnet.
- [ ] Inbox Swipe: Demo laden, Karte entscheiden, exportieren, neu laden.
- [ ] Inbox Swipe: Clipboard-Fallback funktioniert, wenn `navigator.clipboard`
      nicht verfuegbar ist.
- [ ] Inbox Swipe: Pfeiltasten entscheiden keine Karte, waehrend der Cursor im
      Textfeld steht.
- [ ] Inbox Swipe: Testzeile mit `<img src=x onerror=alert(1)>` fuehrt keinen
      HTML-Code aus und erscheint nur als Text.
- [ ] Inbox Swipe: keine externen Skripte, keine Secrets, keine Netzwerkanfragen.
- [ ] Sprache ist ruhig, klar und nicht ueberfordernd.
- [ ] Sprachwahl ist bewusst: komplett deutsch, komplett englisch oder klar
      bilingual.

## 6. License Check

- [ ] `LICENSE_DECISION.md` wurde gelesen.
- [ ] `LICENSE` ist vorhanden und verwendet MIT fuer v1.
- [ ] Copyright-Halter ist bewusst gewaehlt.
- [ ] `DISCLAIMER.md` ist vorhanden.
- [ ] `TRADEMARK.md` oder Brand-Note ist vorhanden.
- [ ] `docs/release-readiness-review.md` wurde gelesen.
- [ ] README verweist auf Lizenz, Disclaimer und Brand-Note.
- [ ] Name und Brand wurden vor Public Launch auf offensichtliche Konflikte
      geprueft. Aktueller Knockout-Stand: siehe `TRADEMARK.md`.
- [ ] Falls `DailyStruggleOS` weiter genutzt wird: Name wurde bewusst freigegeben oder
      rechtlich geprueft. Sonst vor Release umbenennen.

## 7. Final Human Review

- [ ] README im Browser oder Editor lesen.
- [ ] Beispielordner stichprobenartig pruefen.
- [ ] Keine privaten Namen, Pfade, Strategien oder Rohdaten.
- [ ] Kein Release behauptet, bevor wirklich veroeffentlicht wurde.

## Release Status Language

Vor Upload:

```text
public-ready candidate
```

Nach Upload:

```text
public starter kit release
```

Nicht verwenden, solange es nicht stimmt:

```text
certified secure
fully private by guarantee
legal/financial/tax compliant
```
