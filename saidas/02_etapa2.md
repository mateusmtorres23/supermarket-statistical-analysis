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

------------------------------------------------------------------------

## Item (c): Teste t de Welch para Igualdade de Médias

### Saída do Console R

``` text
> teste_t_tempo

    Welch Two Sample t-test

data:  tempo_centro and tempo_heliopolis
t = -2.2004, df = 19.919, p-value = 0.03974
alternative hypothesis: true difference in means is not equal to 0
95 percent confidence interval:
 -3.64561945 -0.09688055
sample estimates:
mean of x mean of y 
  7.46000   9.33125 

> t_critico
[1] 2.086506
```

### Elementos do Teste ($\alpha = 0{,}05$, $gl = 19{,}919$, variâncias desiguais)

- **Hipóteses:** $H_0: \mu_1 = \mu_2$ contra $H_1: \mu_1 \neq \mu_2$ (teste bilateral), onde $\mu_1$ é o tempo médio populacional de espera na loja Centro e $\mu_2$ na loja Heliópolis.
- **Estatística observada:** $t_{obs} = -2{,}2004$
- **Valores críticos:** $t_{crit} = \pm 2{,}0865$ (`qt(0.975, df = 19.919)`)
- **Valor-p:** $0{,}03974$ (IC 95% para $\mu_1 - \mu_2$: $[-3{,}6456;\ -0{,}0969]$)
- **Conclusão:** Como $t_{obs} = -2{,}2004$ está fora da região de não rejeição $[-2{,}0865;\ 2{,}0865]$ ($|t_{obs}| > 2{,}0865$) e $\text{valor-p} = 0{,}03974 < \alpha = 0{,}05$, **rejeita-se** $H_0$ ao nível de significância de 5%. Há evidência estatística suficiente de que os tempos médios de espera na fila do caixa diferem entre as duas lojas, sendo o tempo médio estimado maior em Heliópolis ($9{,}33\ \text{min}$) do que no Centro ($7{,}46\ \text{min}$).

------------------------------------------------------------------------

## Item (d): Graus de Liberdade de Welch ($\nu$) e Comparação do Valor Crítico

### Saída do Console R

``` text
> nu
[1] 19.91913
> floor(nu)
[1] 19
> t_crit_exato; t_crit_inteiro
[1] 2.086506
[1] 2.093024
```

### Por que $\nu$ não é um número inteiro?

No teste $t$ de Student clássico (variâncias iguais), os graus de liberdade resultam de uma soma inteira ($gl = n_1 + n_2 - 2$). No **teste** $t$ de Welch (variâncias desiguais), a distribuição da estatística de teste é aproximada pela **fórmula de Welch–Satterthwaite**, que pondera os graus de liberdade pelos erros-padrão amostrais ($s_1^2/n_1$ e $s_2^2/n_2$):

$$\nu = \frac{\left(\frac{s_1^2}{n_1} + \frac{s_2^2}{n_2}\right)^2}{\frac{(s_1^2 / n_1)^2}{n_1 - 1} + \frac{(s_2^2 / n_2)^2}{n_2 - 1}} \approx 19{,}9191$$

Como a expressão combina variâncias amostrais contínuas em uma razão algébrica, o resultado raramente é um número inteiro.

### Comparação dos Valores Críticos ($\alpha = 0{,}05$, bilateral)

| Critério | Graus de liberdade ($gl$) | Valor crítico ($\pm t_{crit}$) | Decisão frente a $\|t_{obs}\| = 2{,}2004$ |
|:-----------------|:----------------:|:----------------:|:----------------:|
| $\nu$ exato (R / Welch) | $19{,}9191$ | $\pm 2{,}0865$ | Rejeita $H_0$ |
| Parte inteira ($\lfloor \nu \rfloor$, tabela) | $19$ | $\pm 2{,}0930$ | Rejeita $H_0$ |

Truncar $\nu$ para a parte inteira ($19$) **aumenta levemente** o valor crítico (de $2{,}0865$ para $2{,}0930$), pois menos graus de liberdade deixam as caudas da distribuição $t$ ligeiramente mais pesadas — o que torna o critério de tabela mais conservador. Ainda assim, como $|t_{obs}| = 2{,}2004$ supera ambos os limites críticos, **a decisão do Item (c) não muda**: continua-se rejeitando $H_0$ ao nível de 5%.
