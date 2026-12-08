# Etapa 1 - Valor Gasto por Compra

------------------------------------------------------------------------

## Item (a): Medidas Descritivas

### Saída do Console R

``` text
> mean(gasto_centro); median(gasto_centro); sd(gasto_centro)
[1] 151.478
[1] 155.7
[1] 29.81151
> mean(gasto_heliopolis); median(gasto_heliopolis); sd(gasto_heliopolis)
[1] 124.2122
[1] 131.3
[1] 31.21579
```

### Resumo Numérico

| Loja       |  n  | Média (R\$) | Mediana (R\$) | Desvio Padrão (R\$) |
|:-----------|:---:|:-----------:|:-------------:|:-------------------:|
| Centro     | 20  |   151,48    |    155,70     |        29,81        |
| Heliópolis | 18  |   124,21    |    131,30     |        31,22        |

### Comparação Descritiva

Na amostra analisada, os clientes da loja **Centro** apresentaram um gasto médio por compra superior ao da loja **Heliópolis** em R\$ 27,27 (R\$ 151,48 contra R\$ 124,21), tendência também confirmada pela mediana (R\$ 155,70 contra R\$ 131,30). Em ambas as unidades, a mediana ficou ligeiramente acima da média, sugerindo uma leve assimetria à esquerda causada por compras de valor mais baixo. Quanto à dispersão, os desvios padrão foram bastante próximos (R\$ 29,81 no Centro e R\$ 31,22 em Heliópolis), indicando variabilidade semelhante nos valores gastos, sendo discretamente maior em Heliópolis.

------------------------------------------------------------------------

## Item (b): Teste Z para Duas Médias ($\sigma$ conhecidos)

### Saída do Console R

``` text
> teste_z

    Two-sample z-Test

data:  gasto_centro and gasto_heliopolis
z = 2.7104, p-value = 0.00336
alternative hypothesis: true difference in means is greater than 0
95 percent confidence interval:
 10.71884       NA
sample estimates:
mean of x mean of y 
 151.4780  124.2122 

> z_critico
[1] 1.644854
```

### Elementos do Teste ($\alpha = 0{,}05$, $\sigma_1 = 32$, $\sigma_2 = 30$)

- **Hipóteses:** $H_0: \mu_1 \le \mu_2$ contra $H_1: \mu_1 > \mu_2$ (teste unilateral à direita), onde $\mu_1$ é o gasto médio populacional na loja Centro e $\mu_2$ na loja Heliópolis.
- **Estatística observada:** $Z_{obs} = 2{,}7104$
- **Valor crítico:** $Z_{crítico} = 1{,}6449$ (`qnorm(0.95)`)
- **Valor-p:** $0{,}00336$
- **Conclusão:** Como $Z_{obs} = 2{,}7104 > Z_{crítico} = 1{,}6449$ e $\text{valor-p} = 0{,}00336 < \alpha = 0{,}05$, **rejeita-se** $H_0$ ao nível de significância de 5%. Há evidência estatística suficiente de que o gasto médio por compra na loja Centro é superior ao da loja Heliópolis (com 95% de confiança, a diferença média é de pelo menos R\$ 10,72 a favor do Centro).

------------------------------------------------------------------------

## Item (c): Teste F para Igualdade de Variâncias

### Saída do Console R

``` text
> teste_f

    F test to compare two variances

data:  gasto_centro and gasto_heliopolis
F = 0.91205, num df = 19, denom df = 17, p-value = 0.8405
alternative hypothesis: true ratio of variances is not equal to 1
95 percent confidence interval:
 0.3463754 2.3412302
sample estimates:
ratio of variances 
         0.9120515 

> f_critico_inf
[1] 0.3895608
> f_critico_sup
[1] 2.63313
```

### Elementos do Teste ($\alpha = 0{,}05$, $gl_1 = 19$, $gl_2 = 17$)

- **Hipóteses:** $H_0: \sigma_1^2 = \sigma_2^2$ contra $H_1: \sigma_1^2 \neq \sigma_2^2$ (teste bilateral), onde $\sigma_1^2$ é a variância populacional do gasto na loja Centro e $\sigma_2^2$ na loja Heliópolis.
- **Estatística observada:** $F_{obs} = 0{,}9121$
- **Valores críticos:** $F_{inf} = 0{,}3896$ (`qf(0.025, 19, 17)`) e $F_{sup} = 2{,}6331$ (`qf(0.975, 19, 17)`)
- **Valor-p:** $0{,}8405$
- **Conclusão:** Como $F_{obs} = 0{,}9121$ está contido no intervalo de não rejeição $[0{,}3896;\ 2{,}6331]$ e $\text{valor-p} = 0{,}8405 > \alpha = 0{,}05$, **não se rejeita** $H_0$ ao nível de significância de 5%. Não há evidência estatística de diferença entre as variâncias populacionais dos gastos das duas lojas; portanto, assume-se igualdade de variâncias (`var.equal = TRUE`) para o Teste t do item seguinte.

