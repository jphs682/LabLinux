# Decisões de arquitetura (ADRs)

Este diretório reúne os registros formais das decisões de arquitetura do LabLinux.

## Como utilizar

Cada decisão deverá ser registrada em um arquivo próprio, com identificador sequencial e título descritivo. O registro deve apresentar contexto, decisão, consequências e estado. Uma decisão aceita só deve ser substituída por outra ADR que explique o motivo da mudança.

## Índice

| Identificador | Assunto | Estado |
|---|---|---|
| [ADR-001](ADR-001-servidor-no-computador-do-professor.md) | Servidor central hospedado no computador do professor, com VMs independentes dos alunos | **Aceita** |

As diretrizes técnicas gerais e o plano de implementação permanecem nos documentos ADM-001, ADM-002 e ADM-003. As ADRs registram decisões específicas e seus motivos.

## Documentos relacionados

- [ADM-001 — Criação e gerenciamento de atividades](../ADM-001.md)
- [ADM-002 — Preparação, clonagem e distribuição da VM oficial](../ADM-002.md)
- [ADM-003 — Plano de arquitetura e implementação](../ADM-003.md)
- [DOC-001 — Interface de comandos do labctl](../COMANDOS-LABCTL.md)
