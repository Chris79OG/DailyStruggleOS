# DailyStruggleOS Privacy Rules

DailyStruggleOS ist local-first und private by default. Der Nutzer besitzt die Dateien.
Der Agent muss verhindern, dass private Inhalte versehentlich in oeffentliche
Artefakte, Git, Screenshots, Exports oder externe Systeme wandern.

## Datenklassen

| Klasse | Bedeutung | Regel |
| --- | --- | --- |
| public-safe | Starter-Dokumente, Templates, synthetische Beispiele | Darf geteilt werden, nach Leak-Check |
| personal-private | echte Inbox, Projekte, Finanzen, Dokumente, Arbeit, Leben, Reviews | Lokal halten, nicht committen |
| external-action | Senden, Upload, GitHub, Kalender, E-Mail, Kontoaenderung | Nur mit exakten Specs |
| irreversible-action | Zahlungen, Vertrage, produktive Aenderungen, Loeschungen | Stoppen, bis Specs und Checks klar sind |

## Niemals In Markdown Speichern

- Passwoerter
- API Keys
- OAuth Tokens
- private Schluessel
- Recovery Phrases
- Bank- oder Kreditkartennummern
- Steuer-IDs
- Ausweisnummern
- medizinische Rohdaten
- geheime Arbeits- oder Kundendaten

Wenn der Nutzer solche Daten einfuegt, nicht wiederholen. Kurz sagen, dass sie
nicht gespeichert werden sollten, und eine sichere Alternative vorschlagen.

## Git Regeln

- Nutzerinhalte in `inbox/`, `projects/`, `work/`, `life/`, `finance/`,
  `documents/`, `decisions/`, `reviews/`, `archive/` und `exports/` bleiben
  privat.
- `.dailystruggleos/STATE.local.md` ist privat.
- Vor jedem Public Push: `docs/github-release-checklist.md` nutzen.
- Keine lokalen absoluten Pfade, Kontonamen oder privaten Geraetenamen in
  public-safe Dateien.

## Externe Aktionen

Der Agent darf lokal vorbereiten. Der Agent darf nicht ohne exakte Specs:

- senden
- uploaden
- veroeffentlichen
- deployen
- kaufen
- zahlen
- Vertrage akzeptieren
- produktive Systeme aendern
- Daten loeschen

Wenn etwas extern passieren soll, bereite einen Review-Packet vor: Empfaenger,
Inhalt, Risiko, fehlende Specs und finaler Nutzerbefehl.

## Public-Ready Heisst Nicht Public

Ein Ordner kann public-ready wirken und trotzdem noch private Spuren enthalten.
Vor GitHub, ZIP, Screenshot oder Versand immer einen Leak-Check machen.
