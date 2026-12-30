<p align="center">
  <img src="assets/jp-cybertech-header.svg" alt="LabLinux — identidade visual Cyber Tech" width="100%">
</p>

# LabLinux

**Laboratório virtual para aprendizagem prática de comandos e administração básica do Linux.**

O LabLinux é um projeto educacional que oferece um ambiente controlado para aprender e praticar comandos Linux pelo terminal. O foco é desenvolver habilidades de navegação, criação, organização e gerenciamento de arquivos, além de introduzir usuários, grupos e permissões.

O ambiente-alvo utiliza Ubuntu Server 24.04 LTS e Oracle VirtualBox. A automação é desenvolvida em Bash e o código-fonte é mantido no GitHub.

## Objetivos

- Ensinar comandos Linux por meio de desafios práticos.
- Desenvolver habilidades de gerenciamento de arquivos e diretórios.
- Introduzir usuários, grupos e permissões.
- Automatizar a preparação, conferência e recuperação das atividades.
- Permitir acompanhamento individual dos participantes em etapas futuras.

## Tecnologias

| Tecnologia | Finalidade |
|---|---|
| Ubuntu Server 24.04 LTS | Sistema operacional-alvo |
| Oracle VirtualBox | Virtualização |
| Bash | Scripts e ferramenta de controle |
| Git e GitHub | Controle de versão |
| ShellCheck | Análise estática dos scripts |
| BATS | Testes automatizados planejados |

## Arquitetura planejada

A arquitetura técnica está especificada no [ADM-003](docs/ADM-003.md), e as decisões formais estão registradas em [docs/adr](docs/adr/README.md).

A implantação inicial planejada utiliza o **computador do professor como servidor central**: nele ficarão a dashboard web, a API e o banco de dados. O professor acessará a dashboard pelo navegador. Cada computador de aluno executará sua própria VM Ubuntu Server 24.04 LTS no VirtualBox, com os cenários e verificadores executados localmente.

As VMs consultarão o servidor central pela rede local (LAN) para verificar quais atividades estão liberadas e enviar resultados. O funcionamento durante as aulas não exige internet, mas exige conectividade entre os computadores na rede local. O computador do professor deverá permanecer ligado durante o uso do controle central.

A arquitetura deverá permitir que o serviço central seja transferido futuramente para uma máquina dedicada ou infraestrutura maior. FastAPI e PostgreSQL são tecnologias em avaliação, ainda não decisões finais. Essa arquitetura é planejada e ainda não está implementada ou validada em uma rede real.

Na VM, os componentes oficiais ficarão em `/opt/lab/`, os modelos originais em `/opt/lab/modelos/`, os ambientes de atividade em `/home/atividadeNN/` e os dados administrativos locais em `/var/lib/lab/`.

O participante entra na VM pela conta neutra `aluno`. Cada atividade possui uma conta Linux própria (`atividade01` a `atividade20`), acessada temporariamente por meio do `labctl`. A conta `professor` é destinada à administração local. A criação das contas, a instalação protegida, as permissões e a troca controlada de sessão ainda dependem da preparação e validação da VM.

## Conteúdo didático previsto

| Nível | Conteúdo |
|---|---|
| 01 | Navegação, listagem, criação de diretórios e arquivos e cópia |
| 02 | Criação e edição de arquivos |
| 03 | Movimentação, cópia e remoção |
| 04 | Localização e organização |
| 05 | Usuários, grupos e permissões |
| 06 | Operações com disco por arquivo-imagem (fase 2) |

Comandos Linux trabalhados incluem `pwd`, `ls`, `cd`, `mkdir`, `touch`, `mv`, `cp`, `rm`, `rmdir`, `cat`, `find`, `whoami`, `chmod` e `chown`. Esses comandos tradicionais não serão traduzidos.

## Ferramenta própria: labctl

O projeto utiliza a ferramenta de linha de comando `labctl`. Seu nome será mantido e seus subcomandos próprios seguem a nomenclatura em português definida no [DOC-001 — Interface de comandos do labctl](docs/COMANDOS-LABCTL.md).

Exemplos da interface planejada:

