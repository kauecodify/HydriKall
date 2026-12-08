# HYDRIKALL — Plano de Testes FAT/SAT (F8/F13)

## 1. Estratégia

Dois estágios de aceitação: FAT na fábrica (bomba + quadro montados) e SAT
em campo (estação instalada no canal). Cada TC gera evidência assinada
(docs/13 vincula requisito → teste → evidência).

## 2. FAT (Factory Acceptance Test)

| ID | Teste | Procedimento | Critério de aceite |
|---|---|---|---|
| TC-01 | Curva da bomba | Ensaiar 5 pontos entre 0,7×Qnom e 1,2×Qnom | Cada ponto dentro de ±5% da curva H_bomba(Q) |
| TC-02 | Estanqueidade | Imersão 24 h pressurizada | Zero infiltração; MT-101 inativo |
| TC-03 | Lógica básica do CLP | Simular níveis; percorrer EST-0→EST-5 | Todas as transições conforme docs/02 §4 |
| TC-04 | Isolação elétrica | Megger 500 V cc nos enrolamentos | ≥ 100 MΩ |
| TC-08 | Proteções elétricas | Injetar faltas simuladas | Atuação de DR, SPD, sobrecarga conforme projeto |

## 3. SAT (Site Acceptance Test)

| ID | Teste | Procedimento | Critério de aceite |
|---|---|---|---|
| TC-05 | Failover de comunicação | Desligar LTE-M durante operação | Failover LoRaWAN < 60 s; sem perda de controle |
| TC-06 | Buffer e reenvio | Manter sem link 24 h; religar | 100% dos dados em buffer entregues, sem duplicatas |
| TC-07 | Sem transbordamento silencioso | Induzir cada falha do FMEA | Sempre há alarme local visível/audível |
| TC-09 | Parada de emergência | Acionar S1 e botão remoto | Cat. 0; tempo ≤ 2,00 s para remoção de tensão |
| TC-10 | Rotação e alinhamento | Verificar sentido de rotação; alinhamento | Rotação correta; vibração linha de base ≤ 2,8 mm/s |
| TC-11 | Partida assistida em níveis | Partir com lâmina em 3 cotas | Partida em todas; corrente ≤ 1,2×nominal |
| TC-12 | Boias de emergência | Forçar LSH-101/LSL-101 | Partida/bloqueio mecânicos funcionam sem CLP |

## 4. Comissionamento integrado

- Intertravamento com a galeria (regras R1–R6 em rampa real).
- Modo offline-first: nuvem desligada 48 h com chuva simulada.
- Aceite formal: relatório assinado pelo fiscal, pendências classificadas
  (bloqueante/não bloqueante) com prazo.

## Critérios de aceite

- Todos os TC-xx com procedimento e critério verificáveis.
- FAT antes de embarque; SAT antes do aceite provisório da obra.
- Evidências arquivadas (vídeo, logs, laudos) e referenciadas em docs/13.
