# Etapa 4 - Teste A/B do programa de fidelidade

A Rede Serra Verde sorteou 800 clientes, com 400 em cada grupo.

## Item (a) - Taxas de adesão e aproximação normal

| Grupo | Adesões ($n\hat{p}$) | Não adesões ($n(1-\hat{p})$) | Taxa de adesão |
|----|---:|---:|---:|
| A - Convite verbal | $400 \times 0{,}23 = 92$ | $400 \times 0{,}77 = 308$ | 23% |
| B - Folheto | $400 \times 0{,}17 = 68$ | $400 \times 0{,}83 = 332$ | 17% |

A diferença observada foi de **6 pontos percentuais** a favor do convite verbal.

As quatro contagens são maiores ou iguais a 5, atendendo ao critério de tamanho para a aproximação normal.

## Item (b) - Teste Z unilateral para duas proporções

### Hipóteses

$p_A$ é a proporção de adesão com convite verbal, e $p_B$ é a proporção de adesão com folheto.

- $H_0: p_A \leq p_B$
- $H_1: p_A > p_B$

O teste foi feito sem correção de continuidade e calcula o valor-p sob a igualdade $p_A = p_B$.

### Resultado

| Medida             |    Valor |
|--------------------|---------:|
| Z observado        | 2,121320 |
| Z crítico a 5%     | 1,644854 |
| Valor-p unilateral |  0,01695 |

O R reporta $X^2 = 4{,}5$. Como a taxa de A foi maior que a de B, o Z observado é a raiz positiva de $X^2$. O Z crítico vem de `qnorm(0.95)`.

### Conclusão

Rejeitamos $H_0$ porque o Z observado supera o Z crítico e o valor-p é menor que 0,05.

Ao nível de significância de 5%, há evidência de que o convite verbal no caixa gera uma taxa de adesão maior que a entrega de folheto.

### Saída do R

Resultados gerados pelo [script da etapa 4](../scripts/04_etapa4.R).

``` text
    2-sample test for equality of proportions without continuity
    correction

data:  c(adesoes_a, adesoes_b) out of c(n_a, n_b)
X-squared = 4.5, df = 1, p-value = 0.01695
alternative hypothesis: greater
95 percent confidence interval:
 0.01360755 1.00000000
sample estimates:
prop 1 prop 2
  0.23   0.17

Z observado: 2.121320
Z crítico: 1.644854
Rejeitar H0 a 5%: TRUE
```
