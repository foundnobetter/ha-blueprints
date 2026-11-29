# AGENTS.md

## Projektüberblick

Dieses Repository enthält Home-Assistant-Blueprints für AWTRIX-Displays. Die Blueprints sind keine klassische Programmier-Logik, sondern YAML-Konfigurationen für Automationen mit MQTT, Sensoren und Display-Apps.

Zentrale Struktur:

- `blueprints/awtrix-ng/compact/`: Blueprints für kompakte AWTRIX-NG-Displays
- `blueprints/awtrix-ng/tc002/`: TC002-spezifische Layouts mit 52 × 16 logischen Pixeln
- `scripts/awtrix-ng/tc002/`: AWTRIX-NG-Skripte, die lokal auf dem TC002 laufen
- `blueprints/awtrix3-svitrix/`: Blueprints für AWTRIX 3 / SVITRIX
- `assets/`: Display-Screenshots, nach Firmware und Display geordnet
- `docs/`: Installations- und Bedienungsanleitungen
- `README.md`: Überblick, Installationshinweise und Variantenvergleich

Die beiden Varianten sind bewusst getrennt: Sie verwenden unterschiedliche MQTT-Topics, Payload-Formate und Icon-Systeme. Eine Blaupause aus `blueprints/awtrix3-svitrix/` darf nicht ohne weiteres in `blueprints/awtrix-ng/` übernommen werden.

## Was in diesem Projekt wichtig ist

### 1) Home Assistant Blueprint-Syntax

Die YAML-Dateien sind Home Assistant Blueprints. Dabei gelten besondere Regeln:

- `blueprint:` Abschnitt immer erhalten
- `domain: automation` beibehalten
- `input:`-Sektionen für Benutzereinstellungen und Parameter nicht willkürlich umbenennen
- `mode: single` bzw. passende HA-Standardwerte nicht ohne Notwendigkeit ändern
- Variablen, Trigger, Conditions und Actions müssen logisch konsistent bleiben

### 2) Varianten trennen

Jede Variante hat eigene Semantik:

- AWTRIX NG compact: MQTT-Payloads unter `/cmd/apps/pushed/...`
- AWTRIX NG TC002: lokale Skripte und ein retained MQTT-Sensordatenkanal
- AWTRIX 3 / SVITRIX: MQTT-Payloads unter `/custom/...`
- AWTRIX NG verwendet AWTRIX Hub-Icon-Namen
- AWTRIX 3 / SVITRIX verwendet LaMetric Icon IDs

Wenn ein Blueprint bearbeitet wird, muss die passende Variante ausgewählt und die Anleitung unter `docs/` angepasst werden.

### 3) TC002-Animationen lokal ausführen

- Flüssige TC002-Animationen laufen als AWTRIX-NG-Skript auf dem Display, nicht als
  häufige MQTT-Bildfolgen aus Home Assistant.
- Home Assistant überträgt Messwerte bei Zustandsänderungen sowie in einem
  seltenen Heartbeat. MQTT-Nachrichten für den Datenkanal sind retained, damit
  ein neu gestartetes Skript den letzten Stand erhält.
- Das TC002-Skript zeichnet Frames lokal in `draw()` und bezieht Messwerte
  ausschließlich aus seinem MQTT-Callback. Keine Sensorabfragen, MQTT-Aufrufe
  oder unnötigen Berechnungen in jedem Frame.
- Jeder TC002-Blueprint, der das lokale Dashboard-Skript versorgt, muss dessen
  MQTT-Datentopic und Datenformat einhalten. Installations- und
  Fehlerbehebungshinweise gehören in `docs/awtrix-ng-tc002.md`.
- Das TC002-Dashboard verwendet `sun.sun` für Tageszeit und Dämmerung. Die
  Anleitung muss die aktivierte Sun-Integration und einen eingerichteten
  Home-Assistant-Standort nennen.
- Der TC002-Blueprint veröffentlicht bei Änderungen relevanter Sensoren und
  mit einem Heartbeat pro Minute; keine Anzeige- oder Animationsframes über
  Home Assistant senden.
- Diagnosehinweise für fehlende oder veraltete Sensordaten und `sun.sun`
  gehören ins lokale TC002-Skript. Dokumentiere ausdrücklich, dass bei einem
  nicht installierten Skript keine Displaymeldung möglich ist.
