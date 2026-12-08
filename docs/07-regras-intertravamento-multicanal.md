# HYDRIKALL — Regras de Intertravamento Multi-canal (F6/F7 — Entregável D2)

## 1. Princípio

A bomba de um canal não pode saturar a galeria receptora nem transferir a
inundação para outro ponto. O motor de regras avalia todos os canais
conjuntamente, com a galeria e os piscinões como recursos compartilhados.

## 2. Variáveis de estado globais

| Variável | Fonte | Uso |
|---|---|---|
| NIVEL_GALERIA | Sensor de nível da galeria tronco | Limite 85% da altura útil |
| NIVEL_PISCINAO | Nível do piscinão receptor | Capacidade residual |
| SET_QMAX[i] | Calculado por regra | Teto de vazão do canal i |
| PRIORIDADE[i] | Configuração (1 = crítico) | Ordenação em escassez de capacidade |
| CHUVA_NOW / CHUVA_1H | Radar/pluviômetros | Previsão de demanda |

## 3. Regras R1–R6

| ID | Regra | Ação |
|---|---|---|
| R1 | NIVEL_GALERIA < 60% | SET_QMAX[i] = Qnom (1,13 m³/s) para todos |
| R2 | NIVEL_GALERIA 60–85% | SET_QMAX proporcional à prioridade do canal |
| R3 | NIVEL_GALERIA > 85% | Bloqueio de potência máxima: f_max = 30 Hz; AL-05 |
| R4 | NIVEL_PISCINAO > 90% | Redirecionamento de descarga + alerta Defesa Civil |
| R5 | Chuva prevista > 50 mm/h em 1 h | Pré-posicionamento: bombas em EST-1, piscinões esvaziados |
| R6 | Canal com prioridade 1 | Nunca recebe setpoint abaixo de 50% de Qnom enquanto existir capacidade |

Implementação executável: `cloud/regras-intertravamento.yaml`.
Fronteira de borda: o CLP aplica localmente o último SET-QMAX válido
(expira em 15 min — docs/05 §3).

## 4. Fail-safe distribuído

- Nuvem indisponível → cada CLP opera com default local; nenhum canal fica sem proteção.
- Nenhum estado de falha (nuvem, sensor, link) pode causar transbordamento silencioso:
  em caso de dúvida, o canal bombeia com SET_QMAX conservador e alarme AL-06 é emitido.

## Critérios de aceite

- R1–R6 implementadas no YAML e cobertas por casos de teste (tests/casos-de-teste.csv TC-10/TC-11).
- Expiração de setpoints validada (nunca há setpoint "eterno").
- Simulação de saturação da galeria demonstra modulação sem transferir extravasamento.
