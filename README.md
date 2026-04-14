# test1

## WordPress mit Docker und WP-CLI

Dieses Repository stellt einen lokalen WordPress-Stack mit Docker Compose bereit. Die Provisionierung nutzt WP-CLI und installiert WordPress nur dann, wenn noch keine Installation im persistenten Volume vorhanden ist.

### Enthaltene Services

- `db`: MariaDB fuer WordPress
- `wordpress`: Apache + PHP + WordPress
- `wpcli`: einmaliger Provisioning-Container fuer Installation und Admin-Setup

### Starten

```bash
docker compose up -d db wordpress
docker compose run --rm wpcli
```

Danach ist WordPress unter <http://localhost:8080> erreichbar.

### Admin-Login

- Benutzername: `admin`
- Passwort: `admin123`

### Provisioning-Verhalten

Das Script `scripts/provision-wordpress.sh` arbeitet idempotent:

- wartet auf WordPress-Dateien und Datenbank
- installiert WordPress nur, wenn `wp core is-installed` noch fehlschlaegt
- erstellt den Benutzer `admin`, falls er fehlt
- aktualisiert Passwort, E-Mail und Rolle des Benutzers `admin`, falls er bereits existiert

### Neu aufsetzen

Wenn du die komplette lokale Installation zuruecksetzen willst:

```bash
docker compose down -v
```

Anschliessend kannst du den Stack und die Provisionierung erneut starten.