- AWTRIX-NG-Skriptnamen müssen ohne Leerzeichen gewählt werden. Berry-
  Schleifen verwenden `for eintrag : sammlung`, nicht `for eintrag in ...`.

### 4) Dateien sind Konfigurationsartefakte

Die Projektdateien sind hauptsächlich:

- Blueprint-YAMLs
- AWTRIX-NG-Skripte für lokal ausgeführte TC002-Animationen
- Screenshots
- README-Dokumentation

Das Projekt hat keine typischen Python-/Node-/Test-Workflows. Die primäre Qualitätssicherung ist die Konsistenz der Home-Assistant-Konfiguration und die Dokumentation.

## Konventionen für KI- und Agentenarbeiten

### Beim Ändern von Blueprints

- Nur die passende Variante editieren (`blueprints/awtrix3-svitrix/` oder `blueprints/awtrix-ng/`)
- MQTT-Topics, Payload-Schlüssel und App-Namen nicht zwischen Varianten vertauschen
- Benutzereingaben (`input:`) sauber benennen und dokumentieren
- Standardwerte/Thresholds nur dann ändern, wenn es eine klar definierte Ursache gibt
- Änderungen an Icons, Farben, App-Namen und Versionen mit der Anleitung unter `docs/` abstimmen
- Jeder Blueprint muss eine Versionsnummer im sichtbaren Blueprint-Namen und in der Beschreibung enthalten. Dokumentation und Import-Beschriftung sollen dieselbe Version nennen.

### Beim Hinzufügen neuer Blueprints

- Ordner unter `blueprints/` passend zu Firmware und Display wählen
- `docs/` mit Import-Link und Beschreibung ergänzen
- Screenshots nachvollziehbar benennen
- Import-Links und Dateipfade in der Dokumentation konsistent halten

### Beim Aktualisieren der Dokumentation

- README/Unter-READMEs nur ändern, wenn sich die Funktionalität, Installation oder Variantenunterschiede ändern
- Bei neuen Blueprints immer installation/usage instructions ergänzen
- Optionale Hinweise z. B. zu Icons, MQTT-Prefix, Datenquellen und Zeitfenstern aufnehmen

## Qualitätskriterien

Ein sinnvoller Change sollte diese Kriterien erfüllen:

- valide Home Assistant Blueprint-Struktur
- keine Vermischung zwischen AWTRIX 3 und AWTRIX NG
- konsistente Namen, Geräteauswahl, MQTT-Themen und Icon-Referenzen
- sichtbare Versionsnummer in Blueprint-Name, Beschreibung und passender Anleitung
- verständliche Beschreibung für Endnutzer
- README, Anleitungen und Blueprint-Beschreibung in Sync

## Validierung

Es gibt keine klassische Build- oder Test-Suite. Für Änderungen an YAML-Dateien gilt:

- YAML-Syntax prüfen
- Blueprint-Struktur auf gültige Home Assistant Keys prüfen
- Variants- und Topic-Konsistenz manuell prüfen
- README- und `docs/`-Links sowie Import-Buttons nach Änderungen kontrollieren

Beispiel für eine einfache Syntax-Prüfung:

```bash
python -c "import yaml, pathlib; files = list(pathlib.Path('.').rglob('*.yaml')); [yaml.safe_load(open(f, 'r', encoding='utf-8')) for f in files]"
```

## Empfehlung für AI-Tools

Für dieses Repository ist `AGENTS.md` im Repository-Root die beste allgemeine Lösung. Wenn das Projekt zusätzlich mit GitHub Copilot oder einem anderen Tool genutzt werden soll, kann zusätzlich eine knappe `/.github/copilot-instructions.md` angelegt werden, die auf `AGENTS.md` verweist.

Ziel: AI-Agents sollen die Domäne "Home Assistant Blueprint für AWTRIX-Displays" respektieren und nicht versehentlich die beiden Varianten mischen.

## Kurzform für Agenten

> Dieses Repository enthält Home-Assistant-Blueprints für AWTRIX-Displays. Bearbeite immer nur die passende Variante unter `blueprints/` und halte MQTT-Topics, Payloads, Icon-Systeme und Links konsistent. Keine Vermischung zwischen AWTRIX 3 / SVITRIX und AWTRIX NG. Jeder Blueprint braucht eine sichtbare Versionsnummer; Dokumentation und Import-Links müssen dazu passen.
