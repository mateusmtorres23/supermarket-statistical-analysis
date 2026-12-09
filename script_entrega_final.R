# Estudo de caso em R - Rede de Supermercados Serra Verde
# Na raiz do projeto, execute: Rscript --vanilla script_entrega_final.R
source("dados_estudo_caso.R")
library(BSDA)

cat("\n=== Etapa 1 - Valor gasto por compra ===\n")

# Item (a) - Medidas descritivas por loja
print(rbind(
  Centro = c(media = mean(gasto_centro), mediana = median(gasto_centro),
             desvio_padrao = sd(gasto_centro)),
  Heliópolis = c(media = mean(gasto_heliopolis), mediana = median(gasto_heliopolis),
                 desvio_padrao = sd(gasto_heliopolis))
))

# Item (b) - Teste Z unilateral com desvios populacionais conhecidos
teste_z_gasto <- z.test(
  x = gasto_centro, y = gasto_heliopolis,
  sigma.x = 32, sigma.y = 30, alternative = "greater", conf.level = 0.95
)
z_critico_gasto <- qnorm(0.95)
print(teste_z_gasto)
cat("Valor crítico de Z:", z_critico_gasto, "\n")

# Item (c) - Teste F bilateral de igualdade das variâncias
teste_f_gasto <- var.test(
  x = gasto_centro, y = gasto_heliopolis,
  alternative = "two.sided", conf.level = 0.95
)
f_criticos_gasto <- qf(c(0.025, 0.975), df1 = 19, df2 = 17)
print(teste_f_gasto)
cat("Limites críticos de F:", f_criticos_gasto, "\n")

# Item (d) - Teste t unilateral com variância combinada
teste_t_gasto <- t.test(
  x = gasto_centro, y = gasto_heliopolis,
  alternative = "greater", var.equal = TRUE, conf.level = 0.95
)
t_critico_gasto <- qt(0.95, df = 36)
print(teste_t_gasto)
cat("Valor crítico de t:", t_critico_gasto, "\n")

# Item (e) - Comparação entre os testes Z e t em saidas/01_etapa1.md

cat("\n=== Etapa 2 - Tempo de espera na fila do caixa ===\n")

# Item (a) - Medidas descritivas e boxplot por loja
cat("Centro\n")
print(summary(tempo_centro))
print(c(desvio_padrao = sd(tempo_centro), variancia = var(tempo_centro)))
cat("Heliópolis\n")
print(summary(tempo_heliopolis))
print(c(desvio_padrao = sd(tempo_heliopolis), variancia = var(tempo_heliopolis)))

png("graficos/etapa2_boxplot.png", width = 800, height = 600, res = 120)
boxplot(
  tempo_centro, tempo_heliopolis,
  names = c("Centro", "Heliópolis"),
  main = "Tempo de espera na fila do caixa",
  ylab = "Tempo (minutos)",
  col = c("purple", "lightgray")
)
invisible(dev.off())

# Item (b) - Teste F bilateral de igualdade das variâncias
teste_f_tempo <- var.test(
  x = tempo_centro, y = tempo_heliopolis,
  alternative = "two.sided", conf.level = 0.95
)
f_criticos_tempo <- qf(c(0.025, 0.975), df1 = 14, df2 = 15)
print(teste_f_tempo)
cat("Limites críticos de F:", f_criticos_tempo, "\n")

# Item (c) - Teste t bilateral de Welch
teste_t_tempo <- t.test(
  x = tempo_centro, y = tempo_heliopolis,
  var.equal = FALSE, alternative = "two.sided", conf.level = 0.95
)
t_critico_tempo <- qt(0.975, df = teste_t_tempo$parameter)
print(teste_t_tempo)
cat("Limites críticos de t:", c(-t_critico_tempo, t_critico_tempo), "\n")

