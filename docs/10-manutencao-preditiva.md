# HYDRIKALL — Manutenção Preditiva (F7/F14)

## 1. Variáveis preditivas

| Variável | Tag | Limiar de atenção | Limiar de intervenção |
|---|---|---|---|
| Vibração RMS | VT-101 | 2,8 mm/s | 7,1 mm/s (ISO 10816-3) |
| Temperatura enrolamento | TT-101 | 110 °C | 130 °C |
| Temperatura câmara de óleo | TT-102 | 90 °C | 105 °C |
| Umidade câmara de óleo | MT-101 | contato | contato (imediato) |
| Tendência de corrente | VFD-101 | +5% vs. baseline | +10% |
| Tendência de eficiência | Q·H/P | −5% vs. baseline | −10% |
| Ciclos de partida | contador | 6/h | 10/h (indício de ciclo curto) |

## 2. Painel preditivo (Camada 4)

- Baseline registrado no SAT (linha de base de vibração e corrente).
- Regressão simples por janela de 30 dias para tendência de eficiência.
- Score de saúde 0–100 por estação, publicado no painel do COC.

## 3. Gatilhos de manutenção

| Gatilho | Ação |
|---|---|
| Vibração zona C por 7 dias | Inspeção de mancal e balanceamento |
| Queda de eficiência −10% | Inspeção de rotor e folga sino-rotor |
| Água no óleo (MT-101) | Troca de selo mecânico e óleo |
| 1000 h de operação | Preventiva: selos, buchas, sensor de nível |

## Critérios de aceite

- Todas as variáveis preditivas presentes na telemetria (schema) e no painel.
- Baseline de vibração e corrente registrada no relatório SAT.
- Nenhum alarme preditivo sem ação de manutenção mapeada.
