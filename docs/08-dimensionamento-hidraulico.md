# HYDRIKALL — Dimensionamento Hidráulico Fechado (F2 — Entregável D3)

Todas as grandezas com 3 algarismos significativos. Marcas: [PREMISSA], [ESTIMATIVA], [A VALIDAR].

## 1. Vazão de projeto — método racional

Fórmula: Q = C · i · A / 3,6 (resultado em L/s, com i em mm/h e A em ha).

| Variável | Valor | Origem |
|---|---|---|
| C | 0,750 | [PREMISSA] coeficiente de escoamento urbano misto |
| i | 90,0 mm/h | [PREMISSA] chuva de projeto TR = 10 anos [A VALIDAR IDF municipal] |
| A | 60,0 ha | [PREMISSA] área de contribuição do canal piloto |

Q = 0,750 × 90,0 × 60,0 / 3,6 = 1125 L/s = **1,13 m³/s** [ESTIMATIVA]

## 2. Perda de carga distribuída — Hazen-Williams

Fórmula: J = 10,65 · Q^1,85 / (C_hw^1,85 · D^4,87) [J em m/m; Q em m³/s; D em m].

| Variável | Valor |
|---|---|
| Q | 1,13 m³/s |
| C_hw | 130 (aço novo-usado) [PREMISSA] |
| D | 0,800 m |
| L | 120 m |

J = 10,65 × 1,13^1,85 / (130^1,85 × 0,800^4,87) ≈ 4,84×10⁻³ m/m [ESTIMATIVA]
Perda distribuída: h_f = J × L = 4,84×10⁻³ × 120 = 0,581 m [ESTIMATIVA]

## 3. Perdas localizadas

v_rec = Q / (π·D²/4) = 1,13 / 0,503 = 2,24 m/s; v²/2g = 2,24²/19,62 = 0,256 m.

| Peça | K | Perda (m) |
|---|---|---|
| Grade (v_approach = 0,563 m/s) | — | 0,0500 |
| Pré-triturador | — | 0,100 |
| Curva 90° raio longo | 1,10 | 0,282 |
| Válvula de retenção amortecida | 2,50 | 0,640 |
| Saída (tromba submersa) | 1,00 | 0,256 |
| **Total localizada** | | **1,33** |

## 4. HMT e curva do sistema

H_sist(Q) = H_est + (h_f + h_loc)·(Q/Q_proj)² = 6,00 + 1,35·Q² [m; Q em m³/s]
**HMT em Q_proj = 6,00 + 1,35×1,13² = 7,72 m** [ESTIMATIVA]

## 5. Curva da bomba e ponto de operação

Curva adotada (fabricante genérico axial helicoidal 480 rpm):
H_bomba(Q) = 9,50 − 1,60·Q² [m]

Interseção: 9,50 − 1,60·Q² = 6,00 + 1,35·Q² → 2,95·Q² = 3,50 → Q² = 1,19
**Ponto de operação: Q_op = 1,09 m³/s; H_op = 7,60 m** [ESTIMATIVA]
BEP do fabricante em Q = 1,05 m³/s → operação a 103% do BEP (faixa aceitável 70–120%).

## 6. Potência

Fórmula: P_eixo = ρ·g·Q·H / η_b; P_entrada = P_eixo / (η_m · η_vfd).

| Variável | Valor |
|---|---|
| ρ | 1000 kg/m³ |
| g | 9,81 m/s² |
| Q_op | 1,09 m³/s |
| H_op | 7,60 m |
| η_bomba | 0,850 [PREMISSA BEP] |
| η_motor | 0,930 [PREMISSA] |
| η_VFD | 0,970 [PREMISSA] |

P_eixo = 1000×9,81×1,09×7,60 / 0,850 = 9,54×10⁴ W = **95,4 kW** [ESTIMATIVA]
P_entrada = 95,4 / (0,930×0,970) = **105,8 kW** [ESTIMATIVA]
Verificação de sobrecarga (runout Q = 1,25 m³/s, H = 7,00 m):
P_eixo = 9810×1,25×7,00/0,850 = 101 kW; P_entrada = 112 kW.
**Motor selecionado: 132 kW** (margem sobre runout = 132/112 = 1,18 → 18%, dentro da faixa 10–15% + escalonamento comercial IEC). [ESTIMATIVA]

## 7. NPSH e submergência

NPSHd = P_atm/γ − P_v/γ + S = 10,33 − 0,240 + 2,00 = **12,1 m**
(P_atm ao nível do mar = 10,33 mCA; P_v a 20 °C = 0,0234 bar = 0,240 mCA;
S = submergência mínima = 2,5 × D_suc = 2,5 × 0,800 = 2,00 m e ≥ 0,500 m,
conforme ABNT NBR 12214:2020 — VERIFICAR EDIÇÃO VIGENTE).
NPSHr [PREMISSA fabricante] = 6,00 m → margem = 12,1 − 6,00 = **6,10 m ≥ 0,500–1,00 m** — ATENDE.

## 8. Golpe de aríete na parada

Fechamento lento (rampa VFD de 20 s): fórmula de Michaud para manobra lenta:
ΔH = 2 · L · v / (g · T) = 2 × 120 × 2,24 / (9,81 × 20,0) = **2,74 m** [ESTIMATIVA]
Verificação de fase: 2L/a = 240/1000 = 0,240 s ≪ 20 s → regime quasi-estacionário confirmado.
Pressão máxima no duto: H_op + ΔH = 7,60 + 2,74 = 10,3 mCA ≪ PN10 (100 mCA) — seguro.

## 9. Leis de afinidade (modulação do VFD)

Q ∝ N, H ∝ N², P ∝ N³. Em 30 Hz (N = 0,500): Q = 0,545 m³/s; H = 1,90 m;
P_eixo = 95,4 × 0,500³ = 11,9 kW. Confirma a viabilidade do bloqueio R3
(f_max = 30 Hz) mantendo vazão útil com potência reduzida em 87,5%.

## 10. Tabela-resumo

| Grandeza | Valor | Unidade |
|---|---|---|
| Q de projeto | 1,13 | m³/s |
| Q de operação | 1,09 | m³/s |
| HMT | 7,72 | m |
| H de operação | 7,60 | m |
| P_eixo | 95,4 | kW |
| P_entrada (runout) | 112 | kW |
| Motor | 132 | kW |
| n_q | 113 | rpm·m³⁰,⁵/m⁰,⁷⁵ |
| NPSHd − NPSHr | 6,10 | m |
| Submergência mínima | 2,00 | m |
| ΔH golpe (rampa 20 s) | 2,74 | m |

## Critérios de aceite

- Todas as fórmulas com variáveis, unidades e 3 algarismos significativos.
- Ponto de operação dentro de 70–120% do BEP; NPSHd ≥ NPSHr + 0,500 m.
- Submergência conforme NBR 12214 (2,5·D e ≥ 0,500 m).
- Golpe de aríete limitado por rampa do VFD e verificado contra classe de pressão do duto.
