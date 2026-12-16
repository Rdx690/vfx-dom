#!/usr/bin/env bash
# VFX Studio - DOM Cloud safe all-in-one application installer
# Safe to re-run: never deletes .env, storage, database, or uploaded files.
set -Eeuo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT"

log() { printf '\n[VFX Installer] %s\n' "$*"; }
fail() { printf '\n[VFX Installer] ERROR: %s\n' "$*" >&2; exit 1; }

command -v node >/dev/null 2>&1 || fail "Node.js missing. Enable DOM Cloud feature: node lts."
command -v npm >/dev/null 2>&1 || fail "npm is missing from PATH."

NODE_MAJOR="$(node -p 'Number(process.versions.node.split(".")[0])')"
NODE_MINOR="$(node -p 'Number(process.versions.node.split(".")[1])')"
if (( NODE_MAJOR < 22 || (NODE_MAJOR == 22 && NODE_MINOR < 13) )); then
  fail "Node.js 22.13+ required; detected $(node --version)."
fi
log "Using Node $(node --version) and npm $(npm --version)"

if [[ ! -f .env ]]; then
  [[ -f .env.example ]] || fail ".env.example is missing."
  cp .env.example .env
  if [[ -n "${DOMAIN:-}" ]]; then
    sed -i "s#^APP_URL=.*#APP_URL=\"https://${DOMAIN}\"#" .env
  fi
  chmod 600 .env || true
  log "Created .env from .env.example"
else
  log "Existing .env preserved; no secrets overwritten"
fi

mkdir -p storage/servers storage/backups storage/logs runtime/java tmp
log "Installing Node dependencies"
npm install --no-audit --no-fund

log "Running project build check"
npm run build

log "Checking built-in SQLite module"
node --input-type=module -e "import('node:sqlite').then(() => console.log('SQLite module available')).catch(e => { console.error(e); process.exit(1) })"

log "Application preparation completed."
printf '\nNext: Passenger starts the app using the command in domcloud.yml.\n'
printf 'Then open /auth/setup in your browser to create the first administrator.\n'
printf 'This installs the panel app only; it does not install Docker or Wings.\n'
