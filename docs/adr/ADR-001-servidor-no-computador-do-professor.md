# ADR-001 — Servidor central hospedado no computador do professor

- **Estado:** Aceita
- **Data:** 29/12/2026
- **Projeto:** LabLinux

## Contexto

O LabLinux deverá permitir que um professor administre atividades de uma turma distribuída por vários computadores. Cada computador de aluno executará sua própria máquina virtual Ubuntu Server, com o ambiente de prática e os comandos locais do `labctl`.

É necessário escolher onde ficará o serviço central responsável pela dashboard, autenticação, estado de liberação das atividades e recebimento dos resultados. O projeto também precisa permitir que o professor leve o laboratório para outra sala ou local e, futuramente, amplie a infraestrutura sem refazer a aplicação.

## Decisão

Adotar inicialmente a **Opção B: hospedar o servidor central no próprio computador do professor**.

Esse computador executará os serviços centrais do LabLinux e disponibilizará a dashboard pelo navegador. Os computadores dos alunos manterão VMs independentes com Ubuntu Server. Cada VM executará localmente os cenários e verificadores, consultando o servidor central para validar permissões de início e sincronizar informações de progresso.

A comunicação ocorrerá pela rede local (LAN). **A conexão com a internet não será requisito para o funcionamento normal das aulas**, desde que o computador do professor e os computadores dos alunos estejam conectados à mesma rede local e consigam se comunicar.

A primeira integração entre as VMs e o servidor utilizará uma API HTTP baseada em requisições independentes (modelo REST). As VMs poderão consultar periodicamente o estado das liberações e enviar eventos/resultados. Atualização em tempo real por WebSocket poderá ser avaliada posteriormente, mas não é requisito inicial.

O servidor central não executará os cenários dos alunos. A execução e os arquivos de trabalho permanecerão dentro da VM correspondente a cada aluno.

## Topologia lógica prevista

```text
Computador do professor
  - Dashboard web
  - API do LabLinux
  - Banco de dados central
          |
          | Rede local (LAN)
          |
  Roteador ou switch da sala
          |
    +-----+-------------------+
    |                         |
Computador do aluno 01    Computador do aluno 02
  VirtualBox                VirtualBox
    |                         |
  VM Ubuntu Server          VM Ubuntu Server
  labctl + cenários         labctl + cenários
```

A topologia física e a configuração de rede do VirtualBox serão validadas em protótipo. A VM precisa alcançar o endereço do servidor do professor pela LAN. O modo de rede Bridge (placa em modo ponte) é uma opção inicial a testar; a configuração definitiva dependerá da infraestrutura e das políticas da rede onde o laboratório será instalado.

## Consequências positivas

- O professor pode transportar seu computador e levar consigo o serviço central e a configuração do laboratório.
- Não é necessário adquirir um servidor dedicado para iniciar o projeto.
- A dashboard e o controle das liberações ficam centralizados.
- Cada aluno mantém um ambiente de prática independente.
- A execução dos cenários não consome recursos do servidor central.
- O sistema pode funcionar sem acesso à internet durante a aula.
- A aplicação poderá ser migrada futuramente para um computador dedicado, mini-PC, servidor local ou infraestrutura hospedada, mantendo os contratos da API e o modelo de dados.

## Consequências e limitações

- O computador do professor deverá permanecer ligado e conectado à LAN durante o uso do controle central.
- Se esse computador desligar ou o serviço central ficar indisponível, novas autorizações e sincronizações não poderão ser feitas.
- A política prevista é permitir que uma atividade já autorizada e iniciada continue localmente durante uma indisponibilidade temporária; novos inícios dependerão de validação central. Os resultados pendentes deverão ser armazenados localmente e sincronizados quando a conexão retornar. Os detalhes de segurança e validade dessas autorizações serão especificados na implementação.
- A rede local precisa permitir comunicação entre as VMs e o computador do professor. Isolamento de clientes Wi-Fi, firewall ou regras da instituição podem impedir essa comunicação.
- Será necessário configurar um endereço estável ou um mecanismo de descoberta do servidor na rede local.
- A mobilidade entre locais exige que o serviço possa ser iniciado em diferentes redes e que o endereço do servidor seja configurável ou descoberto sem alterar manualmente cada cenário.
- A capacidade do computador do professor, especialmente memória, armazenamento e disponibilidade, limita a quantidade de clientes simultâneos.

## Segurança

- A dashboard administrativa não deverá ser publicada diretamente na internet por padrão.
- A API deverá exigir autenticação e autorização; uma VM não poderá assumir a identidade de outra.
- Cada instalação de VM deverá possuir uma identidade ou credencial própria, revogável.
- O tráfego deverá ser protegido por TLS/HTTPS na implantação de uso real, com uma estratégia de certificados adequada à rede local.
- O firewall deverá permitir somente as portas e origens necessárias.
- O servidor deverá validar cada solicitação; ocultar atividades na interface do aluno não substitui o bloqueio no backend.
- Resultados e eventos deverão ser associados ao identificador da instalação/aluno, sem usar nomes genéricos de contas de atividade como identidade pessoal.

## Tecnologias em avaliação

A escolha da hospedagem no computador do professor está aprovada. As tecnologias abaixo são candidatas para o protótipo, não decisões definitivas:

- Dashboard: aplicação web acessada pelo navegador.
- Backend/API: Python com FastAPI.
- Banco de dados: PostgreSQL; a necessidade de uma instância completa será reavaliada conforme o porte do primeiro protótipo.
- Comunicação inicial: API REST com consulta periódica pelas VMs.
- Cliente nas VMs: integração do `labctl` com a API, mantendo a execução dos cenários local.

A seleção final deverá considerar facilidade de instalação no computador do professor, operação sem internet, backup, segurança e migração futura.

## Plano de evolução

1. Desenvolver e testar o servidor central no computador do professor.
2. Conectar uma VM de teste pela rede local.
3. Implementar autenticação da VM, consulta de atividades liberadas e validação no início da atividade.
4. Implementar fila local de resultados para sincronização após falhas de rede.
5. Testar com mais de uma VM e medir o comportamento com vários alunos.
6. Documentar instalação, backup, atualização e troca de rede.
7. Quando necessário, migrar os serviços centrais para uma máquina dedicada ou hospedagem maior, sem alterar a lógica local dos cenários.

## Critérios para considerar a decisão validada

- [ ] O servidor inicia no computador do professor e a dashboard abre em outro dispositivo da LAN.
- [ ] Uma VM Ubuntu Server em outro computador alcança a API pela LAN.
- [ ] O professor libera uma atividade e a VM reconhece a liberação.
- [ ] Uma atividade bloqueada não pode ser iniciada, mesmo por chamada direta ao comando.
- [ ] Uma atividade já iniciada consegue continuar durante uma interrupção temporária do servidor, conforme a política de autorização implementada.
- [ ] Resultados pendentes são sincronizados quando a conexão retorna.
- [ ] O fluxo é testado sem acesso à internet.
- [ ] A configuração é repetida em uma segunda rede/local sem alterar o código-fonte.

## Referências

- [ADM-003 — Plano de arquitetura e implementação](../ADM-003.md)
- [VirtualBox — User Manual](https://www.virtualbox.org/manual/)
