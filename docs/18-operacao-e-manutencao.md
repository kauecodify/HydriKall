# HYDRIKALL — Operação e Manutenção (F14)

## 1. Estrutura de O&M

| Papel | Quantidade | Atribuição |
|---|---|---|
| Operador de plantão (COC) | 2 turnos × 12 h (plantão de chuva 24 h) | Monitora painel, aciona PLANCON |
| Eletricista/tecnólogo NR-10 | 2 | Manutenção elétrica e de instrumentação |
| Mecânico de bombas | 2 | Manutenção mecânica e remoção de bombas |
| Coordenador técnico | 1 | Plano, indicadores, interface com licenças |

[PREMISSA] Equipe mínima para 1 estação piloto; escala ajustável para rede multi-canal.

## 2. Frequências de inspeção

| Atividade | Frequência |
|---|---|
| Inspeção remota (painel preditivo) | Diária |
| Inspeção de campo (grades, LEDs, ruído, odor) | Semanal |
| Limpeza de grades e triturador | Semanal; diária em período chuvoso |
| Teste das boias LSH-101/LSL-101 | Mensal (TC-12 simplificado) |
| Inspeção elétrica termográfica | Trimestral |
| Manutenção preventiva (selos, buchas, óleo) | A cada 1000 h de operação |
| Simulado PLANCON | Semestral (docs/19) |

## 3. Plano de manutenção

- Preditiva: docs/10 (vibração, temperatura, umidade, tendências).
- Preventiva: pacotes de 1000 h e 8000 h com kits de peças padronizados.
- Corretiva: SLA de resposta 4 h em alarme prioridade alta; remoção de bomba
  em ≤ 24 h com guindaste (guias docs/16 §2).

## 4. Sobressalentes críticos

| Item | Estoque mínimo |
|---|---|
| Selo mecânico duplo SiC/SiC | 1 conjunto |
| Rolamentos do mancal superior | 1 jogo |
| Sensor de nível (radar) e boias | 1 de cada |
| Módulo I/O do CLP e fonte 24 V | 1 de cada |
| Cartões de potência do VFD | 1 jogo (reparo rápido) |
| LED de status e sirene | 1 conjunto |

## 5. Gestão de resíduos retidos

- Material retido nas grades (sólidos urbanos) e resíduo do triturador:
  classificação conforme norma de resíduos sólidos [A VALIDAR classificação local].
- Logística: caçamba estanque no sítio, coleta municipal ou contratada,
  destino final em aterro/estação licenciada, MTR quando exigido [A VALIDAR].
- Registro de massa coletada por semana no relatório de O&M (exigência típica
  de licença — docs/15).

## 6. Indicadores

| Indicador | Meta |
|---|---|
| Disponibilidade da estação | ≥ 99,5% |
| MTBF | ≥ 4000 h |
| MTTR | ≤ 24 h |
| Tempo de resposta a AL-01 | ≤ 15 min (plantão) |

## Critérios de aceite

- Plano de O&M aprovado pelo contratante antes do aceite provisório.
- Equipe treinada (NR-10 e PLANCON) com registro de capacitação.
- Sobressalentes mínimos em estoque conferidos.
