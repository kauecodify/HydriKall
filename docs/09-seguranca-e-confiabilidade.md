# HYDRIKALL — Segurança, Confiabilidade e Fail-safe (F7)

## 1. FMEA resumido

| Modo de falha | Efeito | Detecção | Mitigação |
|---|---|---|---|
| Rotor obstruído | Q cai, corrente sobe | FIT-101 + corrente VFD | Reversão curta do rotor; triturador em pulso |
| Selo mecânico vazando | Água no óleo | MT-101 (umidade) | Parada imediata + AL-03 |
| Sobreaquecimento motor | Degradação isolação | TT-101 (PTC) | Parada + AL-02 |
| Falha do radar LT-101 | Nível inválido | Cruzamento com LT-102 e boias | Voto 2-de-3; boia LSH-101 comanda partida |
| Falha do VFD | Bomba parada | Autoteste VFD | Bypass manual K-102 (modo manual NR-10) |
| Queda de energia | Bomba parada | DI falta de rede | Baterias LiFePO4 30 min + alarme COC |
| Falha de comunicação | Sem telemetria | Watchdog de link | Operação offline-first; buffer 7 dias |
| Galeria saturada | Recirculação/pressão | Nível da galeria | Intertravamento R3 (f_max = 30 Hz) |
| Boia LSH-101 presa | Sem partida de emergência | Teste mensal (TC-12) | Inspeção preventiva O&M |

## 2. Matriz de alarmes

| ID | Alarme | Gatilho | Ação | Prioridade |
|---|---|---|---|---|
| AL-01 | Nível crítico alto | LT-101 ≥ cota de alerta + dh/dt > limiar | Partida automática; notifica COC | Alta |
| AL-02 | Temperatura motor alta | TT-101 > 130 °C | Parada ordenada (EST-4→EST-5) | Alta |
| AL-03 | Água na câmara de óleo | MT-101 ativo | Parada imediata; bloqueia partida | Alta |
| AL-04 | Vibração excessiva | VT-101 > 7,1 mm/s (ISO 10816 zona C) | Reduz velocidade; agenda manutenção | Média |
| AL-05 | Galeria saturada | Nível da galeria > 85% | f_max = 30 Hz (regra R3) | Alta |
| AL-06 | Falha de comunicação | Sem link > 15 min | Alarme local + buffer local; sirene 60 s | Média |
| AL-07 | Queda de energia | DI falta de rede | Baterias; alarme COC; estimativa de autonomia | Alta |
| AL-08 | Obstrução de grade | ZSO-101 + queda de Q | Ciclo de desbloqueio; se persistir, AL-08 mantém | Média |

## 3. Fail-safe e redundância

- Nenhum estado de falha causa transbordamento silencioso: toda falha gera
  alarme local (sirene + LEDs) e, quando disponível, evento de nuvem.
- Redundância de nível: radar + pressão + boias (voto por prioridade).
- Redundância de energia: rede + LiFePO4 (30 min em 30 Hz).
- Redundância de comunicação: LoRaWAN + LTE-M com failover automático.

## 4. Vibração — limites (ISO 10816-3 — VERIFICAR EDIÇÃO VIGENTE)

| Zona | Valor RMS | Ação |
|---|---|---|
| A | ≤ 2,8 mm/s | Operação normal |
| B | 2,8–7,1 mm/s | Aceitável; tendência monitorada |
| C | 7,1–18 mm/s | AL-04; restrita |
| D | > 18 mm/s | Parada |

## Critérios de aceite

- FMEA cobre todos os modos de falha com efeito e detecção definidos.
- AL-01 a AL-08 implementadas no ST e na matriz de testes.
- Limites de vibração conforme ISO 10816 e linha de base registrada no SAT.
- Comprovação de que nenhuma falha gera transbordamento sem alarme (TC-07).
