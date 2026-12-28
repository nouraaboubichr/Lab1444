#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)"
cd "$ROOT"
LOG_DIR="$ROOT/logs"
PID_FILE="$LOG_DIR/app.pid"
BASE_URL="${BASE_URL:-http://127.0.0.1:8085}"
mkdir -p "$LOG_DIR"
is_running() {
    local pid="${1:-}"
    [[ "$pid" =~ ^[0-9]+$ ]] && [[ -r "/proc/$pid/cmdline" ]] &&
      kill -0 "$pid" 2>/dev/null &&
      tr '\0' '\n' < "/proc/$pid/cmdline" | grep -Fxq -- "-Dspringbash.instance=$ROOT"
}
read_pid(){ if [[ -f "$PID_FILE" ]]; then cat "$PID_FILE"; fi; }
choose_jar(){
    if [[ -f "$ROOT/target/springbash-1.0.0.jar" ]]; then
        printf '%s\n' "$ROOT/target/springbash-1.0.0.jar"
    elif [[ -f "$ROOT/dist/springbash.jar" ]]; then
        printf '%s\n' "$ROOT/dist/springbash.jar"
    else
        echo "JAR absent. Lancez mvn clean package." >&2;return 1
    fi
}
health_up(){
    curl -fsS --max-time 3 "$BASE_URL/actuator/health" 2>/dev/null | grep -Eq '"status"[[:space:]]*:[[:space:]]*"UP"'
}
