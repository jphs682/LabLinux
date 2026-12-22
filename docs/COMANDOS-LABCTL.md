# Interface de comandos do labctl

**Documento:** DOC-001  
**Projeto:** LabLinux  
**Status:** Nomenclatura oficial e comandos implementados da atividade 01  
**Linguagem da interface:** Português  
**Ferramenta:** `labctl` (nome mantido)

---

## 1. Objetivo

Este documento define os nomes dos comandos próprios do `labctl` e registra quais funcionalidades estão implementadas no protótipo da atividade 01.

## 2. Nomenclatura

O nome `labctl` será mantido. Os subcomandos próprios priorizam palavras em português. Comandos tradicionais do Linux, como `ls`, `cd`, `pwd`, `mkdir`, `touch`, `cp`, `mv`, `rm`, `cat` e `find`, não serão traduzidos.

## 3. Comandos implementados nesta versão

Execute os comandos a partir da raiz do repositório:

| Comando | Finalidade |
|---|---|
| `bash comandos/labctl ajuda` | Exibir instruções. |
| `bash comandos/labctl versao` | Exibir a versão. |
| `bash comandos/labctl status` | Consultar se a atividade 01 foi iniciada. |
| `bash comandos/labctl iniciar 01` | Criar a área de trabalho e gerar o cenário inicial. |
| `bash comandos/labctl dicas 01` | Exibir `modelos/01/dicas.txt`. |
| `bash comandos/labctl verificar 01` | Conferir os sete critérios do cenário. |
| `bash comandos/labctl restaurar 01` | Remover, após confirmação, a área gerenciada. |

Também são aceitos os aliases `situacao`, `conferir` e `recuperar`.

A área de trabalho local é `~/linux-learning-lab/atividade-01`. O protótipo deve ser executado sem privilégios de root. Contas separadas, ACL, pontuação, histórico e preparação da VM pertencem a etapas posteriores.

## 4. Comandos planejados

| Comando | Finalidade |
|---|---|
| `labctl participantes` | Listar participantes. |
| `labctl atividades` | Listar atividades. |
| `labctl pontuacao` | Consultar pontuação. |
| `labctl historico` | Consultar histórico. |
| `labctl professor recuperar-tudo` | Recuperar todas as atividades com autorização. |
| `labctl admin criar-atividade 01` | Criar uma atividade. |
| `labctl admin preparar-atividade 01` | Preparar arquivos e recursos. |
| `labctl admin conferir-atividade 01` | Conferir configuração. |
| `labctl atualizar` | Atualizar o laboratório. |
| `labctl atualizar --conferir` | Consultar atualização sem aplicá-la. |

Os comandos desta seção são planejados, não implementados.

## 5. Comportamento

- `iniciar 01` executa `modelos/01/criar.sh` dentro da área de trabalho.
- Uma área já marcada como gerenciada não é sobrescrita ao iniciar novamente.
- `verificar 01` executa `modelos/01/verificar.sh`, somente para leitura.
- `dicas 01` lê `modelos/01/dicas.txt`.
- `restaurar 01` exige confirmação e remove somente a área marcada como gerenciada.
- Os comandos validam o identificador de atividade aceito pelo protótipo.

## 6. Limites desta versão

Esta implementação não cria contas separadas, não configura ACL, não mantém pontuação ou histórico e não prepara uma VM. O diretório de trabalho fica no diretório pessoal do usuário que executa o comando.

---

**Padrão:** manter `labctl` e utilizar subcomandos próprios em português, sem modificar os comandos nativos do Linux.
