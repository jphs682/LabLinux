# Teste manual — Atividade 01

## Pré-requisitos
- Ubuntu Server ou distribuição Linux com Bash.
- Git instalado para obter o repositório.
- Usuário comum, sem necessidade de privilégios administrativos.

## Preparar o código
\`\`\`bash
git clone https://github.com/jphs682/linux-learning-lab.git
cd linux-learning-lab
git switch feature/atividade-01
\`\`\`

## Fluxo esperado
1. \`bash comandos/labctl versao\` deve exibir a versão.
2. \`bash comandos/labctl status\` deve informar que a atividade ainda não foi iniciada.
3. \`bash comandos/labctl iniciar 01\` deve criar a área de trabalho.
4. \`bash comandos/labctl verificar 01\` deve indicar os cinco requisitos como pendentes.
5. O estudante deve criar a estrutura descrita em \`atividades/01-primeiros-passos/README.md\`.
6. \`bash comandos/labctl verificar 01\` deve indicar 5/5 requisitos atendidos.
7. \`bash comandos/labctl restaurar 01\` deve pedir confirmação.
8. Após confirmar, \`bash comandos/labctl status\` deve informar que a atividade não foi iniciada.

## Limitações desta versão
- O comando é executado com \`bash comandos/labctl\`; ainda não há instalação global como \`labctl\`.
- O verificador analisa a estrutura final, não registra os comandos usados.
- O estado fica no diretório pessoal do usuário.
- Ainda não há contas de professor/aluno, pontuação persistente, relatórios ou snapshots de VM.
- Os testes são manuais nesta etapa; automação será adicionada depois.
