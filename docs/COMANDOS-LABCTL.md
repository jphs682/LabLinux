# Interface de comandos do labctl

**Documento:** DOC-001  
**Projeto:** LabLinux  
**Status:** Padrão de nomenclatura definido para implementação  
**Linguagem da interface:** Português  
**Ferramenta:** `labctl` (nome mantido)

---

## 1. Objetivo

Este documento define os nomes oficiais dos comandos da ferramenta própria `labctl`, utilizada para gerenciar as atividades e os recursos do LabLinux.

A intenção é aproximar a interação com o laboratório da língua portuguesa, tornando os comandos mais claros para estudantes e professores.

## 2. Decisão de nomenclatura

O nome principal `labctl` será mantido. Somente os subcomandos e opções que precisarem de tradução serão adaptados.

Os comandos tradicionais do Linux **não serão traduzidos nem substituídos**. Comandos como `ls`, `cd`, `pwd`, `mkdir`, `touch`, `cp`, `mv`, `rm`, `cat`, `find`, `chmod` e `chown` continuarão sendo utilizados normalmente. Eles fazem parte do conteúdo de aprendizagem do projeto.

A tradução se aplica exclusivamente à interface própria do `labctl`.

## 3. Comandos disponíveis ao estudante

A tabela apresenta a nomenclatura definida para a interface. Os comandos são o padrão planejado e não significam que a funcionalidade já esteja implementada.

| Comando definido | Finalidade |
|---|---|
| `labctl ajuda` | Exibir instruções e a lista de comandos. |
| `labctl situacao` | Consultar a situação atual do laboratório. |
| `labctl versao` | Exibir a versão instalada do laboratório. |
| `labctl participantes` | Listar os usuários/participantes cadastrados no ambiente. |
| `labctl atividades` | Listar as atividades disponíveis. |
| `labctl iniciar 01` | Preparar ou iniciar a atividade 01 para execução. |
| `labctl conferir 01` | Executar a conferência dos requisitos da atividade 01. |
| `labctl dicas 01` | Exibir dicas relacionadas à atividade 01. |
| `labctl pontuacao` | Consultar a pontuação do participante. |
| `labctl historico` | Consultar o histórico de atividades. |
| `labctl recuperar 01` | Restaurar o estado inicial da atividade 01, conforme as regras de recuperação. |

Ao iniciar uma atividade, o participante estará temporariamente na conta correspondente (por exemplo, \`atividade01\`). Os comandos de gerenciamento, como \`conferir\`, \`dicas\` e \`recuperar\`, serão executados a partir da conta neutra \`aluno\`, depois de sair da sessão da atividade com \`exit\`. A conta \`atividadeNN\` não terá privilégios de root nem acesso às demais áreas.\n\n## 4. Comandos administrativos

Os comandos administrativos serão destinados ao professor ou ao responsável pela manutenção do laboratório. Os exemplos desta seção representam a interface lógica; quando uma operação exigir privilégios, o próprio `labctl` deverá encaminhá-la ao componente restrito `labctl-root`, conforme ADM-003. O usuário não deverá receber permissão geral de `sudo` nem executar diretamente scripts internos como root.

| Comando definido | Finalidade |
|---|---|
| `labctl professor recuperar-tudo` | Recuperar todas as atividades do laboratório. |
| `labctl admin criar-atividade 01` | Criar a estrutura de uma nova atividade. |
| `labctl admin preparar-atividade 01` | Preparar os arquivos e recursos necessários à atividade. |
| `labctl admin conferir-atividade 01` | Conferir a configuração da atividade. |
| `labctl admin listar-atividades` | Listar as atividades cadastradas para administração. |

As operações que exigirem privilégios administrativos deverão respeitar o modelo de permissões do Linux e solicitar elevação com `sudo` somente quando necessário.

## 5. Atualização do laboratório

A atualização continuará utilizando o verbo `atualizar`, por ser uma palavra já natural em português.

| Comando definido | Finalidade |
|---|---|
| `labctl atualizar` | Consultar e aplicar uma atualização, solicitando elevação restrita internamente quando necessário. |
| `labctl atualizar --conferir` | Verificar se existe uma atualização disponível, sem aplicá-la e sem solicitar elevação. |

A opção `--conferir` substitui a opção anteriormente planejada `--verificar`.

## 6. Correspondência com os nomes anteriores

Esta tabela registra a mudança para evitar divergências entre documentos e futuras implementações.

| Nome anterior | Nome definido |
|---|---|
| `labctl status` | `labctl situacao` |
| `labctl usuarios` | `labctl participantes` |
| `labctl verificar 01` | `labctl conferir 01` |
| `labctl restaurar 01` | `labctl recuperar 01` |
| `labctl professor restaurar-tudo` | `labctl professor recuperar-tudo` |
| `labctl admin verificar-atividade 01` | `labctl admin conferir-atividade 01` |
| `labctl atualizar --verificar` | `labctl atualizar --conferir` |

Os demais nomes apresentados neste documento foram mantidos por já serem claros e naturais em português.

## 7. Regras para novos comandos

Ao criar novos comandos para o `labctl`, seguir estas regras:

1. Priorizar palavras em português.
2. Utilizar nomes curtos, objetivos e fáceis de memorizar.
3. Manter o mesmo verbo para operações equivalentes em diferentes áreas da ferramenta.
4. Utilizar hífen para separar palavras em comandos compostos, como `recuperar-tudo`.
5. Não traduzir comandos nativos do Linux.
6. Documentar cada novo comando com sua finalidade, argumentos necessários, permissões exigidas e exemplos de uso.
7. Evitar criar sinônimos diferentes para a mesma operação.

## 8. Comportamento e segurança

A nomenclatura não substitui a definição de segurança de cada funcionalidade. Durante a implementação:

- `recuperar` deverá informar claramente o que será restaurado e quais dados poderão ser afetados.
- `recuperar-tudo` deverá exigir autorização administrativa e confirmação antes de executar uma operação que possa apagar ou substituir dados.
- `conferir` deverá avaliar a atividade sem alterar indevidamente os arquivos do participante.
- `atualizar` deverá preservar os arquivos pessoais, resultados e histórico dos estudantes.
- Os comandos deverão validar argumentos, caminhos e permissões antes de executar operações.
- A elevação de privilégios deverá ocorrer internamente por meio do `labctl-root` e da regra restrita de sudoers descrita no ADM-003. Não documentar `sudo labctl` como procedimento normal para o participante.
- Mensagens de ajuda e erro deverão ser apresentadas em português.

## 9. Estado de implementação

Este documento estabelece o padrão de nomes a ser seguido no desenvolvimento. Enquanto o `labctl` não estiver implementado, os exemplos representam a interface planejada, não comandos já disponíveis no sistema.

Quando a ferramenta for desenvolvida, sua ajuda interna, os testes, os scripts e os demais documentos deverão utilizar exatamente os nomes definidos aqui.

---

**Padrão do projeto:** manter `labctl` e utilizar subcomandos em português, sem modificar os comandos tradicionais do Linux.
