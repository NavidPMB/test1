# test1

Lokales WordPress-Setup mit Docker, MySQL, automatischer Installation per `wp-cli` und einem einfachen Custom Theme namens `leonTheme`.

## Enthalten

- Docker Compose Stack mit:
  - `db` (MySQL 8)
  - `wordpress` (Apache + PHP)
  - `wpcli` für die automatische Erstinstallation
- WordPress-Installation mit folgenden lokalen Zugangsdaten:
  - Admin Benutzer: `admin`
  - Passwort: `admin123`
- Eigenes Theme unter `wordpress/themes/leonTheme`

## Starten

Voraussetzung: Docker mit Compose-Unterstützung ist lokal installiert.

```bash
docker compose up -d db wordpress
docker compose run --rm wpcli
```

Danach ist WordPress unter <http://localhost:8080> erreichbar.

## Login

- URL: <http://localhost:8080/wp-admin>
- Benutzername: `admin`
- Passwort: `admin123`

## Hinweise

- Die Installation ist für lokale Entwicklung gedacht.
- Das Script `scripts/install-wordpress.sh` lädt WordPress herunter, erstellt `wp-config.php`, installiert WordPress und aktiviert `leonTheme`.
- Persistente Daten liegen in Docker Volumes (`db_data`, `wordpress_data`).
