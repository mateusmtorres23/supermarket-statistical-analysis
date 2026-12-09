source("dados_estudo_caso.R")

# ===============================================================
# Item (a) — Análise conceitual documentada em saidas/03_etapa3.md

# ===============================================================
# Item (b) — Diferenças pareadas (Centro - Heliópolis), média e desvio padrão
d <- cesta_centro - cesta_heliopolis
d

n_pares <- length(d)
d_barra <- mean(d)
s_d <- sd(d)

n_pares; d_barra; s_d
summary(d)

# ===============================================================
# Item (c) — Teste t pareado bilateral (alpha = 0,05)
teste_t_precos <- t.test(
  x = cesta_centro,
  y = cesta_heliopolis,
  paired = TRUE,
  alternative = "two.sided",
  conf.level = 0.95
)
teste_t_precos

# Valor crítico bilateral para gl = n - 1 = 11
t_critico_precos <- qt(0.975, df = n_pares - 1)
t_critico_precos
