#!/usr/bin/env bash
set -euo pipefail
source "$(dirname -- "${BASH_SOURCE[0]}")/common.sh"
mkdir -p "$ROOT/archives"
archive="$ROOT/archives/logs_$(date +%Y%m%d_%H%M%S).tar.gz"
shopt -s nullglob
logs=(logs/*.log)
(( ${#logs[@]} > 0 )) || { echo "Aucun log à archiver." >&2;exit 1; }
tar -czf "$archive" "${logs[@]}"
echo "Archive créée : $archive"