# Item (d) - Graus de liberdade de Welch-Satterthwaite
n_tempo_centro <- length(tempo_centro)
n_tempo_heliopolis <- length(tempo_heliopolis)
var_media_centro <- var(tempo_centro) / n_tempo_centro
var_media_heliopolis <- var(tempo_heliopolis) / n_tempo_heliopolis

gl_welch <- (var_media_centro + var_media_heliopolis)^2 / (
  var_media_centro^2 / (n_tempo_centro - 1) +
    var_media_heliopolis^2 / (n_tempo_heliopolis - 1)
)
gl_welch_inteiro <- floor(gl_welch)
t_critico_welch_exato <- qt(0.975, df = gl_welch)
t_critico_welch_inteiro <- qt(0.975, df = gl_welch_inteiro)
cat("Comparação dos limites críticos de Welch por graus de liberdade:\n")
print(rbind(
  exato = c(gl = gl_welch, t_critico = t_critico_welch_exato),
  truncado = c(gl = gl_welch_inteiro, t_critico = t_critico_welch_inteiro)
))

cat("\n=== Etapa 3 - Preços da cesta básica ===\n")

# Item (a) - Justificativa do pareamento em saidas/03_etapa3.md

# Item (b) - Diferenças pareadas e medidas-resumo
diferencas_cesta <- cesta_centro - cesta_heliopolis
n_pares_cesta <- length(diferencas_cesta)
print(setNames(diferencas_cesta, produtos_cesta))
print(c(
  n = n_pares_cesta,
  media = mean(diferencas_cesta),
  desvio_padrao = sd(diferencas_cesta)
))
print(summary(diferencas_cesta))

# Item (c) - Teste t pareado bilateral
teste_t_precos <- t.test(
  x = cesta_centro, y = cesta_heliopolis,
  paired = TRUE, alternative = "two.sided", conf.level = 0.95
)
t_critico_precos <- qt(0.975, df = n_pares_cesta - 1)
print(teste_t_precos)
cat("Limites críticos de t:", c(-t_critico_precos, t_critico_precos), "\n")

cat("\n=== Etapa 4 - Teste A/B do programa de fidelidade ===\n")

# Item (a) - Taxas de adesão e condições da aproximação normal
proporcoes_adesao <- c(A = adesoes_a / n_a, B = adesoes_b / n_b)
diferenca_pp <- 100 * (proporcoes_adesao[["A"]] - proporcoes_adesao[["B"]])
contagens_adesao <- rbind(
  A = c(adesoes = adesoes_a, nao_adesoes = n_a - adesoes_a),
  B = c(adesoes = adesoes_b, nao_adesoes = n_b - adesoes_b)
)

print(proporcoes_adesao)
cat(sprintf("Diferença A - B: %.2f pontos percentuais\n", diferenca_pp))
print(contagens_adesao)
cat("Todas as contagens são pelo menos 5:", all(contagens_adesao >= 5), "\n")

# Item (b) - Teste unilateral de duas proporções sem correção de continuidade
alpha_adesao <- 0.05
teste_adesao <- prop.test(
  x = c(adesoes_a, adesoes_b),
  n = c(n_a, n_b),
  alternative = "greater",
  correct = FALSE,
  conf.level = 1 - alpha_adesao
)
print(teste_adesao)

# O R reporta X² = Z². O sinal de Z segue a diferença entre as taxas.
z_observado_adesao <- sign(diferenca_pp) * sqrt(unname(teste_adesao$statistic))
z_critico_adesao <- qnorm(1 - alpha_adesao)
cat(sprintf("Z observado: %.6f\nZ crítico: %.6f\n",
            z_observado_adesao, z_critico_adesao))
cat("Rejeitar H0 a 5%:", teste_adesao$p.value < alpha_adesao, "\n")

cat("\n=== Etapa 5 - Preço promocional e vendas de frango ===\n")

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
cat("Valor crítico F a 5%:", f_critico_regressao, "\n")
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
cat("Limites críticos:", -t_critico_regressao, "e", t_critico_regressao, "\n")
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
