# 🐧 LabLinux

**Laboratório virtual para aprendizagem prática de comandos e administração básica do Linux.**

O LabLinux é um projeto educacional que tem como objetivo proporcionar um ambiente controlado e interativo para o ensino e a prática de comandos Linux através do terminal.

Desenvolvido utilizando Ubuntu Server e Oracle VirtualBox, o laboratório disponibiliza cenários de aprendizagem com arquivos, diretórios e atividades práticas que permitem aos alunos desenvolver habilidades de navegação, criação, organização e gerenciamento de arquivos no sistema operacional Linux.

O ambiente foi projetado para ser reutilizável, automatizado, seguro e facilmente distribuído por meio de máquinas virtuais independentes.

---

## 🎯 Objetivos

- Ensinar comandos Linux por meio de desafios práticos.
- Desenvolver habilidades de gerenciamento de arquivos e diretórios.
- Introduzir usuários, grupos e permissões.
- Automatizar a preparação, verificação e recuperação das atividades.
- Permitir futuramente o acompanhamento individual dos estudantes.

## ⚙️ Tecnologias previstas

| Tecnologia | Finalidade |
|---|---|
| Ubuntu Server 24.04 LTS | Sistema operacional-alvo |
| Oracle VirtualBox | Virtualização planejada |
| Bash | Scripts e ferramenta de controle |
| Git e GitHub | Controle de versão |
| ShellCheck | Análise estática dos scripts |

## 🖥️ Modelo de laboratório planejado

Cada participante deverá receber uma cópia independente da máquina virtual. O modelo prevê uma conta neutra \`aluno\`, uma conta administrativa \`professor\` e cenários didáticos próprios. A criação e o isolamento dessas contas ainda não estão implementados.

## 📚 Conteúdo didático

| Nível | Conteúdo |
|---|---|
| 01 | Navegação, listagem, criação de diretórios e arquivos e cópia |
| 02 | Criação e edição de arquivos |
| 03 | Movimentação, cópia e remoção |
| 04 | Localização e organização |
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

A atividade 01 é o primeiro módulo funcional do projeto. Ela pratica \`pwd\`, \`ls\`, \`mkdir\`, \`touch\` e \`cp\`.

### Requisitos

- Linux com Bash.
- Git instalado.
- Conta de usuário comum; não é necessário executar como root.

### Executar

Clone o repositório e entre na pasta:

```bash
labctl recuperar 01
labctl professor recuperar-tudo
```

Prepare a área de trabalho:

\`\`\`bash
bash comandos/labctl iniciar 01
\`\`\`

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

\`\`\`bash
bash comandos/labctl ajuda
bash comandos/labctl versao
bash comandos/labctl status
bash comandos/labctl iniciar 01
bash comandos/labctl verificar 01
bash comandos/labctl dicas 01
bash comandos/labctl restaurar 01
\`\`\`

**Versão atual:** planejamento inicial (v0.1.0).

O projeto está em implementação incremental. A documentação inicial foi organizada e o modelo-base do cenário 01 está em preparação; a configuração operacional da VM e os verificadores ainda não foram concluídos.

- Os comandos são executados como usuário comum; não use \`sudo\` para realizar a atividade.
- A área de trabalho é criada com permissão restrita ao usuário.
- O comando de restauração verifica um marcador próprio antes de remover a área de trabalho e pede confirmação.
- O verificador avalia a estrutura final, não registra os comandos digitados nem a ordem de execução.
- Esta etapa ainda não cria usuários Linux, não configura ACL, não implementa relatórios e não prepara a VM.

## 🧪 Testes

Consulte [Procedimento de teste manual da atividade 01](docs/teste-atividade-01.md).

## 🗺️ Próximas etapas

- [x] Criar a primeira atividade prática e seu verificador básico.
- [x] Criar a primeira versão do comando \`labctl\`.
- [ ] Testar a atividade em Ubuntu Server 24.04 LTS.
- [ ] Adicionar testes automatizados e análise ShellCheck.
- [ ] Implementar instalação e configuração da VM.
- [ ] Criar contas e isolamento dos cenários.
- [ ] Implementar acompanhamento, histórico e relatórios.
- [ ] Preparar snapshots e distribuição das cópias da VM.

## 🎓 Finalidade educacional

Projeto de apoio ao ensino de Sistemas Operacionais, com foco na prática de Linux e na administração básica do sistema.

---

**LabLinux** — Aprender Linux praticando.
