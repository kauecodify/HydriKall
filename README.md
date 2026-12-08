# HydriKall: Sistema Autônomo de Drenagem e Recalque Urbano

<img width="1344" height="756" alt="image_93aa8a3f" src="https://github.com/user-attachments/assets/d31a1dad-906e-45f5-9dbe-b40ad6c22622" />

O **HydroFlux-Edge** é uma arquitetura ciberfísica e de software embarcado projetada para controle autônomo de estações elevatórias modulares instaladas em canais de drenagem urbana, galerias pluviais e bueiros críticos. O sistema detecta a elevação súbita da lâmina d'água e aciona bombas de recalque de alta vazão para transferir o volume excedente para reservatórios de amortecimento (piscinões) ou galerias tronco antes que o transbordamento atinja as vias públicas.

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

