#!/usr/bin/env bash
set -Eeuo pipefail

# Compatibilidade com o caminho legado: a especificação oficial e o
# verificador da atividade 01 ficam em modelos/01/.
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd -- "${SCRIPT_DIR}/.." && pwd)"
exec bash "${REPO_ROOT}/modelos/01/verificar.sh" "${1:-}"
