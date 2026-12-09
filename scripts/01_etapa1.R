source("dados_estudo_caso.R")
library(BSDA)

# ===============================================================
# Item (a)
mean(gasto_centro); median(gasto_centro); sd(gasto_centro)
mean(gasto_heliopolis); median(gasto_heliopolis); sd(gasto_heliopolis)

# ===============================================================
# Item (b)
teste_z <- z.test(
  # Dados
  x = gasto_centro,
  y = gasto_heliopolis,
  
  # Desvios padrao conhecidos
  sigma.x = 32, 
  sigma.y = 30,
  
  # Testando a hipotese de MI(x) > MI(y)
  alternative = "greater", 
  
  # 1-(alfa):
  conf.level = 0.95
)
teste_z

z_critico <- qnorm(0.95)
z_critico
# ===============================================================
# Item (c)

# Teste F para igualdade de variâncias (bilateral)
teste_f <- var.test(
  x = gasto_centro,
  y = gasto_heliopolis,
  alternative = "two.sided",
  conf.level = 0.95
)
teste_f

f_critico_inf <- qf(0.025, df1 = 19, df2 = 17)  # cerca inferior (2,5%)
f_critico_sup <- qf(0.975, df1 = 19, df2 = 17)  # cerca superior (97,5%)

f_critico_inf
f_critico_sup
# ===============================================================
# Item (d)
teste_t <- t.test(
  x = gasto_centro,
  y = gasto_heliopolis,
  alternative = "greater",
  var.equal = TRUE,
  conf.level = 0.95
)
teste_t

# Valor crítico da distribuição t 
t_critico <- qt(0.95, df = 36)
t_critico
# ===============================================================
# Item (e)
# Esse item é apenas discursivo e se encontra em saidas/01_etapa1.md
