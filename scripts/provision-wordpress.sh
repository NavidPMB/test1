#!/bin/sh
set -eu

WP_PATH=${WP_PATH:-/var/www/html}
WP_URL=${WP_URL:-http://localhost:8080}
WP_TITLE=${WP_TITLE:-LeonLab WordPress}
WP_ADMIN_USER=${WP_ADMIN_USER:-admin}
WP_ADMIN_PASSWORD=${WP_ADMIN_PASSWORD:-admin123}
WP_ADMIN_EMAIL=${WP_ADMIN_EMAIL:-admin@example.com}

wait_for_wordpress_files() {
  i=0
  while [ ! -f "$WP_PATH/wp-load.php" ]; do
    i=$((i + 1))
    if [ "$i" -ge 30 ]; then
      echo "Timed out waiting for WordPress files in $WP_PATH" >&2
      exit 1
    fi
    sleep 2
  done
}

wait_for_database() {
  i=0
  until wp db check --path="$WP_PATH" --allow-root >/dev/null 2>&1; do
    i=$((i + 1))
    if [ "$i" -ge 30 ]; then
      echo "Timed out waiting for database connectivity" >&2
      exit 1
    fi
    sleep 2
  done
}

wait_for_wordpress_files
wait_for_database

if ! wp core is-installed --path="$WP_PATH" --allow-root >/dev/null 2>&1; then
  echo "Installing WordPress..."
  wp core install \
    --path="$WP_PATH" \
    --url="$WP_URL" \
    --title="$WP_TITLE" \
    --admin_user="$WP_ADMIN_USER" \
    --admin_password="$WP_ADMIN_PASSWORD" \
    --admin_email="$WP_ADMIN_EMAIL" \
    --skip-email \
    --allow-root
else
  echo "WordPress already installed; skipping core install."
fi

if wp user get "$WP_ADMIN_USER" --path="$WP_PATH" --field=ID --allow-root >/dev/null 2>&1; then
  echo "Updating existing admin user password and email..."
  wp user update "$WP_ADMIN_USER" \
    --path="$WP_PATH" \
    --user_pass="$WP_ADMIN_PASSWORD" \
    --user_email="$WP_ADMIN_EMAIL" \
    --role=administrator \
    --allow-root >/dev/null
else
  echo "Creating admin user..."
  wp user create "$WP_ADMIN_USER" "$WP_ADMIN_EMAIL" \
    --path="$WP_PATH" \
    --user_pass="$WP_ADMIN_PASSWORD" \
    --role=administrator \
    --allow-root >/dev/null
fi

echo "Provisioning complete. Admin login: $WP_ADMIN_USER"