```bash
labctl ajuda
labctl situacao
labctl versao
labctl participantes
labctl atividades
labctl iniciar 01
labctl conferir 01
labctl dicas 01
labctl pontuacao
labctl historico
labctl recuperar 01
```

A lista é a interface-alvo documentada. Nem todos os comandos estão implementados nesta versão. O código legado em `comandos/labctl` ainda utiliza nomes anteriores e será alinhado durante a implementação; não deve ser confundido com a interface final.

## Segurança

A arquitetura prevê:

- Separação entre arquivos oficiais e áreas de trabalho.
- Proteção dos modelos originais e verificadores.
- Controle de acesso por permissões Linux e ACL.
- Restrição de privilégios administrativos.
- Validação de argumentos e caminhos.
- Registro controlado de pontuação e histórico.
- Mecanismos seguros de recuperação.
- Autenticação da dashboard, da API e das instalações de VM na futura integração central.

## Estado atual do projeto

O projeto está em implementação incremental. A documentação foi reorganizada e o modelo-base do cenário 01 está versionado em `modelos/01/`, com `cenario.conf`, `criar.sh`, `verificar.sh` (marcador temporário da M4) e `dicas.txt`.

O script de criação do cenário gera arquivos e diretórios no diretório de trabalho atual; ele não prepara sozinho a área do participante. O gerador previsto em M3 ainda deverá validar o cenário, preparar o diretório `/home/atividadeNN/` e aplicar as permissões. O verificador completo será desenvolvido em M4.

**Ainda não foi declarado como concluído:** teste funcional em Ubuntu Server, instalação em `/opt/lab/`, criação das contas, configuração de ACL, verificação automatizada, pontuação persistente, preparação integral da VM, servidor central, dashboard e comunicação em rede.

## Estrutura-alvo do repositório

```text
LabLinux/
├── README.md
├── LICENSE
├── docs/
│   ├── adr/
│   ├── ADM-001.md
│   ├── ADM-002.md
│   ├── ADM-003.md
│   ├── COMANDOS-LABCTL.md
│   └── glossario.md
├── bin/          labctl e labctl-root
├── scripts/      preparação da VM, gerador e funções comuns
├── modelos/      cenários 01 a 20
├── config/       configurações do laboratório
├── testes/       testes BATS
└── .github/workflows/ci.yml
```

A estrutura é o destino definido no ADM-003 e será criada progressivamente. Os diretórios antigos só deverão ser retirados depois que suas funções e referências forem migradas.

## Documentação

- [ADM-001 — Criação e gerenciamento de atividades](docs/ADM-001.md)
- [ADM-002 — Preparação, clonagem e distribuição da VM oficial](docs/ADM-002.md)
- [ADM-003 — Plano de arquitetura e implementação](docs/ADM-003.md)
- [ADR-001 — Servidor central no computador do professor](docs/adr/ADR-001-servidor-no-computador-do-professor.md)
- [Índice das decisões de arquitetura (ADRs)](docs/adr/README.md)
- [DOC-001 — Interface de comandos do labctl](docs/COMANDOS-LABCTL.md)
- [Glossário](docs/glossario.md)
- [Modelos de cenários](modelos/README.md)
- [Teste manual do protótipo legado da atividade 01](docs/teste-atividade-01.md)

## Planejamento de implementação

O plano oficial está detalhado no ADM-003:

| Etapa | Entrega | Estado |
|---|---|---|
| M1 | Corrigir documentação e estrutura | Concluída |
| M2 | Modelo original e área de trabalho | Modelo-base 01 versionado; validação na VM pendente |
| M3 | Gerador repetível de cenários | Pendente |
| M4 | Verificadores | Pendente |
| M5 | Segurança, permissões e validação | Pendente |
| M6 | Cenários diferentes por participante | Pendente |
| M7 | ShellCheck, BATS e integração contínua | Pendente |
| M8 | Preparação automatizada da VM | Pendente |
| M9 | Cenário de disco com arquivo-imagem | Fase 2 |
| M10 | Serviço central, API e dashboard do professor | Planejado |

**LabLinux — Aprender Linux praticando.**
