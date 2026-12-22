#!/usr/bin/env bash
set -Eeuo pipefail

WORK_DIR="${1:-}"
if [[ -z "${WORK_DIR}" || ! -d "${WORK_DIR}" || -L "${WORK_DIR}" ]]; then
  echo "Uso: bash modelos/01/verificar.sh CAMINHO_DA_ATIVIDADE" >&2
  exit 2
fi

# Sete critérios da seção 5 de docs/CENARIO-01.md. Somente leitura.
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

check "Os quatro diretórios de destino existem" bash -c '
  base=$1
  [[ -d "$base/projeto/imagens" &&
     -d "$base/projeto/documentos" &&
     -d "$base/projeto/anotacoes" &&
     -d "$base/projeto/backup" ]]
' _ "$WORK_DIR"

check "Os dois arquivos de imagem estão em projeto/imagens" bash -c '
  base=$1
  [[ -f "$base/projeto/imagens/foto-feira.jpg" &&
     -f "$base/projeto/imagens/paisagem.jpg" ]]
' _ "$WORK_DIR"

check "Os dois arquivos PDF estão em projeto/documentos" bash -c '
  base=$1
  [[ -f "$base/projeto/documentos/relatorio.pdf" &&
     -f "$base/projeto/documentos/resumo.pdf" ]]
' _ "$WORK_DIR"

check "Os dois arquivos de anotação estão em projeto/anotacoes" bash -c '
  base=$1
  [[ -f "$base/projeto/anotacoes/anotacoes.txt" &&
     -f "$base/projeto/anotacoes/ideias.txt" ]]
' _ "$WORK_DIR"

check "A cópia de leia-me.txt existe em projeto/backup" test -f "${WORK_DIR}/projeto/backup/leia-me.txt"
check "O leia-me.txt original continua no local inicial" test -f "${WORK_DIR}/leia-me.txt"

check "Os arquivos movidos não permanecem nos locais de origem" bash -c '
  base=$1
  [[ ! -e "$base/foto-feira.jpg" &&
     ! -e "$base/paisagem.jpg" &&
     ! -e "$base/relatorio.pdf" &&
     ! -e "$base/resumo.pdf" &&
     ! -e "$base/anotacoes.txt" &&
     ! -e "$base/rascunhos/ideias.txt" ]]
' _ "$WORK_DIR"

printf '\nResultado: %d/%d critérios atendidos.\n' "$passed" "$checks"
if [[ "$passed" -eq "$checks" ]]; then
  echo "Parabéns! Atividade 01 concluída."
  exit 0
fi
echo "Ainda há tarefas pendentes. Consulte: bash comandos/labctl dicas 01"
exit 1
