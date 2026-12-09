source("dados_estudo_caso.R")

# Item (a) - Preço promocional e quantidade vendida por semana
x <- preco_frango
y <- qtd_frango

png("graficos/etapa5_dispersao.png", width = 800, height = 600, res = 120)
plot(
  x, y,
  main = "Preço promocional e vendas de frango na loja Centro",
  xlab = "Preço promocional (R$/kg)",
  ylab = "Quantidade vendida por semana (kg)",
  pch = 19
)
invisible(dev.off())

# Item (b) - Correlação linear de Pearson
cat("Correlação de Pearson:\n")
print(cor(x, y, method = "pearson"))

# Item (c) - Regressão linear simples
modelo <- lm(y ~ x)
resumo_modelo <- summary(modelo)
cat("\nCoeficientes do modelo:\n")
print(coef(modelo))

# Item (d) - R², ANOVA e decomposição da variação
anova_modelo <- anova(modelo)
sqr <- anova_modelo["x", "Sum Sq"]
sqe <- anova_modelo["Residuals", "Sum Sq"]
sqt <- sqr + sqe
variancia_residual <- anova_modelo["Residuals", "Mean Sq"]
f_critico_regressao <- qf(0.95, anova_modelo["x", "Df"], df.residual(modelo))

cat("\nTabela ANOVA:\n")
print(anova_modelo)
cat("Valor critico F a 5%:", f_critico_regressao, "\n")
cat("\nMedidas do ajuste:\n")
print(c(
  R2 = resumo_modelo$r.squared,
  SQR = sqr,
  SQE = sqe,
  SQT = sqt,
  variancia_residual = variancia_residual
))

# Item (e) - Testes t bilaterais dos coeficientes
alpha_regressao <- 0.05
gl_residuais <- df.residual(modelo)
t_critico_regressao <- qt(1 - alpha_regressao / 2, df = gl_residuais)
testes_coeficientes <- resumo_modelo$coefficients[, c("t value", "Pr(>|t|)")]

cat("\nTestes t dos coeficientes:\n")
print(testes_coeficientes)
cat("Graus de liberdade:", gl_residuais, "\n")
cat("Limites criticos:", -t_critico_regressao, "e", t_critico_regressao, "\n")
cat("Rejeitar H0 a 5% por coeficiente:\n")
print(testes_coeficientes[, "Pr(>|t|)"] < alpha_regressao)

# Item (f) - Quantidade semanal estimada a R$ 12,00/kg
quantidade_estimada <- predict(modelo, newdata = data.frame(x = 12))
cat(sprintf("\nQuantidade estimada a R$ 12,00/kg: %.2f kg por semana\n",
            quantidade_estimada))

# Item (g) - Resíduos em função dos valores ajustados
png("graficos/etapa5_residuos.png", width = 800, height = 600, res = 120)
plot(
  fitted(modelo), residuals(modelo),
  main = "Resíduos da regressão",
  xlab = "Quantidade semanal ajustada (kg)",
  ylab = "Resíduo (kg)",
  pch = 19
)
abline(h = 0, lty = 2)
invisible(dev.off())

# Item (h) - Discussão da extrapolação em saidas/05_etapa5.md
