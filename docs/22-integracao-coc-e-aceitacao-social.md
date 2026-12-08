# HYDRIKALL — Integração com o COC e Aceitação Social (F17)

## 1. Integração com o Centro de Operações da Cidade

- Telemetria multi-canal: painel georreferenciado com todas as estações,
  níveis, estados EST-x, alarmes AL-xx e previsão de chuva.
- Dashboards: visão executiva (risco por bacia) e visão operacional (por estação).
- Protocolos de decisão em tempo real:

  | Condição | Ação no COC |
  |---|---|
  | AL-01 em 1 canal | Monitorar; equipe de campo em alerta |
  | AL-01 em 2+ canais | PLANCON ativado; Defesa Civil notificada |
  | R3 ativa (galeria saturada) | Comunicar agência de bacia; registrar evento |
  | Perda de comunicação de estação | Despachar patrulha; LED local indica estado |
- Integração técnica: leitura da API (cloud/api-openapi.yaml) por plataforma
  do COC; autenticação OAuth2; sem duplicação de banco.

## 2. Aceitação social

- Controle de ruído e vibração: medição a 10 m na operação (RNF-05);
  limites conforme legislação municipal [A VALIDAR].
- Interface urbana: LEDs de status visíveis da via (verde/âmbar/vermelho);
  projeto estético compatível com o entorno; sinalização educativa.
- Comunicação com a população: página pública com estado das estações
  (dados agregados, sem dado pessoal — LGPD), aviso prévio de obras, cartilha
  de drenagem urbana.
- Canal de reclamações: protocolo municipal (156 ou equivalente) com SLA de
  resposta e registro de ocorrências no relatório de O&M.

## 3. Critérios de aceite

- Integração com COC validada em operação real com chuva (exercício conjunto).
- Plano de comunicação executado (cartilha, página pública, avisos).
- SLA do canal de reclamações monitorado e relatado.
