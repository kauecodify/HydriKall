# HYDRIKALL — Arquitetura de Nuvem (F6 — Entregável D2)

## 1. Visão geral

Camada 4 — Orquestração Central: ingestão MQTT, TSDB, motor de regras
multi-canal, API e painel preditivo. Diagrama: docs/diagrams/07-topologia-nuvem.mmd.

## 2. Ingestão (cloud/arquitetura-ingestao.md)

- Broker MQTT (EMQX ou Mosquitto), TLS mútuo com certificado por estação.
- Tópico por estação e por tag: `hydrikall/<site>/telemetry/<tag>`; QoS 1;
  mensagens retidas apenas para estado discreto (EST-x, alarmes).
- Rate limiting por cliente; autenticação por certificado X.509 emitido
  pela PKI interna; segredos em Vault/KMS (placeholders `${VAR}`, `<TOKEN>`).

## 3. TSDB (cloud/schema-telemetria.sql)

TimescaleDB com hypertable `telemetry` (time, tag, value, quality, site),
retenção bruta 180 dias, downsampling contínuo para 1 min (2 anos) e
1 h (10 anos). Índice por (tag, time DESC).

## 4. Motor de regras multi-canal (cloud/regras-intertravamento.yaml)

- Consulta nível da galeria/piscinão receptor e modula SET-QMAX por canal.
- Bloqueia potência máxima quando o receptor está saturando (> 85%).
- Prioriza canais críticos (hospitais, vias arteriais) por ranking configurável.
- Evita transferir extravasamento para outro ponto da cidade: avaliação de
  impacto a jusante antes de qualquer aumento de setpoint.

## 5. API (cloud/api-openapi.yaml)

- GET /telemetry, GET /stations/{id}/state, POST /stations/{id}/setpoints,
  POST /stations/{id}/commands (com confirmação de execução e trilha de
  auditoria em tabela `audit_log`).
- Autenticação OAuth2 client-credentials; autorização por escopo.

## 6. Painel preditivo

Séries de vibração (ISO 10816), temperatura, umidade da câmara de óleo, horas
de operação, ciclos de partida e tendência de eficiência (docs/10).

## 7. OTA de firmware

Assinatura digital, dupla partição com rollback automático, janela de
manutenção configurável (default: terça 02:00–04:00, sem chuva prevista).

## 8. Segurança e LGPD

TLS mútuo em toda a cadeia; menor privilégio por serviço; segredos em
Vault/KMS; nenhum dado pessoal armazenado nos endpoints de telemetria
(conformidade LGPD — VERIFICAR AVALIAÇÃO DE IMPACTO QUANDO HOUVER DADO PESSOAL).

## Critérios de aceite

- Schema, regras YAML e OpenAPI coerentes com os tópicos MQTT e tags da tag list.
- Nenhuma credencial real no repositório.
- Toda mutação (setpoint/comando) auditada com usuário, horário e justificativa.
