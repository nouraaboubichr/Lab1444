#!/usr/bin/env bash
set -euo pipefail
source "$(dirname -- "${BASH_SOURCE[0]}")/common.sh"
response="$(curl -fsS --max-time 5 "$BASE_URL/actuator/health")" || { echo "Service indisponible." >&2;exit 1; }
printf '%s\n' "$response"
grep -Eq '"status"[[:space:]]*:[[:space:]]*"UP"' <<< "$response"
