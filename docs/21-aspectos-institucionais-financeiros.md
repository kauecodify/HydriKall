# HYDRIKALL — Aspectos Institucionais e Financeiros (F17)

## 1. Modelos de gestão

| Modelo | Vantagens | Pontos de atenção |
|---|---|---|
| Prefeitura (gestão direta) | Controle público, integração com Defesa Civil | Depende de quadro próprio e orçamento |
| Concessionária de drenagem | Escala, padronização, financiamento | Regulação tarifária |
| PPP | Investimento privado, metas de disponibilidade | Complexidade contratual e de licenças |
| O&M terceirizado | Especialização, SLA medido | Contrato com indicadores claros |

[PREMISSA] Modelo recomendado para o piloto: prefeitura (obra) + O&M terceirizado
por 5 anos com metas de disponibilidade (RNF-02) e penalidades. [A VALIDAR decisão institucional].

## 2. Contrato de O&M de longo prazo

- Objeto: operação e manutenção de N estações HYDRIKALL; prazo mínimo 5 anos.
- Indicadores contratuais: disponibilidade, MTBF, MTTR, tempo de resposta a AL-01.
- Remuneração: parcela fixa mensal + bônus/penalidade por disponibilidade.
- Garantias: apólices de RC Operação e equipamentos (docs/20).

## 3. Orçamento de capital (CAPEX) — ordem de grandeza

| Item | Participação típica |
|---|---|
| Civil (poço, base, acessos) | 35% |
| Bomba + motor + dutos + válvulas | 30% |
| Elétrica e automação (quadro, VFD, CLP, sensores) | 20% |
| Nuvem, comissionamento e licenciamento | 10% |
| Contingência | 5% |

Valores absolutos dependem de cotação local e do projeto executivo [A VALIDAR].

## 4. Orçamento de custeio (OPEX) — anual, por estação

| Item | Base de estimativa |
|---|---|
| Energia | P_entrada típica × horas de operação anual [ESTIMATIVA a calibrar com histórico] |
| Equipe O&M | Rateio da estrutura docs/18 §1 |
| Peças e sobressalentes | 2–4% do CAPEX de equipamentos por ano |
| Seguros | Prêmios das apólices docs/20 |
| Resíduos | Coleta e destinação (docs/18 §5) |

## 5. Longo prazo

- Expansão multi-canal: cadastro de novos sites na nuvem sem mudança de arquitetura.
- Economia evitada: registrar custos evitados de alagamento por evento
  (base para decisão de expansão e para a PPP).
- Governança: comitê trimestral prefeitura + operador + Defesa Civil.

## Critérios de aceite

- Contrato de O&M assinado com indicadores e SLA.
- Orçamento de custeio aprovado no orçamento municipal/PPP.
- Modelo de gestão formalizado em instrumento jurídico.
