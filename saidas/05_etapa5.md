# Etapa 5 - Preço promocional e vendas de frango

A análise usa 12 semanas de vendas da loja Centro, com preços de R\$ 9,90 a R\$ 13,90 por kg. Os resultados foram gerados pelo [script da etapa 5](../scripts/05_etapa5.R).

## Item (a) - Diagrama de dispersão

![Dispersão do preço promocional e da quantidade semanal de frango vendida na loja Centro](../graficos/etapa5_dispersao.png)

Os pontos seguem de perto uma tendência aproximadamente linear e descendente. Nas semanas com preços maiores, a quantidade vendida tendeu a ser menor.

## Item (b) - Correlação de Pearson

O coeficiente de Pearson foi $r = -0{,}9857$. O sinal indica uma relação inversa, e a magnitude, próxima de 1, indica uma associação linear muito forte.

## Item (c) - Regressão linear simples

A equação ajustada foi $\hat{y} = 689{,}6124 - 28{,}4410x$, com $x$ em R\$/kg e $\hat{y}$ em kg por semana.

Na faixa de preços observada, um aumento de R\$ 1,00 por kg está associado a **28,44 kg a menos na quantidade semanal estimada**. O intercepto é 689,6124 kg e corresponde, na equação, a um preço igual a zero, fora da faixa observada.

## Item (d) - Coeficiente de determinação e ANOVA

O modelo apresentou $R^2 = 0{,}9715$. O ajuste linear com o preço explica cerca de **97,15%** da variação observada na quantidade semanal vendida.

| Fonte de variação | Graus de liberdade | Soma de quadrados (kg²) | Quadrado médio (kg²) | Estatística F | Valor-p |
|----|---:|---:|---:|---:|---:|
| Regressão | 1 | 13.887,9791 | 13.887,9791 | 341,2804 | 4,6564 × 10⁻⁹ |
| Resíduos | 10 | 406,9375 | 40,6938 |  |  |
| Total | 11 | 14.294,9167 |  |  |  |

A soma de quadrados total (SQT) é a soma da parcela da regressão (SQR) e da parcela residual (SQE). A variância residual estimada é o quadrado médio dos resíduos, **40,6938 kg²**.

O teste F da ANOVA avalia $H_0: a = 0$ contra $H_1: a \neq 0$, onde $a$ é a inclinação. Como $F_{\mathrm{obs}} = 341{,}2804$ supera o valor crítico de $4{,}9646$ com 1 e 10 graus de liberdade e o valor-p é menor que 0,05, rejeitamos $H_0$. Há evidência de associação linear entre preço e vendas semanais de frango na loja Centro. O teste t da inclinação no item (e) avalia a mesma hipótese.

## Item (e) - Testes t dos coeficientes

Os dois testes são bilaterais, com nível de significância de 5% e 10 graus de liberdade. Os limites críticos são $-2{,}2281$ e $2{,}2281$.

| Coeficiente | Hipótese nula | Hipótese alternativa | t observado | Valor-p |
|---|---|---|---:|---:|
| Inclinação ($a$) | $H_0: a = 0$ | $H_1: a \neq 0$ | −18,4738 | 4,6564 × 10⁻⁹ |
| Intercepto ($b$) | $H_0: b = 0$ | $H_1: b \neq 0$ | 37,1184 | 4,7953 × 10⁻¹² |

Em ambos os casos, o t observado fica fora dos limites críticos e o valor-p é menor que 0,05.

- **Inclinação:** rejeitamos $H_0$. Há evidência de uma associação linear negativa entre o preço promocional e a quantidade semanal vendida na loja Centro.
- **Intercepto:** rejeitamos $H_0$. Há evidência de que o intercepto difere de zero. Ele representa a quantidade ajustada a preço zero, fora da faixa de preços observada.

## Item (f) - Quantidade estimada a R$ 12,00/kg

Para um preço promocional de R$ 12,00/kg, o modelo estima uma venda média de **348,32 kg por semana** na loja Centro. Esse preço está dentro da faixa observada.

## Item (g) - Resíduos e homocedasticidade

![Resíduos em função dos valores ajustados, com linha horizontal em zero](../graficos/etapa5_residuos.png)

Os resíduos aparecem dos dois lados da linha de zero. Os maiores desvios aparecem perto do meio da faixa ajustada, sem uma abertura ou fechamento progressivo em forma de funil. A inspeção visual dos 12 pontos não indica um padrão claro de variância desigual.

## Item (h) - Extrapolação a R$ 20,00/kg

O preço de R$ 20,00/kg está acima da faixa observada de R$ 9,90 a R$ 13,90/kg. A previsão nesse ponto exigiria supor que as vendas continuam seguindo a mesma tendência linear além dos preços estudados. Como a amostra não contém semanas com preços nessa faixa mais alta, ela não sustenta uma estimativa a R$ 20,00/kg.
