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
