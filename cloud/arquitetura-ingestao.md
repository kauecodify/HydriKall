# HYDRIKALL — Arquitetura de Ingestão (F6)

## 1. Fluxo

Edge (CLP) → buffer local 7 dias → gateway (LoRaWAN primário / LTE-M secundário,
failover automático) → broker MQTT (EMQX cluster, 2+ nós) → serviço de ingestão
(validação de schema, rate limiting, deduplicação) → TimescaleDB.

## 2. Tópicos MQTT

| Tópico | Direção | QoS | Retenção |
|---|---|---|---|
| hydrikall/{site}/telemetry/{tag} | edge→nuvem | 1 | não |
| hydrikall/{site}/state | edge→nuvem | 1 | sim (estado discreto) |
| hydrikall/{site}/alarm | edge→nuvem | 1 | sim |
| hydrikall/{site}/setpoint | nuvem→edge | 1 | sim (último válido, TTL 15 min) |
| hydrikall/{site}/cmd | nuvem→edge | 2 | não |

## 3. Segurança

- TLS mútuo; certificado X.509 por estação emitido pela PKI interna; rotação anual.
- Rate limit por cliente (ex.: 1 msg/s por tag, burst 10).
- Segredos apenas via Vault/KMS; nenhum token no repositório (`${VAR}`, `<TOKEN>`).
- ACL por tópico: uma estação só publica no seu próprio site.

## 4. Carga estimada

[ESTIMATIVA] 1 estação × 13 tags × 1/5 s ≈ 2,6 msg/s; rede de 50 estações ≈ 130 msg/s
— dimensão confortável para broker de 2 nós.

## 5. Politica de dado

- Qualidade do dado (0=ok, 1=degradado, 2=inválido) propagada do filtro de borda.
- Sem dado pessoal na telemetria (LGPD: nenhuma base legal necessária para os endpoints atuais).

## Critérios de aceite

- Tópicos, tags e QoS coerentes com schema-telemetria.sql e api-openapi.yaml.
- Nenhuma credencial real no repositório.
