# Atividade 01 — Primeiros passos no Linux

## Objetivo
Praticar navegação, listagem, criação de diretórios e arquivos e cópia de arquivos pelo terminal.

## Preparação
Na raiz do repositório, execute:

\`\`\`bash
bash comandos/labctl iniciar 01
\`\`\`

A área de trabalho será criada em \`~/linux-learning-lab/atividade-01\`. Entre nela:

\`\`\`bash
cd ~/linux-learning-lab/atividade-01
pwd
ls -la
\`\`\`

## Desafio
Sem usar uma interface gráfica, construa esta estrutura:

\`\`\`text
atividade-01/
└── projeto/
    ├── README.md
    ├── anotacoes.txt
    └── backup/
        └── README.md
\`\`\`

Requisitos:
1. Criar o diretório \`projeto\`.
2. Criar os arquivos vazios \`README.md\` e \`anotacoes.txt\` dentro de \`projeto\`.
3. Criar o diretório \`backup\` dentro de \`projeto\`.
4. Copiar \`README.md\` para dentro de \`backup\`.

## Comandos que podem ajudar
- \`pwd\` — mostra o diretório atual.
- \`ls\` — lista arquivos e diretórios.
- \`mkdir\` — cria diretórios.
- \`touch\` — cria arquivos vazios.
- \`cp\` — copia arquivos.

Tente resolver consultando primeiro a finalidade dos comandos. Se necessário, peça dicas:

\`\`\`bash
bash comandos/labctl dicas 01
\`\`\`

## Verificação
Volte à raiz do repositório e execute:

\`\`\`bash
bash comandos/labctl verificar 01
\`\`\`

O verificador confere a estrutura final. Ele não avalia quais comandos foram digitados nem a ordem em que foram executados.

## Recomeçar
Para apagar somente a área gerenciada desta atividade e começar novamente:

\`\`\`bash
bash comandos/labctl restaurar 01
\`\`\`

A restauração pede confirmação antes de remover os arquivos.
