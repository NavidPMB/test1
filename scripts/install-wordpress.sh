#!/usr/bin/env bash
set -euo pipefail

cd /var/www/html

until wp core is-installed --allow-root >/dev/null 2>&1; do
  if ! wp core download --allow-root >/dev/null 2>&1; then
    sleep 5
    continue
  fi

  if [ ! -f wp-config.php ]; then
    wp config create \
      --dbname="${WORDPRESS_DB_NAME}" \
      --dbuser="${WORDPRESS_DB_USER}" \
      --dbpass="${WORDPRESS_DB_PASSWORD}" \
      --dbhost="${WORDPRESS_DB_HOST}" \
      --skip-check \
      --allow-root
  fi

  wp core install \
    --url="http://localhost:8080" \
    --title="LeonLab Local WordPress" \
    --admin_user="admin" \
    --admin_password="admin123" \
    --admin_email="admin@example.com" \
    --skip-email \
    --allow-root

done

wp theme activate leonTheme --allow-root
wp option update blogdescription "Local WordPress setup for LeonLab" --allow-root

echo "WordPress installation complete."
