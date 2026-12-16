# Modelos de cenários

Este diretório contém os modelos originais versionados do LabLinux. O primeiro modelo, `01/`, é o protótipo inicial da M2.

## Cenário 01

A especificação pedagógica completa está em [docs/CENARIO-01.md](../docs/CENARIO-01.md).

Arquivos:
- `cenario.conf`: identificação, nível, tipo, descrição e enunciado resumido.
- `criar.sh`: gera o estado inicial no diretório de trabalho atual.
- `verificar.sh`: marcador temporário; o verificador real será desenvolvido na M4.
- `dicas.txt`: dicas progressivas para o participante.

O script `criar.sh` ainda deverá ser revisado para que o estado inicial e a tarefa correspondam integralmente à especificação do cenário 01. Ele não apaga arquivos nem escolhe o diretório de destino; o futuro gerador da M3 será responsável por preparar uma área segura antes de chamá-lo.

Os arquivos com extensão `.jpg` e `.pdf` gerados neste protótipo são arquivos didáticos simulados com conteúdo textual determinístico; não são imagens nem documentos PDF válidos.

## Instalação prevista na VM

O modelo deverá ser copiado para `/opt/lab/modelos/01/`, com diretórios e arquivos pertencentes a `root` e permissões restritas conforme o ADM-003. A cópia no GitHub é o código-fonte; ela não aplica permissões no sistema Ubuntu.

A área de trabalho será `/home/atividade01/`, pertencente à conta `atividade01`. O participante entra na VM como `aluno` e acessa esse ambiente por meio de `labctl iniciar 01`. Depois de sair da sessão da atividade com `exit`, poderá executar os comandos de gerenciamento a partir da conta neutra.

A criação das contas, a preparação do diretório e a restauração repetível fazem parte da configuração da VM e do gerador, não são executadas pelo repositório remoto. Nenhum desses procedimentos deve ser considerado testado até a validação em uma VM Ubuntu.
