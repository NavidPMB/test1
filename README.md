# WordPress Docker Setup

This repository now contains a minimal Docker Compose setup for running **WordPress with MySQL** locally.

## Included services

- **wordpress**: official `wordpress:latest` image
- **db**: official `mysql:8.0` image
- Persistent Docker volumes for both WordPress files and MySQL data

## Quick start

1. Copy the environment template:

   ```bash
   cp .env.example .env
   ```

2. Optionally edit `.env` and change passwords or the exposed port.

3. Start the stack:

   ```bash
   docker compose up -d
   ```

4. Open WordPress in your browser:

   ```
   http://localhost:8080
   ```

   If you changed `WORDPRESS_PORT` in `.env`, use that port instead.

## Environment variables

Defined in `.env.example`:

- `WORDPRESS_PORT`: local port mapped to the WordPress container
- `MYSQL_DATABASE`: WordPress database name
- `MYSQL_USER`: WordPress database user
- `MYSQL_PASSWORD`: WordPress database password
- `MYSQL_ROOT_PASSWORD`: MySQL root password

## Stop the stack

```bash
docker compose down
```

## Remove containers and volumes

```bash
docker compose down -v
```

This deletes the persisted WordPress and MySQL data volumes.
