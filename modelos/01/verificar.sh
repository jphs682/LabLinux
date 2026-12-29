#!/usr/bin/env bash
set -Eeuo pipefail

WORK_DIR="${1:-}"
if [[ -z "${WORK_DIR}" || ! -d "${WORK_DIR}" || -L "${WORK_DIR}" ]]; then
  echo "Uso: bash modelos/01/verificar.sh CAMINHO_DA_ATIVIDADE" >&2
  exit 2
fi

checks=0
passed=0

check() {
  local description="$1"
  local result="$2"
  checks=$((checks + 1))
  if [[ "$result" == "OK" ]]; then
    printf 'OK %s\n' "$description"
    passed=$((passed + 1))
  else
    printf 'FALHA %s\n' "$description"
  fi
}

check "Os quatro diretórios de destino existem" "$(
  [[ -d "${WORK_DIR}/projeto/imagens" &&
     -d "${WORK_DIR}/projeto/documentos" &&
     -d "${WORK_DIR}/projeto/anotacoes" &&
     -d "${WORK_DIR}/projeto/backup" ]] && printf OK || printf FALHA
)"
check "Os dois arquivos de imagem estão em projeto/imagens" "$(
  [[ -f "${WORK_DIR}/projeto/imagens/foto-feira.jpg" &&
     -f "${WORK_DIR}/projeto/imagens/paisagem.jpg" ]] && printf OK || printf FALHA
)"
check "Os dois arquivos PDF estão em projeto/documentos" "$(
  [[ -f "${WORK_DIR}/projeto/documentos/relatorio.pdf" &&
     -f "${WORK_DIR}/projeto/documentos/resumo.pdf" ]] && printf OK || printf FALHA
)"
check "Os dois arquivos de anotação estão em projeto/anotacoes" "$(
  [[ -f "${WORK_DIR}/projeto/anotacoes/anotacoes.txt" &&
     -f "${WORK_DIR}/projeto/anotacoes/ideias.txt" ]] && printf OK || printf FALHA
)"
check "A cópia de leia-me.txt existe em projeto/backup" "$(
  [[ -f "${WORK_DIR}/projeto/backup/leia-me.txt" ]] && printf OK || printf FALHA
)"
check "O leia-me.txt original continua no local inicial" "$(
  [[ -f "${WORK_DIR}/leia-me.txt" ]] && printf OK || printf FALHA
)"
check "Os arquivos movidos não permanecem nos locais de origem" "$(
  [[ ! -e "${WORK_DIR}/foto-feira.jpg" &&
     ! -e "${WORK_DIR}/paisagem.jpg" &&
     ! -e "${WORK_DIR}/relatorio.pdf" &&
     ! -e "${WORK_DIR}/resumo.pdf" &&
     ! -e "${WORK_DIR}/anotacoes.txt" &&
     ! -e "${WORK_DIR}/rascunhos/ideias.txt" ]] && printf OK || printf FALHA
)"

percentage=$((passed * 100 / checks))
printf '\nResultado: %d/%d critérios atendidos (%d%%).\n' "$passed" "$checks" "$percentage"
if [[ "$passed" -eq "$checks" ]]; then
  echo "Parabéns! Atividade 01 concluída."
  exit 0
fi
echo "Ainda há tarefas pendentes. Consulte: labctl dicas 01"
exit 1
