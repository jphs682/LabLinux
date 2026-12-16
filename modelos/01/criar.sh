#!/usr/bin/env bash
set -euo pipefail

# Gera o estado inicial do cenário no diretório de trabalho atual.
# O gerador da M3 deverá preparar uma área vazia antes de chamar este script.
# Os arquivos com extensões .jpg e .pdf são arquivos didáticos simulados:
# seu conteúdo é texto determinístico, não são imagens ou PDFs reais.

criar_arquivo() {
    local caminho="$1"
    local conteudo="$2"

    mkdir -p -- "$(dirname -- "$caminho")"
    printf '%s\n' "$conteudo" > "$caminho"
}

mkdir -p -- "rascunhos" "rascunhos/sem-conteudo" "temporarios" "materiais" "materiais/novos" "entregas/antigas" "entregas/pendentes"

criar_arquivo "foto-feira.jpg" "LABLINUX-CENARIO-01: arquivo simulado foto-feira.jpg"
criar_arquivo "paisagem.jpg" "LABLINUX-CENARIO-01: arquivo simulado paisagem.jpg"
criar_arquivo "anotacoes.txt" "Anotacoes iniciais do participante."
criar_arquivo "leia-me.txt" "Arquivo de apoio do cenario 01."
criar_arquivo "relatorio.pdf" "LABLINUX-CENARIO-01: arquivo simulado relatorio.pdf"
criar_arquivo "resumo.pdf" "LABLINUX-CENARIO-01: arquivo simulado resumo.pdf"

criar_arquivo "rascunhos/ideias.txt" "Ideias para organizar durante a atividade."
criar_arquivo "temporarios/copia-anotacoes.txt" "Anotacoes iniciais do participante."
criar_arquivo "materiais/lista.txt" "Lista de materiais do laboratorio."
criar_arquivo "entregas/antigas/relatorio-antigo.pdf" "LABLINUX-CENARIO-01: arquivo simulado relatorio antigo."

# Duplicatas intencionais para que o aluno pratique identificação e comparação.
criar_arquivo "copia-leia-me.txt" "Arquivo de apoio do cenario 01."
criar_arquivo "materiais/copia-lista.txt" "Lista de materiais do laboratorio."
