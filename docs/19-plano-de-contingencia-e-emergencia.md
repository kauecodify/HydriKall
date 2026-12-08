# HYDRIKALL — Plano de Contingência e Emergência (F15 — PLANCON)

## 1. Cenários de contingência

| Cenário | Ação imediata | Ação de reforço |
|---|---|---|
| Bomba para no pico da chuva | Alarme AL-01/AL-07 no COC; tentar partida em manual (bypass K-102) | Mobilizar bomba móvel de emergência em ≤ 2 h [PREMISSA SLA municipal] |
| Energia falha além da autonomia das baterias (30 min) | COC aciona concessionária; estimativa de tempo de alagamento calculada no painel | Gerador móvel municipal; Defesa Civil alertada |
| Galeria saturada (R3 ativa) | f_max = 30 Hz automaticamente; AL-05 | Redirecionar descarga para piscinão alternativo (regra R4) |
| Grades totalmente obstruídas (AL-08 persistente) | Equipe de campo desce com bloqueio NR-10 | Vertedouro lateral alivia; simulação de nível no painel |
| Comunicação total perdida | Estação opera offline-first; sirene local | Patrulha de campo verifica LED de estado |

## 2. Protocolos com a Defesa Civil

- Gatilho de alerta: AL-01 em 2+ canais ou chuva prevista > 50 mm/h (regra R5).
- Canal de comunicação: integração com o COC (docs/22) e mensagem automática
  ao telefone de plantão da Defesa Civil [A VALIDAR contato e protocolo municipal].
- Árvore de decisão: docs/diagrams/10-arvore-contingencia.mmd.

## 3. Segurança elétrica (NR-10 — VERIFICAR ATUALIZAÇÕES)

- Bloqueio e etiquetagem (LOTO) antes de qualquer intervenção no quadro.
- Aterramento temporário para trabalhos em média/baixa tensão.
- EPIs obrigatórios: luvas, viseira, vestimenta antichama conforme NR-10.
- Capacitação: curso básico NR-10 + complementar para manutenção no sítio alagado.

## 4. Mobilização de bombas móveis

- Conexão rápida tipo garfo/camlock DN300 no poço de sucção para bomba móvel.
- Ponto de energia para gerador móvel (tomada de força intertravada).
- [A VALIDAR] quantidade e localização de bombas móveis municipais.

## Critérios de aceite

- PLANCON aprovado pelo órgão municipal de defesa civil/Proteção e Defesa Civil.
- Simulado semestral realizado com ata e plano de correção.
- Equipe treinada e reciclada anualmente.
