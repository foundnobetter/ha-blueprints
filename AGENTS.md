# AGENTS.md

## Projektüberblick

Dieses Repository enthält Home-Assistant-Blueprints für AWTRIX-Displays. Die Blueprints sind keine klassische Programmier-Logik, sondern YAML-Konfigurationen für Automationen mit MQTT, Sensoren und Display-Apps.

Zentrale Struktur:

- `Awtrix3/`: Blueprints für AWTRIX 3 / SVITRIX
- `AwtrixNG/`: Blueprints für AWTRIX NG
- `README.md`: Überblick, Installationshinweise und Variantenvergleich

Die beiden Varianten sind bewusst getrennt: Sie verwenden unterschiedliche MQTT-Topics, Payload-Formate und Icon-Systeme. Eine Blaupause aus `Awtrix3/` darf nicht ohne weiteres in `AwtrixNG/` übernommen werden.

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

- AWTRIX NG: MQTT-Payloads unter `/cmd/apps/pushed/...`
- AWTRIX 3 / SVITRIX: MQTT-Payloads unter `/custom/...`
- AWTRIX NG verwendet AWTRIX Hub-Icon-Namen
- AWTRIX 3 / SVITRIX verwendet LaMetric Icon IDs

Wenn ein Blueprint bearbeitet wird, muss die passende Variante ausgewählt und die Beschreibung im passenden Ordner angepasst werden.

### 3) Dateien sind Konfigurationsartefakte

Die Projektdateien sind hauptsächlich:

- Blueprint-YAMLs
- Screenshots
- README-Dokumentation

Das Projekt hat keine typischen Python-/Node-/Test-Workflows. Die primäre Qualitätssicherung ist die Konsistenz der Home-Assistant-Konfiguration und die Dokumentation.

## Konventionen für KI- und Agentenarbeiten

### Beim Ändern von Blueprints

- Nur die passende Variante editieren (`Awtrix3/` oder `AwtrixNG/`)
- MQTT-Topics, Payload-Schlüssel und App-Namen nicht zwischen Varianten vertauschen
- Benutzereingaben (`input:`) sauber benennen und dokumentieren
- Standardwerte/Thresholds nur dann ändern, wenn es eine klar definierte Ursache gibt
- Änderungen an Icons, Farben und App-Namen mit der Beschreibung im Blueprint abstimmen

### Beim Hinzufügen neuer Blueprints

- Ordner passend zur Display-Variante wählen
- README mit Import-Link und Beschreibung ergänzen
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
- verständliche Beschreibung für Endnutzer
- README und Blueprint-Beschreibung in Sync

## Validierung

Es gibt keine klassische Build- oder Test-Suite. Für Änderungen an YAML-Dateien gilt:

- YAML-Syntax prüfen
- Blueprint-Struktur auf gültige Home Assistant Keys prüfen
- Variants- und Topic-Konsistenz manuell prüfen
- README-Links und Import-Buttons nach Änderungen kontrollieren

Beispiel für eine einfache Syntax-Prüfung:

```bash
python -c "import yaml, pathlib; files = list(pathlib.Path('.').rglob('*.yaml')); [yaml.safe_load(open(f, 'r', encoding='utf-8')) for f in files]"
```

## Empfehlung für AI-Tools

Für dieses Projekt ist `AGENTS.md` im Repository-Root die beste allgemeine Lösung. Wenn das Projekt zusätzlich mit GitHub Copilot oder einem anderen Tool genutzt werden soll, kann zusätzlich eine knappe `/.github/copilot-instructions.md` angelegt werden, die auf `AGENTS.md` verweist.

Ziel: AI-Agents sollen die Domäne "Home Assistant Blueprint für AWTRIX-Displays" respektieren und nicht versehentlich die beiden Variants mischen.

## Kurzform für Agenten

> Dieses Repository enthält Home Assistant Blueprints für AWTRIX-Displays. Bearbeite immer nur die passende Variante (`Awtrix3` oder `AwtrixNG`) und halte MQTT-Topics, Payloads, Icon-Systeme und README-Links konsistent. Keine Vermischung zwischen AWTRIX 3/SVITRIX und AWTRIX NG. Dokumentation und Import-Links müssen zu jeder Blueprint passen.
