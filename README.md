# Blockade

Ein kleines Familien-Blockspiel für den Browser. Man füllt das Feld mit Steinen, entdeckt Sonderblöcke und das fertige Bild landet in einer gemeinsamen Galerie.

## Dateien

| Datei | Wozu |
|---|---|
| `blockade.html` | Das Spiel (einzige Quelle, hier wird geändert) |
| `build.ps1` | Baut daraus `docs/index.html` für GitHub Pages |
| `docs/index.html` | Die fertige Webseite (nicht von Hand ändern) |
| `docs/config.js` | Zugangsdaten zur Galerie-Datenbank |
| `supabase.sql` | Legt die Galerie-Tabelle in Supabase an |

## Einrichtung (ca. 10 Minuten)

### 1. Datenbank bei Supabase anlegen
1. Auf <https://supabase.com> kostenlos anmelden und **New project** anlegen (Region z. B. Frankfurt).
2. Links **SQL Editor** öffnen, den Inhalt von `supabase.sql` einfügen und **Run** klicken.
3. Unter **Project Settings → API** (bzw. **API Keys**) zwei Werte kopieren:
   - die **Project URL** (`https://….supabase.co`)
   - den **publishable** Key (`sb_publishable_…`) oder, bei älteren Projekten, den **anon**-Key.
   Niemals den `service_role`/`secret` Key verwenden.
4. Beide Werte in `docs/config.js` eintragen.

### 2. Auf GitHub Pages veröffentlichen
1. Repository auf GitHub anlegen (öffentlich, damit Pages kostenlos geht) und den Ordner hochladen.
2. Im Repository **Settings → Pages**: Source **Deploy from a branch**, Branch `main`, Ordner `/docs`.
3. Nach ca. einer Minute läuft das Spiel unter `https://<name>.github.io/<repo>/`.

### 3. QR-Code
Aus der Pages-Adresse einen QR-Code erzeugen und ausdrucken oder in die Familiengruppe schicken.

## Nach Änderungen am Spiel

```powershell
./build.ps1
```

Danach committen und pushen.

## Testen

- `…/#test` – Sonderblöcke kommen mit 20 % Chance, der Wisch-Knopf erscheint immer.
- `…/#n15` – Feld 15×15 statt 10×10.

## Gut zu wissen

- Jeder mit dem Link kann spielen und Bilder speichern. Ändern oder löschen kann niemand über die Seite; aufräumen geht im Supabase-Dashboard unter **Table Editor → gallery**.
- Es bleiben immer nur die neuesten 50 Bilder.
- Kostenlose Supabase-Projekte schlafen ein, wenn eine Woche lang niemand spielt. Dann im Dashboard auf **Restore** klicken.
- Ohne Einträge in `config.js` funktioniert das Spiel trotzdem; Bilder bleiben dann nur auf dem jeweiligen Gerät.
