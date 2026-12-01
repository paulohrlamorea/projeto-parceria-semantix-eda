# 📦 Análise do Impacto Logístico na Satisfação e Recompra no E-commerce Brasileiro

Projeto desenvolvido para a parceria **Semantix**, demonstrando como a análise exploratória de dados (EDA) e a visualização estratégica solucionam gargalos reais de operação logística e retenção de clientes no varejo digital.

---

## 📊 Dashboard Interativo (Looker Studio)
🔗 **[Acesse o Painel Interativo no Looker Studio](COLE_AQUI_O_LINK_PUBLICO_DO_SEU_LOOKER_STUDIO)**

*(Dica: após abrir o link no Looker Studio, clique em **Compartilhar > Qualquer pessoa com o link pode ver** e substitua o link acima).*

---

## 1. Coleta de Dados

### 1.1 Problemática Abordada
O crescimento acelerado do comércio eletrônico brasileiro pressionou a infraestrutura de entregas, especialmente em rotas interestaduais de longa distância (Sudeste/Sul para Norte/Nordeste) e em modais econômicos. O descumprimento do prazo prometido no checkout gera quebra de expectativa, avaliações negativas e perda de retenção (churn).

### 1.2 Fontes de Dados Públicas e Não Confidenciais
1. **Brazilian E-Commerce Public Dataset (Olist / Kaggle):** Base pública estruturada (`.csv` / SQL) com registros reais anonimizados de marketplaces brasileiros (datas de compra, aprovação, entrega estimada/real, frete, categoria e notas de avaliação de 1 a 5). Coleta via download direto / Kaggle API.
2. **Portal Brasileiro de Dados Abertos (ANTT / IBGE):** Indicadores públicos de infraestrutura logística, malha rodoviária e densidade socioeconômica por UF. Coleta via `dados.gov.br` e API REST do IBGE.
3. **Consumidor.gov.br (SENACON):** Bases abertas mensais com indicadores públicos de reclamações e prazos de solução por transportadora.

### 1.3 Estrutura da Base Tratada (`/data/base_dados_eda_limpa.csv`)
A amostra consolidada contém **300 pedidos** estruturados em 15 atributos: `ID Pedido`, `Data Compra`, `Mês Compra`, `UF`, `Região`, `Categoria`, `Transportadora`, `Valor Pedido (R$)`, `Valor Frete (R$)`, `Prazo Estimado (Dias)`, `Dias Reais Entrega`, `Diferença Dias (Atraso)`, `Status Entrega`, `Nota Satisfação (1-5)` e `Recompra 90 Dias`.

---

## 2. Modelagem e Análise Exploratória (EDA)

A modelagem e a exploração dos dados foram conduzidas de forma integrada em **Excel Online**, **SQL** (`/sql/analise_exploratoria.sql`), **Python/Pandas** (`/notebooks/EDA_Logistica_Semantix.ipynb`) e **Looker Studio**:

* **Limpeza e Padronização:** Verificação de integridade de chaves, formatação monetária (`R$`) e padronização temporal (`YYYY-MM-DD`).
* **Engenharia de Variáveis:**
  * `Diferença Dias (Atraso) = Dias Reais Entrega - Prazo Estimado (Dias)`
  * `Status Entrega = "Atrasado" se Diferença > 0, senão "No Prazo"`
  * Flags binárias (`Atrasado_Flag` e `Recompra_Flag`) para cálculo de correlação estatística.
* **Análise Descritiva e Correlação:** Cruzamento multidimensional por Região Geográfica, Transportadora e Status de Entrega, além da matriz de correlação de Pearson (`r = -0.767` entre dias de atraso e nota de satisfação).

---

## 3. Principais Conclusões e Recomendações

### 3.1 Achados da Análise
* **Visão Geral da Operação:** Foram analisados **300 pedidos**, totalizando **R$ 66,324.61** em receita (GMV), com taxa geral de atraso de **17.0%**, nota média de satisfação de **4.10/5,00** e taxa média de recompra de **56.7%**.
* **Impacto Direto na Satisfação (CSAT):** Pedidos entregues **No Prazo** alcançam nota média de **4.61**, enquanto pedidos **Atrasados** despencam para **1.63** (correlação negativa forte de **-0.767**).
* **Destruição da Retenção (Recompra em 90 dias):** Clientes que recebem seus pedidos no prazo apresentam taxa de recompra de **66.3%**, contra apenas **9.8%** entre os clientes que sofreram atraso.
* **Gargalo Regional e de Modal:** As regiões Norte e Nordeste concentram as maiores taxas de atraso e fretes proporcionalmente mais elevados, agravados pelo modal econômico (*Correios PAC*).

### 3.2 Plano de Ação Recomendado
1. **Recalibração Dinâmica de Prazo no Checkout:** Adicionar margem de segurança (+2 dias úteis) na estimativa exibida para rotas críticas (Norte/Nordeste) em envios econômicos, alinhando a expectativa do cliente antes da compra.
2. **Roteirização Inteligente de Transportadoras:** Migrar pedidos de maior ticket médio de modais econômicos lentos para transportadoras expressas/regionais sempre que o custo incremental do frete for inferior a 4% da margem do pedido.
3. **Régua de Comunicação Proativa (D-1):** Disparar alertas automáticos via WhatsApp/e-mail com rastreamento atualizado e cupom preventivo assim que o monitoramento logístico detectar risco de atraso antes do vencimento do SLA.

---

## 📁 Estrutura do Repositório
```text
├── README.md                                          # Documentação completa (Coleta, Modelagem e Conclusões)
├── data/
│   ├── Projeto_Parceria_Semantix_EDA_Dashboard.xlsx   # Planilha completa (Documentação, Base EDA, Dashboard e Scripts)
│   └── base_dados_eda_limpa.csv                       # Base tratada conectada ao Looker Studio
├── notebooks/
│   └── EDA_Logistica_Semantix.ipynb                   # Notebook Jupyter com limpeza, estatística e correlação
└── sql/
    └── analise_exploratoria.sql                       # Consultas SQL analíticas de agregação e KPIs
```
