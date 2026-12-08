# Etapa 2 - Tempo de Espera na Fila do Caixa

------------------------------------------------------------------------

## Item (a): Medidas Descritivas e Diagramas de Caixa (Boxplots)

### Saída do Console R

``` text
> summary(tempo_centro); sd(tempo_centro); var(tempo_centro)
   Min. 1st Qu.  Median    Mean 3rd Qu.    Max. 
   4.40    6.80    7.60    7.46    8.35    9.20 
[1] 1.25573
[1] 1.576857
> summary(tempo_heliopolis); sd(tempo_heliopolis); var(tempo_heliopolis)
   Min. 1st Qu.  Median    Mean 3rd Qu.    Max. 
  3.900   6.475   9.750   9.331  12.450  14.100 
[1] 3.144671
[1] 9.888958
```

### Resumo Numérico (em minutos)

| Loja | n | Mín. | $Q_1$ | Mediana | Média | $Q_3$ | Máx. | $IQR$ | Desvio Padrão ($s$) | Variância ($s^2$) |
|:------|:-----:|:-----:|:-----:|:-----:|:-----:|:-----:|:-----:|:-----:|:-----:|:-----:|
| Centro | 15 | 4,40 | 6,80 | 7,60 | 7,46 | 8,35 | 9,20 | 1,55 | 1,26 | 1,58 |
| Heliópolis | 16 | 3,90 | 6,48 | 9,75 | 9,33 | 12,45 | 14,10 | 5,98 | 3,14 | 9,89 |

### Diagrama de Caixa Comparativo

![Boxplot do Tempo de Espera na Fila do Caixa](../graficos/etapa2_boxplot.png)

### Comparação Descritiva da Dispersão

Os tempos de espera na loja **Heliópolis** apresentam dispersão acentuadamente maior do que na loja **Centro**. Em Heliópolis, o desvio padrão ($3{,}14\ \text{min}$) é cerca de 2,5 vezes superior ao do Centro ($1{,}26\ \text{min}$), a variância amostral ($9{,}89\ \text{min}^2$) supera em mais de 6 vezes a do Centro ($1{,}58\ \text{min}^2$) e a amplitude interquartil ($5{,}98\ \text{min}$ contra $1{,}55\ \text{min}$) confirma visualmente a caixa muito mais alongada no boxplot, com tempos variando de $3{,}90$ a $14{,}10\ \text{min}$. No Centro, o atendimento é mais homogêneo e previsível (concentrado entre $6{,}00$ e $9{,}20\ \text{min}$), registrando apenas um valor discrepante (*outlier*) inferior em $4{,}40\ \text{min}$. Além da maior variabilidade, Heliópolis também exibe tendência central mais elevada tanto na média ($9{,}33$ vs. $7{,}46\ \text{min}$) quanto na mediana ($9{,}75$ vs. $7{,}60\ \text{min}$).

------------------------------------------------------------------------

## Item (b): Teste F para Igualdade de Variâncias

### Saída do Console R

``` text
> teste_f_tempo

    F test to compare two variances

data:  tempo_centro and tempo_heliopolis
F = 0.15946, num df = 14, denom df = 15, p-value = 0.001378
alternative hypothesis: true ratio of variances is not equal to 1
95 percent confidence interval:
 0.05514699 0.47028797
sample estimates:
ratio of variances 
         0.1594563 

> f_inf; f_sup
[1] 0.3390611
[1] 2.891479
```

### Elementos do Teste ($\alpha = 0{,}05$, $gl_1 = 14$, $gl_2 = 15$)

- **Hipóteses:** $H_0: \sigma_1^2 = \sigma_2^2$ contra $H_1: \sigma_1^2 \neq \sigma_2^2$ (teste bilateral), onde $\sigma_1^2$ é a variância populacional do tempo de espera na loja Centro e $\sigma_2^2$ na loja Heliópolis.
- **Estatística observada:** $F_{obs} = 0{,}1595$
- **Valores críticos:** $F_{inf} = 0{,}3391$ (`qf(0.025, 14, 15)`) e $F_{sup} = 2{,}8915$ (`qf(0.975, 14, 15)`)
- **Valor-p:** $0{,}001378$
- **Conclusão:** Como $F_{obs} = 0{,}1595$ está fora do intervalo de não rejeição $[0{,}3391;\ 2{,}8915]$ ($F_{obs} < F_{inf}$) e $\text{valor-p} = 0{,}001378 < \alpha = 0{,}05$, **rejeita-se** $H_0$ ao nível de significância de 5%. Há evidência estatística suficiente de que as variâncias populacionais dos tempos de espera na fila do caixa diferem entre as lojas Centro e Heliópolis; portanto, adota-se o **Teste t de Welch** (variâncias desiguais) no item seguinte.
