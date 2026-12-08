# HYDRIKALL — Arquitetura da Bomba (F3 — Máquina de Fluxo)

## 1. Classificação axial/mista (diagrama de Cordier)

[ESTIMATIVA] Ponto de operação Q = 1,09 m³/s, H = 7,60 m, n = 480 rpm.
Velocidade específica: n_q = n · Q^0,5 / H^0,75 = 480 · 1,09^0,5 / 7,60^0,75
= 480 · 1,044 / 4,44 = 112,9 (métrica). n_q entre 85 e 200 confirma máquina de
fluxo axial/mista — especificada como **axial helicoidal de rotor aberto**,
adequada a sólidos fibrosos de drenagem urbana.

## 2. Conjunto mecânico (de baixo para cima)

| Nível | Componente | Especificação |
|---|---|---|
| 1 | Sucção com sino | Boca D_suc = 0,800 m, velocidade ≤ 2,00 m/s |
| 2 | Rotor helicoidal aberto | 3 pás, aço inox duplex, balanceamento G6.3 (ISO 1940-1 — VERIFICAR EDIÇÃO VIGENTE) |
| 3 | Vedação mecânica dupla | SiC/SiC câmara de óleo, sensor de umidade MT-101 |
| 4 | Mancais | Rolamentos de rolos, lubrificação permanente, monitorados por VT-101 |
| 5 | Motor submersível | Blindado, IP68 (IEC 60529 — VERIFICAR EDIÇÃO VIGENTE), 132 kW, 380 V/60 Hz, classe F, PTC nos enrolamentos |
| 6 | Coluna de recalque | Duto D = 0,800 m com curva 90° e válvula de retenção |

## 3. Materiais e graus de proteção

- Carcaça: ferro fundido cinzento ASTM A48; rotor inox duplex.
- Eixo: aço inox 431 com buchas de desgaste substituíveis.
- Proteções: motor IP68; caixa de controle IP54; LEDs IP67.
- Cabos: submersíveis com selo duplo e sensores de umidade no poço de cabos.

## 4. Máquina de estados do CLP (EST-0 a EST-5)

| Estado | Nome | Descrição | Saída |
|---|---|---|---|
| EST-0 | STANDBY | Monitora nível e dh/dt; VFD em 0 Hz | LEDs verdes |
| EST-1 | PRE_CHECK | Verifica obstrução da grade, tensão do barramento, falhas | Pulso do triturador |
| EST-2 | RAMP_UP | VFD rampa 0→f_op em 15 s, observa corrente | LEDs âmbar |
| EST-3 | PUMPING | Recalque ativo, PID de nível, respeita SET-QMAX | LEDs âmbar |
| EST-4 | COOLDOWN | Desaceleração 20 s, golpe controlado (docs/08 §8) | LEDs âmbar |
| EST-5 | FAULT | Falha persistente; bloqueia partida até ACK local | LEDs vermelhos + AL-xx |

Diagrama: docs/diagrams/04-maquina-estados-clp.mmd. Implementação: firmware/hydrikall_main.st.

## 5. Fail-safe hidráulico

- Queda de energia → válvula de retenção fecha por gravidade; torre mantém
  capacidade de passagem livre pelo vertedouro lateral (sem recuo da água para a via).
- Falha do VFD → contator de bypass permite partida direta em modo manual local (NR-10 compliant).
- Falha de comunicação → operação 100% offline-first por 7 dias de buffer local.

## Critérios de aceite

- n_q calculado e classificação axial/mista justificada.
- Balanceamento G6.3 especificado; PTC e sensor de umidade presentes no I/O list.
- EST-0 a EST-5 implementados no ST e validados por TC-03.
- Todo caminho de falha termina em estado seguro sem transbordamento silencioso.
