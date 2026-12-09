source("dados_estudo_caso.R")

# Item (a) — Taxas de adesão e condições da aproximação normal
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

# Item (b) — Teste unilateral de duas proporções sem correção de continuidade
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
