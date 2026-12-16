# Teste manual — situação do protótipo

Este documento registra o procedimento de conferência do protótipo legado da atividade 01 e separa esse código da arquitetura-alvo descrita no ADM-003.

> **Atenção:** o fluxo legado em `comandos/labctl`, `atividades/01-primeiros-passos/` e `verificadores/01.sh` ainda utiliza os nomes antigos `status`, `verificar` e `restaurar`. Esses nomes não são o padrão final. O DOC-001 define `situacao`, `conferir` e `recuperar`. Não confunda o protótipo legado com o modelo novo em `modelos/01/`.

## 1. Pré-requisitos

- Distribuição Linux com Bash.
- Git instalado.
- Conta de usuário comum.
- Não executar os testes como `root`.

## 2. Obter o repositório

```bash
git clone https://github.com/jphs682/LabLinux.git
cd LabLinux
```

Não é necessário trocar para uma branch de funcionalidade: este procedimento usa a branch principal do repositório.

## 3. Conferir sintaxe dos scripts do modelo novo

```bash
bash -n modelos/01/criar.sh
bash -n modelos/01/verificar.sh
```

O comando `bash -n` verifica a sintaxe, mas não comprova o funcionamento completo do cenário.

O arquivo `modelos/01/criar.sh` cria diretórios e arquivos no diretório atual. Para evitar misturar arquivos do projeto, faça qualquer execução funcional somente em um diretório temporário e descartável, depois de revisar o conteúdo do script.

O arquivo `modelos/01/verificar.sh` é apenas um marcador temporário e retorna código 2 até a implementação da M4.

## 4. Situação do protótipo legado

O código em `comandos/labctl` ainda implementa uma atividade diferente, localizada em `atividades/01-primeiros-passos/`, e utiliza os subcomandos antigos. Esse fluxo deve ser considerado legado e não representa a arquitetura final definida no ADM-003 e no DOC-001.

Não considerar o protótipo validado em Ubuntu Server nem afirmar que as contas, ACL, permissões protegidas ou preparação da VM estejam implementadas sem executar os testes correspondentes.

## 5. Critérios para a validação futura

Quando M3 e M4 estiverem implementadas, a validação do cenário 01 deverá conferir:

- [ ] O gerador aceita somente os identificadores previstos (01 a 20).
- [ ] A geração repetida produz o mesmo estado para a mesma semente.
- [ ] A área de trabalho é separada do modelo original.
- [ ] O participante não consegue ler nem alterar o modelo original.
- [ ] O verificador falha no estado inicial e aprova o estado resolvido.
- [ ] A recuperação atua somente na área autorizada.
- [ ] Os testes automatizados passam.
- [ ] O fluxo foi testado em uma VM Ubuntu Server 24.04 LTS.

## 6. Limitações conhecidas

- O gerador M3 ainda não foi implementado.
- O verificador completo M4 ainda não foi implementado.
- O modelo do cenário 01 possui arquivos `.jpg` e `.pdf` simulados com conteúdo textual; não são imagens nem PDFs válidos.
- A instalação protegida em `/opt/lab/`, as contas individuais, ACL e sudoers ainda dependem das etapas correspondentes.
- O teste de sintaxe não substitui testes funcionais em uma VM.
