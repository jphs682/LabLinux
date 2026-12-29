# Atividade 01 — Organização de arquivos e diretórios

## Objetivo

Praticar navegação pelo sistema de arquivos, identificação de arquivos, criação de diretórios, cópia e movimentação de arquivos e conferência da estrutura final.

A especificação oficial do desafio é [Cenário 01](../../docs/CENARIO-01.md).

## Preparação

Na raiz do repositório, execute:

```bash
bash comandos/labctl iniciar 01
bash comandos/labctl status
```

O cenário será criado automaticamente em `~/linux-learning-lab/atividade-01`. Entre na área de trabalho e explore o estado inicial:

```bash
cd ~/linux-learning-lab/atividade-01
pwd
ls -la
find .
```

Os arquivos com extensão `.jpg` e `.pdf` são arquivos didáticos simulados com conteúdo textual, não imagens ou PDFs reais.

## Desafio

Organize os materiais em uma pasta chamada `projeto`, criando nela:

- `projeto/imagens/`
- `projeto/documentos/`
- `projeto/anotacoes/`
- `projeto/backup/`

Depois, execute as tarefas:

1. Mova `foto-feira.jpg` e `paisagem.jpg` para `projeto/imagens/`.
2. Mova `relatorio.pdf` e `resumo.pdf` para `projeto/documentos/`.
3. Mova `anotacoes.txt` e `rascunhos/ideias.txt` para `projeto/anotacoes/`, usando o nome de destino `ideias.txt`.
4. Copie `leia-me.txt` para `projeto/backup/leia-me.txt`, mantendo o original no local inicial.

Não apague os demais arquivos ou diretórios. A atividade não exige remoção de conteúdo.

## Comandos que podem ajudar

- `pwd` e `ls` — exploram a localização e os itens.
- `find` — localiza arquivos nas subpastas.
- `mkdir` — cria diretórios.
- `mv` — move arquivos.
- `cp` — copia arquivos.

## Dicas

Volte à raiz do repositório e execute:

```bash
bash comandos/labctl dicas 01
```

## Verificação

Depois de concluir, volte à raiz do repositório e execute:

```bash
bash comandos/labctl verificar 01
```

O verificador apresenta os sete critérios como `[OK]` ou `[PENDENTE]` e informa o total atendido. Ele avalia o estado final, não o histórico nem a ordem dos comandos, e não altera os arquivos.

## Recomeçar

Para apagar somente a área gerenciada e gerar novamente o cenário inicial:

```bash
bash comandos/labctl restaurar 01
bash comandos/labctl iniciar 01
```

A restauração pede confirmação antes de remover os arquivos.
