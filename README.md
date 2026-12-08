# HYDRIKALL: Estação Compacta de Bombeamento Vertical Submersível para Canais Urbanos

<img width="1344" height="756" alt="image_93aa8a3f" src="https://github.com/user-attachments/assets/d31a1dad-906e-45f5-9dbe-b40ad6c22622" />

> Versão 3.0 — escopo completo: projeto básico (F0–F10) até operação real (F11–F17).
> Memorando minimalista do produto: abra [`index.html`](index.html).

O **HydriKall** é uma arquitetura ciberfísica e de software embarcado projetada para controle autônomo de estações elevatórias modulares instaladas em canais de drenagem urbana, galerias pluviais e bueiros críticos. O sistema detecta a elevação súbita da lâmina d'água e aciona bombas de recalque de alta vazão para transferir o volume excedente para reservatórios de amortecimento (piscinões) ou galerias tronco antes que o transbordamento atinja as vias públicas.

---

## Visão Geral do Sistema

Em cenários reais de drenagem urbana (como grandes metrópoles sujeitas a chuvas convectivas intensas), a resposta manual ou centralizada falha devido à latência de comunicação e ao entupimento por resíduos sólidos. O HydroFlux-Edge opera em borda (*Edge Computing*) com redundância de sensores e atuação autônoma.

### Fluxo de Operação
1. **Monitoramento Contínuo:** Sensores ultrassônicos e piezométricos medem o nível da lâmina d'água e a taxa de variação (dh/dt).
2. **Detecção de Limiar (Trigger):** Quando o nível ultrapassa a cota de alerta ou a velocidade de subida indica enxurrada iminente, o controlador local entra em estado de pré-acionamento.
3. **Ciclo de Limpeza e Partida:** Acionamento da grade autolimpante/triturador de entrada seguido pela partida suave (*Soft-Starter* / Inversor de Frequência) da bomba axial submersível.
4. **Pressurização e Recalque:** A água é pressurizada e desviada para o duto de recalque em direção ao reservatório de contenção.
5. **Telemetria e Orquestração:** Envio de pacotes de estado via LoRaWAN / LTE-M para o Centro de Controle Operacional (CCO) e sincronização com nós vizinhos a jusante para evitar sobrecarga da galeria receptora.

---

## Arquitetura Técnica

### Hardware e Atuação (Camada Física)
* **Unidade de Bombeamento:** Bomba submersível de fluxo axial/misto com rotor *vortex* anti-entupimento e vedação mecânica dupla em carbeto de silício.
* **Sensores de Nível (Redundância Tripla):**
  * Radar de onda contínua (FMCW) sem contato (imune a espuma e detritos).
  * Transdutor de pressão hidrostática submersível.
  * Chaves de nível tipo boia de contato seco (*fail-safe* mecânico).
* **Controlador Industrial:** CLP / Gateway Edge com suporte a protocolos industriais (Modbus RTU/TCP) e execução local de regras sem dependência de nuvem.
* **Energia e Autonomia:** Alimentação primária da rede elétrica com banco de baterias LiFePO4 e chaveamento automático (ATS) para operação ininterrupta durante quedas de energia causadas por tempestades.

### Stack de Software
* **Firmware Embarcado:** C/C++ (FreeRTOS / Zephyr RTOS) com *Watchdog* de hardware.
* **Broker e Telemetria:** MQTT sobre TLS 1.3 com buffer local em SQLite para armazenamento e reenvio (*Store-and-Forward*) em caso de perda de sinal.
* **Backend e Orquestração:** Python (FastAPI) + TimescaleDB para séries temporais hidrológicas.
* **Interface Operacional:** Dashboard georreferenciado em tempo real com status de vazão (m³/s), corrente do motor (A), vibração e nível dos reservatórios.

---

## Lógica de Controle (Máquina de Estados)

