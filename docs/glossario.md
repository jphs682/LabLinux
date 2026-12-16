# Glossário

Termos utilizados na documentação do LabLinux.

| Termo | Definição |
|---|---|
| **Nível** | Agrupamento pedagógico de atividades por tema e dificuldade. |
| **Atividade** | Unidade de trabalho do participante, com objetivo, instruções, requisitos de conferência e, futuramente, pontuação. |
| **Cenário** | Instância concreta de uma atividade, com arquivos, diretórios, nomes e conteúdos determinados. |
| **Modelo original** | Conjunto oficial de arquivos de um cenário, mantido protegido em `/opt/lab/modelos/NN/`. |
| **Área de trabalho** | Diretório individual em que o participante executa a atividade, no padrão `/home/alunoNN/`. |
| **Gerador** | Script responsável por preparar ou recriar uma área de trabalho a partir de um modelo. |
| **Verificador** | Script que avalia o estado final dos arquivos e diretórios, sem depender do histórico de comandos. |
| **Semente** | Valor usado para determinar uma variante reproduzível de um cenário. |
| **labctl** | Ferramenta de linha de comando em Bash. O nome é mantido e seus subcomandos próprios seguem o DOC-001. |
| **Conferir** | Ação do `labctl` que verifica os requisitos de uma atividade. |
| **Recuperar** | Ação do `labctl` que recria o estado inicial de uma atividade, conforme as regras de segurança. |
| **VM oficial** | Máquina virtual preparada e validada pelo responsável pelo projeto antes da distribuição. |
| **Professor** | Responsável pela administração do laboratório e manutenção das atividades. |
| **Participante** | Pessoa que utiliza uma cópia do laboratório para executar as atividades. |
| **ACL** | Lista de controle de acesso que permite definir permissões adicionais para usuários e grupos. |
| **OVA** | Formato de pacote utilizado pelo VirtualBox para exportar e distribuir uma máquina virtual. |

## Documentos de referência

- [ADM-001 — Criação e gerenciamento de atividades](ADM-001.md)
- [ADM-002 — Preparação, clonagem e distribuição da VM oficial](ADM-002.md)
- [ADM-003 — Plano de arquitetura e implementação](ADM-003.md)
- [DOC-001 — Interface de comandos do labctl](COMANDOS-LABCTL.md)

As decisões arquiteturais formais serão registradas em arquivos próprios no diretório [adr/](adr/). Não são atribuídos identificadores de ADR a decisões que ainda não tenham sido registradas.
