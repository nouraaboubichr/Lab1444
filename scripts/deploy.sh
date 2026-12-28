#!/usr/bin/env bash
set -euo pipefail
source "$(dirname -- "${BASH_SOURCE[0]}")/common.sh"
if [[ "${1:-}" == "--prebuilt" ]]; then
    jar="$ROOT/dist/springbash.jar"
    echo "Déploiement du JAR précompilé (sans build Maven)."
else
    echo "Compilation et tests du projet Spring Boot..."
    mvn -B clean package
    jar="$ROOT/target/springbash-1.0.0.jar"
fi
[[ -f "$jar" ]] || { echo "JAR introuvable : $jar" >&2;exit 1; }
echo "Déploiement de la nouvelle version..."
"$ROOT/scripts/stop.sh"
"$ROOT/scripts/run.sh" "$jar" "$LOG_DIR/deploy.log"
echo "Nouvelle version déployée ; healthcheck UP."
