#!/bin/bash
# DLTS - MeshCentral Dev deployment (Production-style with docker-compose)

set -e

BASEDIR="$(cd "$(dirname "$0")" && pwd)"

cd "$BASEDIR"

# נוודא שתיקיות הדאטה קיימות
mkdir -p "$BASEDIR/mesh-data"
mkdir -p "$BASEDIR/mesh-mongo-data"

# אם עוד אין config.json, נעתיק מה-dev (אפשר גם תמיד לדרוס ב-DEV)
if [ ! -f "$BASEDIR/mesh-data/config.json" ]; then
  echo "Copying dev config.json into mesh-data..."
  cp "$BASEDIR/dlts-deploy/config.dev.json" "$BASEDIR/mesh-data/config.json"
fi

# למשוך אימג'ים ולהרים את הסטאק
docker compose -f docker-compose.dev.yml pull
docker compose -f docker-compose.dev.yml up -d

echo "MeshCentral DEV is up (ports 80/443 on this machine)."
