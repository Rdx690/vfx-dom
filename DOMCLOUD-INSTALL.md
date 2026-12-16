# VFX Studio — DOM Cloud All-in-One Installer

This installer prepares the VFX Studio Node.js application on DOM Cloud. It is safe to re-run and preserves existing application data.

## Deploy

1. Ensure the repository is connected to DOM Cloud.
2. Keep the DOM Cloud `node lts` feature enabled.
3. Commit the updated `domcloud.yml` and `vfx-setup.sh` files.
4. Trigger a deployment from DOM Cloud.
5. On first startup, the app automatically creates a root administrator if the users table is empty. The randomly generated credentials are saved in `storage/initial-admin.txt` with private file permissions. Read them over SSH with `cat storage/initial-admin.txt`, sign in at `/auth/login`, then securely save the password and delete that file. If you already have users, no account is created or changed.

## What it does

- Checks Node.js 22.13+ and npm.
- Creates `.env` from `.env.example` only when missing.
- Sets the initial APP_URL from DOM Cloud's DOMAIN variable when available.
- Creates required storage/runtime directories.
- Installs dependencies and runs the repository build check.
- Checks that Node's built-in SQLite module is available.
- Creates the first root admin automatically on an empty users table, using a cryptographically random password.

## Data safety

The script does not delete or overwrite an existing `.env`, `storage/`, SQLite database, backups, or uploaded files. The automatic admin bootstrap runs only when the users table is empty; it never resets an existing account.

## Important limits

This installs the web application only. It does not install Wings or Docker. Wings needs a working Docker daemon, networking/port allocations, and service privileges that shared hosting may not provide.

A browser-only 405 response may be caused by active server-level Nginx/Passenger rules. A repository deployment script cannot modify a protected Nginx master configuration or bypass hosting permissions. If terminal POST requests reach Express but browser POST requests receive 405, the hosting provider must inspect the active virtual host.
