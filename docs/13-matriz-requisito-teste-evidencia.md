# HYDRIKALL — Matriz Requisito → Teste → Evidência (F8)

## 1. Requisitos

| ID | Requisito | Tipo | Critério de verificação |
|---|---|---|---|
| RF-01 | Partir bombeamento ao atingir cota de alerta | Funcional | Partida automática em ≤ 30 s do gatilho |
| RF-02 | Modulação de vazão por SET-QMAX | Funcional | Frequência ajustada conforme regras R1–R6 |
| RF-03 | Operação offline-first | Funcional | Controle local sem nuvem por 7 dias |
| RF-04 | Modo manual local | Funcional | Partida direta via bypass com chave AUTO/MAN |
| RF-05 | Telemetria completa | Funcional | Todas as tags em cloud/schema-telemetria.sql |
| RF-06 | Failover LoRaWAN/LTE-M | Funcional | Comutação sem perda de controle |
| RF-07 | Intertravamento multi-canal | Funcional | Regras R1–R6 executadas e auditadas |
| RF-08 | Parada de emergência | Funcional | Cat. 0 em ≤ 2,00 s |
| RNF-01 | Não transbordar silenciosamente | Não funcional | Toda falha gera alarme local |
| RNF-02 | Disponibilidade ≥ 99,5% na estação | Não funcional | MTBF/MTTR medidos em O&M |
| RNF-03 | Autonomia de 30 min sem rede | Não funcional | Ensaio com baterias em 30 Hz |
| RNF-04 | Segurança elétrica NR-10 | Não funcional | Bloqueio, aterramento, DR, SPD |
| RNF-05 | Ruído na via ≤ limiar municipal | Não funcional | Medição a 10 m em operação [A VALIDAR limiar local] |
| RNF-06 | Segurança cibernética TLS mútuo | Não funcional | Pen test + auditoria de certificados |
| RES-01 | Atender licenciamento ambiental | Regulatório | LP/LI/LO emitidas |
| RES-02 | Outorga de lançamento vigente | Regulatório | Portaria de outorga emitida pela agência |
| RES-03 | Gestão de resíduos conformes | Regulatório | Plano aprovado e MTR emitidos |

## 2. Matriz requisito → teste → evidência

| Requisito | TC | Fase | Evidência |
|---|---|---|---|
| RF-01 | TC-03 | FAT | Log de simulação + ata FAT |
| RF-02 | TC-10, TC-11 | SAT | Registro de frequência/vazão + log SCADA |
| RF-03 | TC-06 | SAT | Export do buffer pós-24 h sem link |
| RF-04 | TC-12 | SAT | Vídeo de partida em modo manual |
| RF-05 | TC-03, TC-06 | FAT/SAT | Consulta SQL comparando tags enviadas vs. recebidas |
| RF-06 | TC-05 | SAT | Log do gateway com timestamps de comutação |
| RF-07 | TC-10 | SAT | Log do motor de regras com R1–R6 disparadas |
| RF-08 | TC-09 | SAT | Laudo de tempo de desenergização |
| RNF-01 | TC-07 | SAT | Matriz de falhas × alarme observado |
| RNF-02 | O&M | Operação | Relatório mensal de disponibilidade |
| RNF-03 | TC-11 | SAT | Ensaiado com redes desligadas |
| RNF-04 | TC-08, TC-09 | FAT/SAT | Laudo NR-10 + checklist de bloqueio |
| RNF-05 | SAT | SAT | Medição de ruído a 10 m [A VALIDAR limiar] |
| RNF-06 | Auditoria | Pré-operação | Relatório de pen test e inventário de certificados |
| RES-01 | — | F11 | Cópias das licenças |
| RES-02 | — | F11 | Portaria de outorga |
| RES-03 | — | F14 | MTRs e contratos de destinação |

## Critérios de aceite

- Todo RF/RNF/RES tem pelo menos um TC ou evidência documental associada.
- Nenhum requisito sem critério de verificação objetivo.
