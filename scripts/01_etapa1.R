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

