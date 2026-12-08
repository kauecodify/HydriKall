# HYDRIKALL — Arquitetura Elétrica e de Automação (F4 — Entregável D1)

## 1. Alimentação

[PREMISSA] Rede urbana 380 V trifásica, 60 Hz, padrão de entrada da concessionária
com medição dedicada; autonomia de banco de baterias LiFePO4 de 30 min em carga
parcial (30 Hz). [A VALIDAR] ponto de entrega e grupo gerador municipal.

## 2. Unifilar (resumo)

```
Rede concessionária 380 V
  → Chave seccionadora geral + Disjuntor geral (Icu ≥ 25 kA)
  → DDR (DR 300 mA, seletivo) 
  → DPS classe I + classe II (SPD)
  → QDF Quadro IP54 na parede do canal
      ├── Barra de força → Contator K-101 → VFD-101 (132 kVA) → Motor M-101
      │      └── Bypass K-102 (partida direta manual, intertravado)
      ├── Ramo DC → Carregador 48 V cc → Banco LiFePO4 (48 V / 200 Ah) → ATS cc → CLP + radio
      └── Circuito de comando 24 V cc (fonte redundante 1+1)
Malha de aterramento TN-S: barra PE local, eletrodo haste 16 mm × 2,4 m,
equipotencialização da torre, grades e caixa de controle (resistência ≤ 10 Ω).
```

Diagrama completo: docs/diagrams/03-unifilar-eletrico.mmd.

## 3. Proteções obrigatórias (nunca omitir)

| Proteção | Elemento | Ajuste |
|---|---|---|
| Sobrecorrente geral | Disjuntor caixa moldada 250 A | In ≥ 200 A, Im = 6×In |
| DR | DDR 4P 300 mA seletivo | Conforme IEC 60364 — VERIFICAR EDIÇÃO VIGENTE |
| SPD | DPS classe I (12,5 kA) + classe II (40 kA) | Coordenação cascata |
| Sobrecarga motor | PTC nos enrolamentos + eletrônica do VFD | Trip 130% por 60 s |
| Umidade câmara de óleo | MT-101 (contato) | Parada + AL-03 |
| Curto-circuito | Fusíveis ultrarrápidos DC no ramo de bateria | Gabinete à prova de arco |
| Emergência | Botão S1 (NGT) na caixa de controle + 1 remoto | Cat. 0 de parada |

## 4. CLP e instrumentação

- CLP compacto com 16 DI, 12 DO, 6 AI, 2 AO, watchdog de hardware 500 ms.
- VFD de 132 kVA, filtro du/dt, rampa 15 s/20 s, Modbus RTU + Ethernet.
- IHM local 4,3" com modo manual (seleção AUTO/MANUAL por chave de comando).
- Lista completa de I/O: firmware/io_mapping.csv. Tag list: docs/04.

## 5. Conformidade

| Norma | Aplicação |
|---|---|
| NR-10 | Segurança em instalações elétricas — bloqueio, EPI, treinamento |
| IEC 60364 | Instalações elétricas de baixa tensão — VERIFICAR EDIÇÃO VIGENTE |
| IEC 61439 | Conjuntos de manobra e controle — VERIFICAR EDIÇÃO VIGENTE |
| IEC 60947 | Aparelhos de manobra — VERIFICAR EDIÇÃO VIGENTE |
| IEC 60529 | Graus de proteção IP68/IP54 — VERIFICAR EDIÇÃO VIGENTE |
| IEC 60034 | Máquinas elétricas rotativas — VERIFICAR EDIÇÃO VIGENTE |

## Critérios de aceite

- Unifilar, io_mapping.csv e tag list (docs/04) mutuamente consistentes.
- DR, SPD, aterramento e proteção de sobrecorrente presentes e dimensionados.
- Bypass manual intertravado com VFD (nunca simultâneos).
- Parada de emergência categoria 0 testada em TC-09.
