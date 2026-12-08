source("dados_estudo_caso.R")

# ===============================================================
# Item (a)
summary(tempo_centro); sd(tempo_centro); var(tempo_centro)
summary(tempo_heliopolis); sd(tempo_heliopolis); var(tempo_heliopolis)

png("graficos/etapa2_boxplot.png", width = 800, height = 600, res = 120)
boxplot(
  tempo_centro, tempo_heliopolis,
  names = c("Centro", "Heliópolis"),
  main = "Tempo de espera na fila do caixa",
  ylab = "Tempo (minutos)",
  col = c("purple", "lightgray") 
)
dev.off()
# ===============================================================
# Item (b)
teste_f_tempo <- var.test(
  x = tempo_centro,
  y = tempo_heliopolis,
  alternative = "two.sided",
  conf.level = 0.95
)
teste_f_tempo

f_inf <- qf(0.025, df1 = 14, df2 = 15)
f_sup <- qf(0.975, df1 = 14, df2 = 15)
f_inf; f_sup

dev.off()
# ===============================================================
# Item (c)
teste_t_tempo <- t.test(
  x = tempo_centro,
  y = tempo_heliopolis,
  var.equal = FALSE,
  alternative = "two.sided",
  conf.level = 0.95
)
teste_t_tempo

t_critico <- qt(0.975, df = teste_t_tempo$parameter)
t_critico

