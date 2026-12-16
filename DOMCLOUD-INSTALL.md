# VFX Studio — DOM Cloud All-in-One Installer

This installer prepares the VFX Studio Node.js application on DOM Cloud. It is safe to re-run and preserves existing application data.

## Deploy

1. Ensure the repository is connected to DOM Cloud.
2. Keep the DOM Cloud `node lts` feature enabled.
3. Commit the updated `domcloud.yml` and `vfx-setup.sh` files.
4. Trigger a deployment from DOM Cloud.
5. Open `https://YOUR-DOMAIN/auth/setup` and create the first administrator if no administrator exists.

## What it does

- Checks Node.js 22.13+ and npm.
- Creates `.env` from `.env.example` only when missing.
- Sets the initial APP_URL from DOM Cloud's DOMAIN variable when available.
- Creates required storage/runtime directories.
- Installs dependencies and runs the repository build check.
- Checks that Node's built-in SQLite module is available.

## Data safety

The script does not delete or overwrite an existing `.env`, `storage/`, SQLite database, backups, or uploaded files.

## Important limits

This installs the web application only. It does not install Wings or Docker. Wings needs a working Docker daemon, networking/port allocations, and service privileges that shared hosting may not provide.

A browser-only 405 response may be caused by active server-level Nginx/Passenger rules. A repository deployment script cannot modify a protected Nginx master configuration or bypass hosting permissions. If terminal POST requests reach Express but browser POST requests receive 405, the hosting provider must inspect the active virtual host.
