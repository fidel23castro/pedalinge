# Pedal Pals v0.8 (08.12.2026)

Monster ausbrüten und trainieren mit gefahrenen Fahrrad-Kilometern. Installierbare Web-App (PWA): GPS-Fahrten, läuft offline, Spielstand bleibt auf dem Gerät.

## Dateien
- `index.html` – das komplette Spiel (Grafiken eingebettet)
- `manifest.webmanifest`, `icons/` – App-Name und Icons zum Installieren
- `sw.js` – Offline-Cache und Updates
- `_headers` – Cache-Regeln für Cloudflare Pages
- `deploy-cloudflare.bat` – Upload zu Cloudflare per Doppelklick

## Variante A: GitHub Pages
1. Auf github.com ein neues Repository `pedalinge` anlegen (öffentlich).
2. „uploading an existing file“ → alle Dateien und den Ordner `icons` hineinziehen → Commit.
3. Settings → Pages → Source: „Deploy from a branch“, Branch `main`, Ordner `/ (root)` → Save.
4. Nach 1–2 Minuten läuft die App unter `https://DEINNAME.github.io/pedalinge/`.

Update: geänderte Dateien wieder hochladen (überschreiben) → Commit.

## Variante B: Cloudflare Pages
- Per Doppelklick auf `deploy-cloudflare.bat` (Node.js nötig). Beim ersten Mal öffnet sich der Cloudflare-Login.
- Oder im Dashboard: Workers & Pages → Create → Pages → „Upload assets“ → Ordner hineinziehen.
- Adresse: `https://pedalinge.pages.dev`

Update: Datei ersetzen und `deploy-cloudflare.bat` erneut starten.

## Bei jedem Update
1. Versionsnummer in `index.html` (Kopfkommentar + Anzeige) erhöhen.
2. In `sw.js` die Zeile `const VERSION = 'pedalinge-v0.7'` auf die neue Nummer setzen.
3. Hochladen. Beim nächsten Öffnen mit Internet lädt die App die neue Version.

## Aufs Handy
- Android (Chrome): Adresse öffnen → Menü → „App installieren“.
- iPhone (Safari): Adresse öffnen → Teilen → „Zum Home-Bildschirm“.
- GPS: Beim ersten Start „Standort erlauben“. Während der Fahrt die App offen lassen, der Bildschirm bleibt automatisch an.

Der Spielstand liegt im Speicher des Browsers auf dem Gerät. Er bleibt bei Updates erhalten, solange die Adresse gleich bleibt.
