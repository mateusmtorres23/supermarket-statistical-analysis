# Etapa 1 — Valor Gasto por Compra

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
