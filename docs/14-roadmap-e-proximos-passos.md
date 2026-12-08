# HYDRIKALL — Roadmap e Próximos Passos (F10, atualizado F0–F17)

## 1. Tabela de fases

| Fase | Nome | Entregável | Depende de | Critério de passagem |
|---|---|---|---|---|
| F0 | Descoberta | premissas + perguntas abertas | — | premissas registradas (docs/00, docs/01 §2) |
| F1 | Requisitos | RF/RNF/RES + TC | F0 | matriz completa (docs/13) |
| F2 | D3 — Dimensionamento | Q, HMT, P, NPSH, curvas | F1 | memória de cálculo fechada (docs/08) |
| F3 | Arquitetura da bomba | axial/mista, estados, materiais | F2 | especificação da máquina (docs/02) |
| F4 | D1 — Elétrico/automação | unifilar, I/O list, tag list | F2 | consistência entre os três (docs/03, docs/04) |
| F5 | Software embarcado | ST IEC 61131-3 | F4 | lógica compilável (firmware/hydrikall_main.st) |
| F6 | D2 — Nuvem | MQTT, TSDB, regras, API | F4 | schema + regras + API coerentes (cloud/) |
| F7 | Segurança e preditivo | FMEA, alarmes, ISO 10816 | F5, F6 | matriz de alarmes fechada (docs/09) |
| F8 | Validação | FAT/SAT + matriz req→teste | F2–F7 | todos RF com TC (docs/12, docs/13) |
| F9 | Documentação | README + docs + diagramas | F0–F8 | reprodução sem contato |
| F10 | Roadmap | este documento | F0–F9 | F0–F17 mapeadas |
| F11 | Licenciamento e outorga | LP/LI/LO + outorga | F2, F10 | licenças obtidas (docs/15) |
| F12 | Projeto executivo | pranchas, memoriais, ART | F4, F11 | revisado e assinado (docs/16) |
| F13 | Comissionamento | FAT/SAT + partida assistida | F12 | relatórios assinados (docs/17) |
| F14 | O&M | plano, equipe, sobressalentes | F13 | plano aprovado (docs/18) |
| F15 | Contingência | PLANCON + simulados | F13 | simulado realizado (docs/19) |
| F16 | Seguros | apólices + matriz de riscos | F11, F12 | apólices contratadas (docs/20) |
| F17 | Institucional + COC + social | contrato O&M, integração, comunicação | F14–F16 | contrato assinado e COC validado (docs/21, docs/22) |

## 2. Caminho longo e paralelismos

- Caminho crítico: F0 → F1 → F2 → F4 → F12 → F13 → F14 → F17.
- F11 (licenciamento) corre em paralelo a F4–F10, mas **bloqueia F12**.
- F13 (comissionamento) **bloqueia F14, F15 e F17**.
- F16 (seguros) requer F11 e F12 (apólice de obra precisa de licenças e projeto executivo).

## 3. Cronograma macro

Diagrama: docs/diagrams/08-cronograma-fases.mmd. Marcos principais:
M1 projeto básico fechado (F2–F6), M2 licenças protocoladas (F11), M3 projeto
executivo aprovado (F12), M4 FAT concluído, M5 SAT e aceite provisório (F13),
M6 plano de O&M e PLANCON aprovados (F14–F15), M7 operação plena integrada ao COC (F17).

## 4. Pendências globais [A VALIDAR]

1. Geometria real do canal e da galeria (batimetria/topografia).
2. Curvas IDF municipais e TR adotado pelo plano diretor de drenagem.
3. Órgão licenciador estadual, agência de outorga e modelo de gestão.
4. Ponto de entrega de energia e disponibilidade de gerador municipal.
5. Limiar de ruído municipal para RNF-05.

## Critérios de aceite

- F0–F17 mapeadas com dependências explícitas e critérios de passagem verificáveis.
- Caminho crítico identificado e paralelismos sinalizados.
