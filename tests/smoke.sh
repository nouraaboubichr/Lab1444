#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname -- "${BASH_SOURCE[0]}")/.."
trap './scripts/stop.sh >/dev/null 2>&1 || true' EXIT
./scripts/run.sh
./scripts/healthcheck.sh
pid="$(cat logs/app.pid)"
./scripts/run.sh
test "$pid" = "$(cat logs/app.pid)"
curl -fsS "${BASE_URL:-http://127.0.0.1:8085}/api/status"
printf '\n'
./scripts/deploy.sh --prebuilt
test "$pid" != "$(cat logs/app.pid)"
./scripts/healthcheck.sh
./scripts/archive-logs.sh
./scripts/stop.sh
if ./scripts/healthcheck.sh; then echo 'Echec : service toujours actif' >&2; exit 1; fi
echo 'Tests de fumee reussis.'
