#!/usr/bin/env bash
set -euo pipefail
source "$(dirname -- "${BASH_SOURCE[0]}")/common.sh"
[[ $# -eq 1 ]] || { echo "Usage : $0 utilisateur@serveur:/opt/apps/" >&2;exit 2; }
jar="$(choose_jar)"
echo "Transfert du JAR vers la destination explicitement fournie..."
scp -- "$jar" "$1"
