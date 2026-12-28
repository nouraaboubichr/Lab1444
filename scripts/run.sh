#!/usr/bin/env bash
set -euo pipefail
source "$(dirname -- "${BASH_SOURCE[0]}")/common.sh"
exec 9>"$LOG_DIR/.lifecycle.lock"
flock 9
pid="$(read_pid)"
if is_running "$pid"; then echo "Application déjà démarrée (PID : $pid)."; exit 0; fi
rm -f "$PID_FILE"
jar="${1:-$(choose_jar)}"
log="${2:-$LOG_DIR/app.log}"
[[ -f "$jar" ]] || { echo "JAR introuvable : $jar" >&2; exit 1; }
# Ne pas prétendre avoir démarré si un autre service répond déjà.
if curl -sS --max-time 2 "$BASE_URL/" >/dev/null 2>&1; then
    echo "Le port HTTP est déjà utilisé. Arrêt." >&2; exit 1
fi
echo "Démarrage de l'application Spring Boot..."
nohup java "-Dspringbash.instance=$ROOT" -jar "$jar" >"$log" 2>&1 < /dev/null 9>&- &
pid=$!
printf '%s\n' "$pid" > "$PID_FILE"
printf '%s\n' "$log" > "$LOG_DIR/current-log"
for ((i=0;i<60;i++)); do
    if ! is_running "$pid"; then
        # Le tout premier contrôle peut précéder exec(java).
        if (( i>2 )); then echo "Démarrage échoué. Consultez $log" >&2; rm -f "$PID_FILE"; exit 1; fi
    elif health_up; then
        echo "Application démarrée avec succès (PID : $pid)."
        echo "Disponible : $BASE_URL"
        echo "Logs : $log"
        exit 0
    fi
    sleep 1
done
if is_running "$pid"; then kill -TERM "$pid" || true; fi
rm -f "$PID_FILE"
echo "Délai de démarrage dépassé. Consultez $log." >&2;exit 1
