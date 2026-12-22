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

check_dest_dirs() {
  [[ -d "${WORK_DIR}/projeto/imagens" &&
     -d "${WORK_DIR}/projeto/documentos" &&
     -d "${WORK_DIR}/projeto/anotacoes" &&
     -d "${WORK_DIR}/projeto/backup" ]]
}
check_images() {
  [[ -f "${WORK_DIR}/projeto/imagens/foto-feira.jpg" &&
     -f "${WORK_DIR}/projeto/imagens/paisagem.jpg" ]]
}
check_pdfs() {
  [[ -f "${WORK_DIR}/projeto/documentos/relatorio.pdf" &&
     -f "${WORK_DIR}/projeto/documentos/resumo.pdf" ]]
}
check_notes() {
  [[ -f "${WORK_DIR}/projeto/anotacoes/anotacoes.txt" &&
     -f "${WORK_DIR}/projeto/anotacoes/ideias.txt" ]]
}
check_backup() {
  [[ -f "${WORK_DIR}/projeto/backup/leia-me.txt" ]]
}
check_original() {
  [[ -f "${WORK_DIR}/leia-me.txt" ]]
}
check_sources_clean() {
  [[ ! -e "${WORK_DIR}/foto-feira.jpg" &&
     ! -e "${WORK_DIR}/paisagem.jpg" &&
     ! -e "${WORK_DIR}/relatorio.pdf" &&
     ! -e "${WORK_DIR}/resumo.pdf" &&
     ! -e "${WORK_DIR}/anotacoes.txt" &&
     ! -e "${WORK_DIR}/rascunhos/ideias.txt" ]]
}

check "Os quatro diretórios de destino existem" check_dest_dirs
check "Os dois arquivos de imagem estão em projeto/imagens" check_images
check "Os dois arquivos PDF estão em projeto/documentos" check_pdfs
check "Os dois arquivos de anotação estão em projeto/anotacoes" check_notes
check "A cópia de leia-me.txt existe em projeto/backup" check_backup
check "O leia-me.txt original continua no local inicial" check_original
check "Os arquivos movidos não permanecem nos locais de origem" check_sources_clean

printf '\nResultado: %d/%d critérios atendidos.\n' "$passed" "$checks"
if [[ "$passed" -eq "$checks" ]]; then
  echo "Parabéns! Atividade 01 concluída."
  exit 0
fi
echo "Ainda há tarefas pendentes. Consulte: bash comandos/labctl dicas 01"
exit 1
