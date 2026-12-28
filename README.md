# sign.lite

Veröffentlicht **Sign Lite**: dieselbe App wie [sign.app](https://github.com/signclip/sign.app) mit weniger Teilen – hello, moon, Konto in der Nextcloud, Takes, Similar.

**Web-App:** https://signclip.github.io/sign.lite/ – auf dem iPad in Safari öffnen, am besten über Teilen → „Zum Home-Bildschirm“.

Der Code entsteht in signclip/sign; hier liegt nur die Kopie in `web/` (Stand in `web/VERSION`).

| Was | Wie |
| --- | --- |
| Kopie aktualisieren | `sh sync.sh ../sign`, dann committen |
| Web-App | jeder Push auf `main` → GitHub Pages (einmalig: Settings → Pages → Source: GitHub Actions) |
| Was draußen ist | map, swarm, direkte Verbindung, amber, dcp – benannt in `lite/parts.json` im App-Ordner von signclip/sign |
| Bibliotheken | nur SQLite 3.54.1: jeder Bau holt es aus der npm-Registry, prüft es gegen seine SHA-512 und legt es nach `web/lib/` (`native/libs.sh`, ≈ 1,6 MB, nicht im Repo) |

sign.app und sign.lite liegen auf einer Adresse (signclip.github.io): im selben Browser zeigen beide dieselben Personen und Takes.

Keine Zugangsdaten in diesem Repo: Passwörter und Schlüssel liegen nur im Schlüsselbund des Geräts.
