#!/usr/bin/env bash
set -euo pipefail

cd /9router

if [ -f .env ]; then
  set -a
  # shellcheck disable=SC1091
  . ./.env
  set +a
fi

mkdir -p "${DATA_DIR:-/9router/data}"

exec 9router
