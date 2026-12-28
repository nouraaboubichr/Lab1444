#!/usr/bin/env bash
set -euo pipefail
source "$(dirname -- "${BASH_SOURCE[0]}")/common.sh"
exec 9>"$LOG_DIR/.lifecycle.lock"
flock 9
pid="$(read_pid)"
if ! is_running "$pid"; then rm -f "$PID_FILE"; echo "Aucun processus SpringBash actif."; exit 0; fi
echo "Arrêt de l'application Spring Boot (PID : $pid)..."
kill -TERM "$pid"
for ((i=0;i<25;i++)); do
    if ! is_running "$pid"; then rm -f "$PID_FILE"; echo "Processus $pid arrêté avec succès.";exit 0;fi
    sleep 1
done
echo "Le processus n'est pas arrêté ; vérifiez les logs avant toute action forcée." >&2;exit 1
