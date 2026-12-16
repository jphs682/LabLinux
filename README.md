# 🐧 LabLinux

**Laboratório virtual para aprendizagem prática de comandos e administração básica do Linux.**

O LabLinux é um projeto educacional que tem como objetivo proporcionar um ambiente controlado e interativo para o ensino e a prática de comandos Linux através do terminal.

Desenvolvido utilizando Ubuntu Server e Oracle VirtualBox, o laboratório disponibiliza cenários de aprendizagem com arquivos, diretórios e atividades práticas que permitem aos alunos desenvolver habilidades de navegação, criação, organização e gerenciamento de arquivos no sistema operacional Linux.

O ambiente foi projetado para ser reutilizável, automatizado, seguro e facilmente distribuído por meio de máquinas virtuais independentes.

---

## 🎯 Objetivos

- Proporcionar experiência prática com o terminal Linux.
- Ensinar comandos básicos e intermediários.
- Desenvolver habilidades de gerenciamento de arquivos e diretórios.
- Introduzir conceitos de usuários, grupos e permissões.
- Estimular a resolução de problemas por meio de atividades práticas.
- Automatizar a preparação e recuperação do ambiente.
- Permitir o acompanhamento individual do desempenho dos alunos.

## ⚙️ Tecnologias utilizadas

| Tecnologia | Finalidade |
|---|---|
| Ubuntu Server 24.04 LTS | Sistema operacional |
| Oracle VirtualBox | Virtualização |
| Bash | Desenvolvimento dos scripts |
| Git | Controle de versão |
| GitHub | Hospedagem do projeto |
| Linux Permissions | Controle de acesso |
| ACL | Gerenciamento avançado de permissões |
| ShellCheck | Análise dos scripts |

## 🖥️ Arquitetura do laboratório

Cada participante receberá uma cópia independente da máquina virtual, contendo os mesmos cenários e atividades.

O ambiente contará com três categorias de usuários:

- **professor:** conta administrativa responsável pelo gerenciamento do laboratório.
- **aluno:** conta neutra utilizada pelos participantes para executar as atividades.
- **aluno01 até aluno20:** contas que representam os cenários de aprendizagem e possuem estruturas próprias de arquivos e diretórios.

Os participantes não utilizarão diretamente as contas dos cenários. As atividades serão realizadas a partir da conta neutra, com acesso controlado aos diretórios correspondentes.

## 📚 Conteúdo didático

As atividades serão organizadas em níveis progressivos.

| Nível | Conteúdo |
|---|---|
| 01 | Navegação e listagem de arquivos |
| 02 | Criação de arquivos e diretórios |
| 03 | Movimentação, cópia e remoção |
| 04 | Localização e organização de arquivos |
| 05 | Usuários, grupos e permissões |

### Principais comandos trabalhados

```bash
pwd
ls
cd
mkdir
touch
mv
cp
rm
rmdir
cat
find
whoami
chmod
chown
```

## 🛠️ Comando personalizado: labctl

O projeto contará com uma ferramenta própria de gerenciamento chamada `labctl`, desenvolvida em Bash.

Ela permitirá executar operações do laboratório diretamente pelo terminal.

Exemplos de comandos planejados:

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

Também serão disponibilizados comandos administrativos exclusivos para o professor.

### Padrão de comandos do laboratório

Os subcomandos próprios do `labctl` utilizam nomes em português. O nome `labctl` é mantido, assim como todos os comandos tradicionais do Linux (`ls`, `cd`, `mkdir`, `cp`, `rm` etc.). A lista oficial, as finalidades e as regras de nomenclatura estão em [DOC-001 — Interface de comandos do labctl](docs/COMANDOS-LABCTL.md).

## 🔐 Segurança

A segurança será uma das características fundamentais do projeto.

Serão implementados:

- Separação entre usuários administrativos e participantes.
- Controle de acesso por permissões Linux.
- Proteção dos arquivos originais das atividades.
- Proteção dos scripts e configurações administrativas.
- Separação entre arquivos de trabalho e resultados.
- Restrição de privilégios administrativos.
- Registro controlado das atividades.
- Mecanismos de recuperação do ambiente.

## 📊 Acompanhamento das atividades

O laboratório contará com verificadores automatizados capazes de avaliar os resultados obtidos pelos alunos.

Funcionalidades planejadas:

- Verificação automática das atividades.
- Sistema de pontuação.
- Dicas progressivas.
- Histórico de atividades.
- Relatórios individuais.
- Relatório geral para o professor.
- Distribuição aleatória de cenários.

## ♻️ Recuperação do ambiente

O projeto terá mecanismos para restaurar atividades individuais ou todo o laboratório.

Exemplos:

```bash
labctl recuperar 01
labctl professor recuperar-tudo
```

Também serão utilizados snapshots e backups da máquina virtual para facilitar a recuperação de situações inesperadas.

## 📁 Estrutura do projeto

Estrutura proposta para o repositório, a ser implementada progressivamente:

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
├── bin/                 # labctl e labctl-root (previstos)
├── scripts/             # automações (previstas)
├── modelos/
│   ├── README.md
│   └── 01/              # modelo inicial do cenário 01 (M2)
├── config/              # configurações (previstas)
├── testes/              # testes automatizados (previstos)
└── .github/
    └── workflows/       # integração contínua (prevista)
```

O modelo-base do cenário 01 já está versionado em `modelos/01/`. A instalação protegida em `/opt/lab/modelos/01/` e a preparação da área de trabalho na VM ainda dependem da configuração do Ubuntu e das próximas etapas. Os demais diretórios de implementação serão criados conforme o desenvolvimento avançar.

## 📖 Documentação

- [Glossário](docs/glossario.md)
- [DOC-001 — Interface de comandos do labctl](docs/COMANDOS-LABCTL.md)
- [Índice das decisões de arquitetura (ADRs)](docs/adr/README.md)
- [ADM-001 — Criação e gerenciamento de atividades](docs/ADM-001.md)
- [ADM-002 — Preparação, clonagem e distribuição da VM oficial](docs/ADM-002.md)
- [ADM-003 — Mudanças de arquitetura do LabLinux](docs/ADM-003.md)

## 🚧 Estado do projeto

**Versão atual:** planejamento inicial (v0.1.0).

O projeto está em implementação incremental. A documentação inicial foi organizada e o modelo-base do cenário 01 está em preparação; a configuração operacional da VM e os verificadores ainda não foram concluídos.

### Funcionalidades previstas

- [ ] Preparação da máquina virtual Ubuntu Server.
- [ ] Criação dos usuários principais.
- [ ] Criação dos 20 cenários de aprendizagem.
- [ ] Configuração das permissões.
- [ ] Desenvolvimento do comando `labctl`.
- [ ] Criação das atividades práticas.
- [ ] Desenvolvimento dos verificadores.
- [ ] Implementação do sistema de pontuação.
- [ ] Implementação do histórico e relatórios.
- [ ] Desenvolvimento dos scripts de recuperação.
- [ ] Testes automatizados.
- [ ] Preparação da máquina virtual para distribuição.

## 🚀 Desenvolvimento

O desenvolvimento será realizado de maneira incremental, priorizando a organização, a segurança, a documentação e a possibilidade de reconstruir o ambiente a partir do código-fonte.

O Git será utilizado para controlar as alterações e manter o histórico de evolução do projeto.

## 🎓 Finalidade educacional

Este projeto foi concebido como uma ferramenta de apoio ao ensino de Sistemas Operacionais, com foco na utilização prática do Linux e no desenvolvimento de habilidades relacionadas à administração básica do sistema.

---

**LabLinux** — Aprender Linux praticando.
