# HYDRIKALL — Software Embarcado (F5 — IEC 61131-3 ST)

## 1. Escopo

Lógica de borda offline-first em linguagem ST (Structured Text, IEC 61131-3 —
VERIFICAR EDIÇÃO VIGENTE), implementada em `firmware/hydrikall_main.st`.
O CLP opera de forma autônoma sem nuvem; a comunicação é optativa e additiva.

## 2. Blocos funcionais

| Bloco | Função |
|---|---|
| FB_SensorFilter | Média móvel + verificação de sanidade (range e taxa de variação) |
| FB_NivelHisterese | Cota de partida 1,20 m / parada 0,80 m com histerese 0,40 m |
| FB_RampaVFD | Rampa de subida 15 s e descida 20 s (controle de golpe de aríete) |
| FB_InterlockGaleria | Recebe SET-QMAX da nuvem; limita f_max do VFD |
| FB_Estados | Máquina EST-0 a EST-5 (docs/02 §4) |
| FB_FailSafe | Qualquer falha → EST-5 com LEDs vermelhos e sirene |
| FB_Telemetria | Empacota snapshot JSON, buffer circular 7 dias, reenvio com backoff |
| FB_Watchdog | Reset do watchdog de hardware a cada ciclo < 500 ms |

## 3. Regras offline-first

- Partida de bomba depende apenas de sensores locais (LT-101, LT-102, boias).
- SET-QMAX local default = 1,13 m³/s (capacidade nominal); valor de nuvem tem
  validade de 15 min (expira e volta ao default) para não travar a estação
  com nuvem indisponível.
- Buffer local: 7 dias a 1 amostra/5 s por tag; política de descarte FIFO
  quando cheio, preservando eventos de alarme (nunca descartados).

## 4. Modo manual

Chave AUTO/MANUAL na porta do quadro. Em MANUAL: partida direta via K-102
(bypass), intertravada com VFD-101; proteções PTC, MT-101 e LSL-101 permanecem
ativas. Acesso conforme NR-10 (bloqueio e etiquetagem obrigatórios).

## Critérios de aceite

- Código ST compilável em runtime IEC 61131-3 sem tags não definidas.
- Toda transição de estado tratada; nenhum caminho para EST-3 sem intertravamento.
- Histerese, rampas e watchdog com parâmetros nomeados no topo do código.
- TC-05 (failover de comunicação) e TC-06 (buffer/reenvio) aprovados.