```text
[IDLE / STANDBY]
       │
       ▼ (Nível > Cota_Alerta OU Taxa_Subida > Limiar_Critico)
[PRE_CHECK & PURGE] ──► Verifica obstrução na grade e tensão do barramento
       │
       ▼ (Sistema OK)
[PUMPING_ACTIVE]    ──► Rampa de aceleração PID conforme vazão e nível a jusante
       │
       ├──► [FAULT / OVERLOAD] ──► Reversão curta do rotor (desbloqueio) + Alerta CCO
       │
       ▼ (Nível < Cota_Seguranca por tempo T_histerese)
[COOLDOWN & IDLE]

---

## Documentação de Engenharia v3.0 (F0–F17)

| Grupo | Documentos |
|---|---|
| Controle do agente | [docs/00-prompt-mestre.md](docs/00-prompt-mestre.md) (guardrails, critério de parada) |
| Hidráulica e bomba | [01-arquitetura-hidraulica](docs/01-arquitetura-hidraulica.md) · [02-arquitetura-bomba](docs/02-arquitetura-bomba.md) · [08-dimensionamento-hidraulico](docs/08-dimensionamento-hidraulico.md) (D3: Q, HMT, P, NPSH, curvas) |
| Elétrica e borda | [03-arquitetura-eletrica-automacao](docs/03-arquitetura-eletrica-automacao.md) (D1) · [04-lista-io-e-tag-list](docs/04-lista-io-e-tag-list.md) · [05-software-embarcado](docs/05-software-embarcado.md) · [firmware/](firmware) |
| Nuvem e orquestração | [06-arquitetura-nuvem](docs/06-arquitetura-nuvem.md) (D2) · [07-regras-intertravamento-multicanal](docs/07-regras-intertravamento-multicanal.md) · [cloud/](cloud) |
| Confiabilidade e validação | [09-seguranca-e-confiabilidade](docs/09-seguranca-e-confiabilidade.md) · [10-manutencao-preditiva](docs/10-manutencao-preditiva.md) · [11-normas-referencias](docs/11-normas-referencias.md) · [12-plano-de-testes-fat-sat](docs/12-plano-de-testes-fat-sat.md) · [13-matriz-requisito-teste-evidencia](docs/13-matriz-requisito-teste-evidencia.md) |
| Operação real (F11–F17) | [15-licenciamento-ambiental-e-outorga](docs/15-licenciamento-ambiental-e-outorga.md) · [16-projeto-executivo-e-detalhamento](docs/16-projeto-executivo-e-detalhamento.md) · [17-comissionamento-e-partida](docs/17-comissionamento-e-partida.md) · [18-operacao-e-manutencao](docs/18-operacao-e-manutencao.md) · [19-plano-de-contingencia-e-emergencia](docs/19-plano-de-contingencia-e-emergencia.md) · [20-seguros-e-riscos-de-engenharia](docs/20-seguros-e-riscos-de-engenharia.md) · [21-aspectos-institucionais-financeiros](docs/21-aspectos-institucionais-financeiros.md) · [22-integracao-coc-e-aceitacao-social](docs/22-integracao-coc-e-aceitacao-social.md) |
| Roadmap | [14-roadmap-e-proximos-passos](docs/14-roadmap-e-proximos-passos.md) (F0–F17, dependências e critérios de passagem) |
| Diagramas | [docs/diagrams/](docs/diagrams) — 10 diagramas Mermaid (4 camadas, dados, unifilar, estados, sequência, curvas, nuvem, cronograma, licenciamento, contingência) |
| Listas e testes | [bom/bom.csv](bom/bom.csv) · [tests/casos-de-teste.csv](tests/casos-de-teste.csv) (TC-01 a TC-12) |

### Dimensionamento de referência (resumo — memória completa em docs/08)

| Grandeza | Valor |
|---|---|
| Vazão de projeto (Q = C·i·A/3,6) | 1,13 m³/s |
| Ponto de operação | 1,09 m³/s @ 7,60 m |
| Motor | 132 kW (runout 112 kW) |
| NPSHd − NPSHr | 6,10 m; submergência 2,00 m (NBR 12214) |
| Golpe de aríete (rampa 20 s) | 2,74 m (PN10 seguro) |

### Regras do projeto

- Separação explícita entre [FATO], [ESTIMATIVA], [PREMISSA] e [A VALIDAR].
- Nenhuma norma inventada — toda citação pede "VERIFICAR EDIÇÃO VIGENTE".
- Fail-safe: nenhum estado de falha causa transbordamento silencioso.
- Operação offline-first: o CLP não depende da nuvem para salvar o canal.

### Como reproduzir o projeto

1. Valide as premissas do canal piloto ([docs/01](docs/01-arquitetura-hidraulica.md) §2) com dados reais.
2. Refaça a memória de cálculo de [docs/08](docs/08-dimensionamento-hidraulico.md) com suas grandezas.
3. Siga o roadmap [docs/14](docs/14-roadmap-e-proximos-passos.md) de F0 a F17.
4. Execute FAT/SAT conforme [docs/12](docs/12-plano-de-testes-fat-sat.md) e rastreie por [docs/13](docs/13-matriz-requisito-teste-evidencia.md).

