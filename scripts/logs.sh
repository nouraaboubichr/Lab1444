#!/usr/bin/env bash
set -euo pipefail
source "$(dirname -- "${BASH_SOURCE[0]}")/common.sh"
file="$LOG_DIR/app.log"
if [[ -f "$LOG_DIR/current-log" ]]; then file="$(cat "$LOG_DIR/current-log")"; fi
[[ -f "$file" ]] || { echo "Aucun fichier de logs disponible." >&2;exit 1; }
if [[ "${1:-}" == "--follow" ]]; then tail -n 30 -f "$file"; else echo "Affichage des 30 dernières lignes de logs :";tail -n 30 "$file";fi
