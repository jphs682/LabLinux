#!/usr/bin/env bash
set -Eeuo pipefail
WORK_DIR="\${1:-}"
if [[ -z "\${WORK_DIR}" || ! -d "\${WORK_DIR}" || -L "\${WORK_DIR}" ]]; then
  echo "Uso: bash verificadores/01.sh CAMINHO_DA_ATIVIDADE" >&2
  exit 2
fi
checks=0
passed=0
check() {
  local description="$1"
  shift
  checks=$((checks + 1))
  if "$@"; then
    printf '[OK] %s\n' "$description"
    passed=$((passed + 1))
  else
    printf '[PENDENTE] %s\n' "$description"
  fi
}
check "Diretório projeto existe" test -d "\${WORK_DIR}/projeto"
check "Arquivo projeto/README.md existe" test -f "\${WORK_DIR}/projeto/README.md"
check "Arquivo projeto/anotacoes.txt existe" test -f "\${WORK_DIR}/projeto/anotacoes.txt"
check "Diretório projeto/backup existe" test -d "\${WORK_DIR}/projeto/backup"
check "Cópia README.md existe em backup" test -f "\${WORK_DIR}/projeto/backup/README.md"
printf '\nResultado: %d/%d requisitos atendidos.\n' "$passed" "$checks"
if [[ "$passed" -eq "$checks" ]]; then
  echo "Parabéns! Atividade 01 concluída."
  exit 0
fi
echo "Ainda há tarefas pendentes. Consulte: bash comandos/labctl dicas 01"
exit 1
