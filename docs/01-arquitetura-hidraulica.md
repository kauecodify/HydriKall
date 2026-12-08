# HYDRIKALL — Arquitetura Hidráulica (F2/F3 — Camada Física)

## 1. Conceito

Torre compacta de bombeamento vertical instalada no leito do canal de drenagem
pluvial. A água entra por grades inclinadas de pré-filtragem, passa por
pré-triturador lateral, é captada por bomba submersível axial/mista e recalquada
por duto em curva 90° para galeria subterrânea, com válvula de retenção na saída.

## 2. Premissas do canal piloto

[PREMISSA] Canal piloto (sem entrada do operador): B = 8,00 m; h útil = 2,50 m;
i = 0,0020 m/m; n = 0,030 (concreto); L = 1500 m. [A VALIDAR] levantamento
batimétrico e topográfico do trecho real.

[PREMISSA] Galeria receptora: D = 1,50 m; cota de descarga 6,00 m acima do nível
mínimo de sucção (H_est = 6,00 m); distância horizontal do duto 120 m.
[A VALIDAR] cota do nível máximo admissível da galeria junto à concessionária.

[PREMISSA] Chuva de projeto: i = 90 mm/h (TR = 10 anos), C = 0,75, A = 60 ha.
[A VALIDAR] curvas IDF do município.

## 3. Elementos da camada física (de jusante para montante)

| Elemento | Especificação | Referência |
|---|---|---|
| Grade inclinada de pré-filtragem | Barras de aço inox 304, abertura 25 mm, inclinação 60°, v_approach ≤ 0,600 m/s | docs/08 §4 |
| Pré-triturador lateral | Rotor duplo com motor 3,0 kW, IP68, reversão automática de desbloqueio | bom/bom.csv |
| Bomba submersível axial/mista | Rotor helicoidal, motor blindado IP68, vedação dupla SiC/SiC | docs/02 |
| Duto de recalque | Aço carbono D = 0,800 m, L = 120 m, curva 90° raio longo | docs/08 §5 |
| Válvula de retenção | Borboleta com contrapeso, amortecida, K = 2,5 | bom/bom.csv |
| LEDs de status IP67 | Verde/âmbar/vermelho visível da via, modulados por EST-x | firmware/hydrikall_main.st |
| Caixa de controle | CLP + VFD na parede superior do canal, IP54, eletroduto blindado | docs/03 |

## 4. Escoamento de aproximação

[ESTIMATIVA] v_approach = Q / (B · h) = 1,125 / (8,00 · 2,50) = 0,563 m/s ≤ 0,600 m/s —
atende ao limite de pré-filtragem. Na cheia extrema (Q = 1,50 m³/s) a grade passa a
operar com vertedouro de alívio lateral (lâmina adicional ≤ 0,150 m).

## 5. Interface com a galeria receptora

- Descarga submersa com tromba terminal a 0,500 m acima do fundo da galeria,
  evitando recirculação e vedando contra retrofluxo com a válvula de retenção.
- Modulação de vazão pelo teto de descarga (SET-QMAX) definido pelo motor de
  regras de nuvem (docs/07), respeitando a capacidade residual da galeria.
- Intertravamento hidráulico: se nível da galeria > 85% da altura útil, o CLP
  reduz a frequência do VFD para 30 Hz mínimo e alarme AL-05 é emitido.

## Critérios de aceite

- v_approach ≤ 0,600 m/s demonstrada para Q de projeto.
- H_est, perdas e ponto de operação fechados em docs/08 com memória de cálculo.
- Submergência mínima ≥ 2,5·D_suc e ≥ 0,500 m (ABNT NBR 12214:2020 — VERIFICAR EDIÇÃO VIGENTE).
- Nenhum caminho de água da torre para a via sem passar por grade + triturador.
