# HYDRIKALL — Lista de I/O e Tag List (F4 — Entregável D1, ISA-5.1)

## 1. Tag list (ISA-5.1)

| Tag | Descrição | Tipo de sinal | Faixa | Unidade |
|---|---|---|---|---|
| LT-101 | Radar FMCW de nível no canal | 4–20 mA | 0–10,0 m | m |
| LT-102 | Transdutor de pressão hidrostática | 4–20 mA | 0–10,0 mCA | m |
| LSH-101 | Boia nível alto (fail-safe mecânico) | DI contato seco | — | — |
| LSL-101 | Boia nível baixo (proteção dessecamento) | DI contato seco | — | — |
| PT-101 | Pressão de recalque | 4–20 mA | 0–2,5 bar | bar |
| FIT-101 | Vazão de recalque (magtrímetro) | 4–20 mA | 0–2,0 m³/s | m³/s |
| VT-101 | Vibração do mancal superior | 4–20 mA | 0–50 mm/s | mm/s |
| TT-101 | Temperatura dos enrolamentos (PTC/PT100) | PT100 3 fios | −20 a 150 °C | °C |
| TT-102 | Temperatura da câmara de óleo | PT100 3 fios | −20 a 120 °C | °C |
| MT-101 | Umidade da câmara de óleo | DI contato seco | — | — |
| M-101 | Motor submersível 132 kW | 3×380 V | — | — |
| VFD-101 | Inversor de frequência 132 kVA | Modbus RTU | 0–60 Hz | Hz |
| ZSO-101 | Triturador livre / obstrução | DI contato seco | — | — |

## 2. Resumo do I/O list

A lista completa com borne, redundância e CLP está em `firmware/io_mapping.csv`
(fonte única de verdade — este documento é a visão funcional).

| Grupo | Qtde | Tipo |
|---|---|---|
| AI | 6 | LT-101, LT-102, PT-101, FIT-101, VT-101, TT-101 |
| DI | 8 | LSH-101, LSL-101, MT-101, ZSO-101, S1 emergência, seletor AUTO/MAN, falta rede, porta quadro |
| DO | 6 | K-101 (contator), K-102 (bypass), DO triturador, DO LEDs, DO alarme sonoro, DO sirene |
| AO | 1 | Ref. de frequência VFD (4–20 mA) |
| Rede | 2 | Modbus RTU (VFD), Modbus/Ethernet (gateway LoRaWAN + LTE-M) |

## 3. Diagrama de interligação

Sensores → borneiras X1 do quadro → módulos AI/DI do CLP → lógica ST
(firmware/hydrikall_main.st) → AO/DO → VFD-101/M-101 e triturador.
Telemetria: CLP → gateway → antenas LoRaWAN + LTE-M (failover automático).

## Critérios de aceite

- Todo ponto de I/O do unifilar existe em io_mapping.csv com tag única.
- Toda tag da lista acima tem endereço, borne e canal no CSV.
- Boias LSH-101/LSL-101 são independentes de energia (fail-safe mecânico).
- Correspondência 1:1 entre tags e campos de telemetria do schema (cloud/schema-telemetria.sql).
