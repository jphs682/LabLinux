# Modelos de cenários

Este diretório contém os modelos originais versionados do LabLinux. O primeiro modelo, `01/`, é o protótipo inicial da M2.

## Cenário 01

Arquivos:
- `cenario.conf`: identificação, nível, tipo, descrição e enunciado.
- `criar.sh`: gera o estado inicial no diretório de trabalho atual.
- `verificar.sh`: marcador temporário; o verificador real será desenvolvido na M4.
- `dicas.txt`: dicas progressivas para o participante.

O script `criar.sh` não apaga arquivos e não escolhe o diretório de destino. Ele deve ser chamado pelo futuro gerador da M3 depois que este preparar uma área de trabalho vazia.

Os arquivos com extensão `.jpg` e `.pdf` gerados neste protótipo são arquivos didáticos simulados com conteúdo textual determinístico; não são imagens nem documentos PDF válidos.

## Instalação prevista na VM

O modelo deverá ser copiado para `/opt/lab/modelos/01/`, com diretórios e arquivos pertencentes a `root` e permissões de acesso restritas (modo 750 para diretórios e scripts conforme a política definida no ADM-003). A cópia no GitHub é o código-fonte; ela não aplica permissões no sistema Ubuntu.

A área de trabalho `/home/aluno01/` será preparada separadamente. A criação dessa área, a aplicação de proprietário e ACL e a restauração repetível fazem parte da configuração da VM e do gerador, não são executadas pelo repositório remoto.
