library(tidyverse)
library(tidymodels)
library(DBI)
library(RSQLite)

# Criando a conexão com o seu caminho específico
con <- dbConnect(RSQLite::SQLite(), "./data/olist.db")

items <- dbReadTable(con, "olist_order_items_dataset")

# Preparando os dados
dados_modelo <- items %>%
  select(price, freight_value) %>%
  drop_na()

# Criando o modelo simples
modelo_lin <- linear_reg() %>%
  set_engine("lm") %>%
  fit(price ~ freight_value, data = dados_modelo)

# Vendo os coeficientes
tidy(modelo_lin)

df_amostra <- dbGetQuery(con, "SELECT price, freight_value 
                                FROM olist_order_items_dataset 
                                LIMIT 1000;")


ggplot(df_amostra, aes(x = price, y = freight_value)) +
  geom_point(alpha = 0.3, color = "steelblue") + # Pontos semi-transparentes
  geom_smooth(method = "lm", color = "red") +   # A "Linha de Tendência" (Regressão)
  labs(title = "Relação Preço vs Frete",
       x = "Preço do Produto (R$)",
       y = "Valor do Frete (R$)") +
  theme_minimal()
