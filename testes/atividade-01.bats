#!/usr/bin/env bats

setup() {
  REPO_ROOT="$(cd -- "${BATS_TEST_DIRNAME}/.." && pwd)"
  LABCTL="${REPO_ROOT}/comandos/labctl"
  export HOME="${BATS_TEST_TMPDIR}/home"
  mkdir -p "$HOME"
  WORK="${HOME}/linux-learning-lab/atividade-01"
}

@test "inicia o cenário 01 e deixa-o pendente" {
  run bash "$LABCTL" iniciar 01
  [ "$status" -eq 0 ]
  [ -f "$WORK/foto-feira.jpg" ]

  run bash "$LABCTL" conferir 01
  [ "$status" -eq 1 ]
  [[ "$output" == *"0%"* ]]
  [[ "$output" == *"FALHA"* ]]
}

@test "conferência parcial informa percentual sem alterar arquivos" {
  run bash "$LABCTL" iniciar 01
  [ "$status" -eq 0 ]

  mkdir -p "$WORK/projeto/imagens" "$WORK/projeto/documentos"
  mv "$WORK/foto-feira.jpg" "$WORK/paisagem.jpg" "$WORK/projeto/imagens/"
  mv "$WORK/relatorio.pdf" "$WORK/resumo.pdf" "$WORK/projeto/documentos/"

  before="$(find "$WORK" -type f -print0 | sort -z | xargs -0 sha256sum)"
  run bash "$LABCTL" conferir 01
  [ "$status" -eq 1 ]
  [[ "$output" == *"28%"* ]]
  after="$(find "$WORK" -type f -print0 | sort -z | xargs -0 sha256sum)""
  [ "$before" = "$after" ]
}

@test "aprova o cenário resolvido e recupera com confirmação" {
  run bash "$LABCTL" iniciar 01
  [ "$status" -eq 0 ]

  mkdir -p "$WORK/projeto/imagens" "$WORK/projeto/documentos" \
    "$WORK/projeto/anotacoes" "$WORK/projeto/backup"
  mv "$WORK/foto-feira.jpg" "$WORK/paisagem.jpg" "$WORK/projeto/imagens/"
  mv "$WORK/relatorio.pdf" "$WORK/resumo.pdf" "$WORK/projeto/documentos/"
  mv "$WORK/anotacoes.txt" "$WORK/projeto/anotacoes/"
  mv "$WORK/rascunhos/ideias.txt" "$WORK/projeto/anotacoes/ideias.txt"
  cp "$WORK/leia-me.txt" "$WORK/projeto/backup/leia-me.txt"

  run bash "$LABCTL" conferir 01
  [ "$status" -eq 0 ]
  [[ "$output" == *"100%"* ]]

  run bash -c "printf 's\\n' | bash \"$LABCTL\" recuperar 01"
  [ "$status" -eq 0 ]
  [ ! -e "$WORK" ]
}

@test "uso inválido retorna código 2" {
  run bash "$LABCTL" conferir 02
  [ "$status" -eq 2 ]
}
