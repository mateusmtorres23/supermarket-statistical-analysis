source("dados_estudo_caso.R")

# ===============================================================
# Item (a) — Análise conceitual documentada em saidas/03_etapa3.md

# ===============================================================
# Item (b) — Diferenças pareadas (Centro - Heliópolis), média e desvio padrão
d <- preco_centro - preco_heliopolis
d

n_pares <- length(d)
d_barra <- mean(d)
s_d <- sd(d)

n_pares; d_barra; s_d
summary(d)