------------------------------------------------------------------------

## Item (d): Teste t para Duas Médias ($\sigma$ desconhecidos, variâncias iguais)

### Saída do Console R

``` text
> teste_t

    Two Sample t-test

data:  gasto_centro and gasto_heliopolis
t = 2.7531, df = 36, p-value = 0.004596
alternative hypothesis: true difference in means is greater than 0
95 percent confidence interval:
 10.54551      Inf
sample estimates:
mean of x mean of y 
 151.4780  124.2122 

> t_critico
[1] 1.688298
```

### Elementos do Teste ($\alpha = 0{,}05$, $gl = 36$, `var.equal = TRUE`)

- **Hipóteses:** $H_0: \mu_1 \le \mu_2$ contra $H_1: \mu_1 > \mu_2$ (teste unilateral à direita), onde $\mu_1$ é o gasto médio populacional na loja Centro e $\mu_2$ na loja Heliópolis.
- **Estatística observada:** $t_{obs} = 2{,}7531$
- **Valor crítico:** $t_{crítico} = 1{,}6883$ (`qt(0.95, df = 36)`)
- **Valor-p:** $0{,}004596$
- **Conclusão:** Como $t_{obs} = 2{,}7531 > t_{crítico} = 1{,}6883$ e $\text{valor-p} = 0{,}004596 < \alpha = 0{,}05$, **rejeita-se** $H_0$ ao nível de significância de 5%. Mesmo sem assumir os desvios padrão históricos, há evidência estatística suficiente de que o gasto médio por compra na loja Centro é superior ao da loja Heliópolis (com 95% de confiança, a diferença média é de pelo menos R\$ 10,55 a favor do Centro), corroborando o resultado do Teste Z.

------------------------------------------------------------------------

## Item (e): Comparação entre o Teste Z (Item b) e o Teste t (Item d)

### Síntese Comparativa ($\alpha = 0{,}05$, $H_1: \mu_1 > \mu_2$)

| Critério | Item (b) — Teste Z ($\sigma$ conhecidos) | Item (d) — Teste t (variância combinada, $gl = 36$) |
|:-----------------------|:-----------------------|:-----------------------|
| **Estatística observada** | $Z_{obs} = 2{,}7104$ | $t_{obs} = 2{,}7531$ |
| **Valor crítico** | $Z_{crítico} = 1{,}6449$ | $t_{crítico} = 1{,}6883$ |
| **Valor-p** | $0{,}00336$ | $0{,}004596$ |
| **IC 95% (unilateral inferior)** | $[10{,}72;\ +\infty)$ | $[10{,}55;\ +\infty)$ |
| **Decisão** | Rejeita $H_0$ | Rejeita $H_0$ |

### Análise do Impacto

- **Consistência da conclusão:** Ambos os testes levam à mesma decisão estatística — **rejeitar** $H_0$ ao nível de significância de 5%, confirmando evidência suficiente de que o gasto médio na loja Centro é superior ao da loja Heliópolis.
- **Efeito de desconhecer** $\sigma$ (incerteza adicional): No Teste Z, as variâncias populacionais são assumidas como conhecidas a partir de registros históricos ($\sigma_1 = 32$ e $\sigma_2 = 30$). No Teste t, essas variâncias precisam ser estimadas a partir das amostras por meio da variância combinada (validada pelo Teste F do item c). Essa estimação introduz incerteza extra, refletida nas caudas mais pesadas da distribuição $t$ de Student ($gl = 36$).
- **Consequência prática nos números:** Mesmo com $t_{obs} = 2{,}7531$ ligeiramente acima de $Z_{obs} = 2{,}7104$ (já que a variabilidade amostral combinada ficou levemente abaixo dos valores históricos), o Teste t mostrou-se mais conservador: exigiu um valor crítico maior ($1{,}6883$ vs. $1{,}6449$), produziu um valor-p um pouco maior ($0{,}004596$ vs. $0{,}00336$) e um limite inferior de intervalo de confiança ligeiramente mais baixo (R\$ 10,55 vs. R\$ 10,72). Na prática, isso reforça a robustez do resultado, pois a superioridade do ticket médio do Centro se sustenta mesmo sem depender dos parâmetros históricos.
