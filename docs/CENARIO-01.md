# Cenário 01 — Organização de arquivos e diretórios

**Conta de trabalho:** `atividade01`  
**Conta de entrada na VM:** `aluno`  
**Nível:** inicial  
**Tipo:** A — arquivos e diretórios  
**Estado:** especificação pedagógica; implementação e conferência ainda pendentes.

## 1. Objetivo

Praticar navegação pelo sistema de arquivos, identificação de arquivos, criação de diretórios, cópia e movimentação de arquivos e conferência da estrutura final.

## 2. Fluxo de acesso

1. O participante entra na VM usando a conta neutra `aluno`.
2. Consulta as atividades com `labctl atividades`.
3. Inicia o cenário com `labctl iniciar 01`.
4. O sistema prepara o ambiente e abre uma sessão comum como `atividade01`.
5. O participante trabalha somente em sua área, inicialmente em `/home/atividade01/`.
6. Ao terminar, executa `exit` para retornar à conta `aluno`.
7. A partir de `aluno`, utiliza `labctl conferir 01`, `labctl dicas 01` ou `labctl recuperar 01`.

A conta `atividade01` não é uma conta pessoal do estudante. Ela representa o ambiente isolado da atividade 01.

## 3. Situação inicial

O cenário apresenta arquivos soltos, diretórios com nomes pouco claros, pastas vazias e cópias de alguns arquivos. Os arquivos com extensão `.jpg` e `.pdf` deste protótipo são arquivos didáticos de texto, não imagens ou PDFs reais.

O participante deve primeiro explorar o ambiente usando `pwd`, `ls`, `ls -l` e `find`. Não deve presumir que a extensão garante o formato real de um arquivo.

## 4. Tarefa proposta

Dentro de `/home/atividade01/`, organizar os materiais em uma pasta chamada `projeto`, criando nela os diretórios:

- `projeto/imagens/`
- `projeto/documentos/`
- `projeto/anotacoes/`
- `projeto/backup/`

Em seguida:

1. Mover `foto-feira.jpg` e `paisagem.jpg` para `projeto/imagens/`.
2. Mover `relatorio.pdf` e `resumo.pdf` para `projeto/documentos/`.
3. Mover `anotacoes.txt` e `rascunhos/ideias.txt` para `projeto/anotacoes/`.
4. Copiar `leia-me.txt` para `projeto/backup/leia-me.txt`, mantendo o original no local inicial.
5. Conferir o resultado com `ls`, `find` e, se desejar, `cmp` para comparar a cópia com o original.

Os demais arquivos e diretórios do cenário devem permanecer disponíveis para exploração. A atividade inicial não exige apagar arquivos.

## 5. Critérios de conferência planejados

O verificador da M4 deverá avaliar o estado final, sem ler histórico de comandos e sem alterar os arquivos. Critérios mínimos:

1. Os quatro diretórios de destino existem.
2. Os dois arquivos de imagem simulados estão em `projeto/imagens/`.
3. Os dois arquivos PDF simulados estão em `projeto/documentos/`.
4. Os dois arquivos de anotação estão em `projeto/anotacoes/`.
5. A cópia de `leia-me.txt` existe em `projeto/backup/`.
6. O arquivo original `leia-me.txt` continua no local inicial.
7. Os arquivos movidos não permanecem duplicados nos locais de origem.

A pontuação deverá ser calculada pelo número de critérios atendidos. A quantidade e o peso definitivo dos critérios poderão ser ajustados após a primeira revisão pedagógica e os testes.

## 6. Comandos Linux trabalhados

- Navegação e inspeção: `pwd`, `ls`, `find`.
- Criação: `mkdir`.
- Cópia: `cp`.
- Movimentação e renomeação: `mv`.
- Comparação opcional: `cmp` ou `diff`.

Os comandos nativos permanecem em inglês. Somente os subcomandos próprios do `labctl` são apresentados em português.

## 7. Estado de implementação

A pasta `modelos/01/` contém um protótipo do cenário inicial. O script de criação ainda precisa ser ajustado para refletir integralmente esta especificação; o verificador permanece reservado à M4. Esta documentação não declara que o cenário foi executado ou testado na VM.
