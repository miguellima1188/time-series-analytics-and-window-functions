# 📈 Engenharia Analítica - Semana 5: Séries Temporais e Modelagem

## 📌 Objetivo
O foco desta semana foi a análise de fluxo temporal e a introdução à modelagem estatística. Aprendemos a calcular métricas acumuladas e a investigar relações de causa e efeito entre variáveis de negócio.

## 🛠️ Tecnologias e Técnicas
- **SQL (Window Functions):** Uso do comando `OVER` e `ROWS BETWEEN` para cálculos de faturamento acumulado e médias móveis.
- **R (Regressão Linear):** Implementação do primeiro modelo preditivo com `tidymodels` para entender a relação entre Preço e Frete.
- **Estatística:** Interpretação de coeficientes e linhas de tendência em gráficos de dispersão.

---

## 🔍 Desafios Técnicos Superados

### 1. Funções de Janela (SQL)
Diferente do agrupamento tradicional, as Window Functions permitiram manter o detalhe das transações enquanto calculamos o contexto (ex: quanto já vendemos até este momento do mês).

### 2. Análise de Correlação (R)
Através do `geom_smooth(method = "lm")`, validamos visualmente que existe uma correlação positiva entre o valor do produto e o custo logístico, sugerindo que o frete da Olist possui componentes variáveis significativos.

---

## 💡 Insights Gerados
* **Suavização de Dados:** A média móvel foi identificada como a métrica ideal para reportar faturamento diário, eliminando o ruído de sazonalidade semanal (baixa de vendas aos finais de semana).
* **Predição Simples:** O modelo de regressão linear serve como base para identificar anomalias: produtos com frete muito acima da linha de tendência podem indicar erros de cubagem no cadastro.

---

## 📂 Entregáveis
- [x] Query de Faturamento Acumulado (Soma Móvel).
- [x] Gráfico de Dispersão com Linha de Regressão.
- [x] Definição de Variável Dependente (Y) e Independente (X).