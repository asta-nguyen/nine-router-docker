#!/usr/bin/env bash
set -euo pipefail

APP_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$APP_DIR"

if [ -f .env ]; then
  set -a
  # shellcheck disable=SC1091
  . ./.env
  set +a
fi

DATA_DIR="${DATA_DIR:-$APP_DIR/data}"
export DATA_DIR

mkdir -p "$DATA_DIR"

exec 9router --tray --skip-update
