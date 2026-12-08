# HYDRIKALL — Comissionamento e Partida (F13)

## 1. Sequência

1. FAT (fábrica) — docs/12 §2: TC-01 a TC-04 e TC-08, com relatório assinado antes do embarque.
2. Pré-comissionamento em campo: instalação mecânica e elétrica verificada por checklist.
3. SAT — docs/12 §3: TC-05 a TC-07 e TC-09 a TC-12.
4. Comissionamento integrado: operação com regras R1–R6 ativas e nuvem em produção.
5. Partida assistida e operação supervisionada por 30 dias (aceite provisório).

## 2. Procedimentos críticos

### TC-10 — Rotação, alinhamento e linha de base

- Confirmar sentido de rotação com acionamento curto (< 3 s) em modo manual.
- Registrar vibração RMS em 3 pontos (mancal superior, coluna, base) como baseline
  do sistema preditivo (docs/10 §2) e corrente absorvida por frequência.
- Critério: vibração ≤ 2,8 mm/s (ISO 10816 zona A); corrente conforme curva registrada em FAT.

### Partida assistida em diferentes níveis (TC-11)

- Partidas com lâmina em cota baixa (submergência mínima 2,00 m), cota média e cota de alerta.
- Registrar corrente de partida, tempo de rampa (15 s) e estanqueidade das tubulações
  (inspeção visual nas juntas sob pressão por 30 min).

### Intertravamento com a galeria

- Reduzir artificialmente o nível da galeria simulado (via motor de regras em modo
  testes) e verificar atuação de R2/R3: frequência limitada a 30 Hz e AL-05 emitido.

## 3. Critérios de aceite do comissionamento

- Relatórios FAT e SAT assinados pelo fiscal do contratante.
- Checklists de pré-comissionamento 100% preenchidos.
- Pendências classificadas (bloqueante/não bloqueante) com responsável e prazo.
- Aceite provisório após 30 dias de operação assistida sem pendência bloqueante.

## 4. Handover para O&M

Entrega: as-built, manuais do fabricante, credenciais de acesso (via gestão de
segredos, nunca em papel), baseline preditivo, licenças e outorga, e treinamento
da equipe (docs/18 §2 e docs/19 §3).

## Critérios de aceite

- Nenhuma partida antes do FAT aprovado e do checklist elétrico NR-10 concluído.
- Baseline preditivo registrado e carregado no painel (docs/10).
- Pendências bloqueantes zeradas antes do aceite provisório.
