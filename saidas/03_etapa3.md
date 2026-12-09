# Etapa 3 — Preços da Cesta Básica

------------------------------------------------------------------------

## Item (a): Justificativa do Pareamento e Fonte do Pareamento

### Por que as duas amostras devem ser tratadas como pareadas?

As amostras das lojas **Centro** e **Heliópolis** são **dependentes (pareadas)** porque cada observação de uma loja possui correspondência direta, natural e biunívoca (1 para 1) com uma observação específica da outra loja: ambos os preços referem-se exatamente ao **mesmo produto** (mesma categoria e mesma unidade/peso, como Arroz 5 kg, Feijão carioca 1 kg até Charque 500 g), cotados na **mesma data**.

Tratar esses dados como amostras independentes seria estatisticamente inadequado devido à grande heterogeneidade natural entre os itens da cesta básica — por exemplo, o arroz de 5 kg custa cerca de R\$ 27,90 enquanto o sal de 1 kg custa cerca de R\$ 2,49. Em um teste para amostras independentes, essa variabilidade elevada entre produtos diferentes inflaria o erro-padrão e mascararia diferenças sistemáticas de preço entre as duas lojas (que são da ordem de centavos por item). O pareamento controla e elimina o efeito da variação entre produtos ao trabalhar diretamente com as diferenças intrapar ($d_i = x_{\text{Centro}, i} - x_{\text{Heliópolis}, i}$), isolando apenas a diferença atribuível às lojas.

### Fonte do pareamento

A fonte do pareamento é o **próprio produto da cesta básica** (cada um dos 12 itens padronizados em tipo e embalagem), avaliado simultaneamente nas duas lojas em uma **mesma data de cotação**.

------------------------------------------------------------------------

## Item (b): Diferenças Pareadas ($d_i$), Média ($\bar{d}$) e Desvio Padrão ($s_D$)

### Saída do Console R

``` text
> d
 [1]  0.41  0.20  0.19  0.41 -0.20  0.30  0.20  0.10  0.20  0.10 -0.10  0.51
> n_pares; d_barra; s_d
[1] 12
[1] 0.1933333
[1] 0.2053526
> summary(d)
   Min. 1st Qu.  Median    Mean 3rd Qu.    Max. 
-0.2000  0.1000  0.2000  0.1933  0.3275  0.5100 
```

### Tabela de Diferenças por Produto ($d_i = x_{\text{Centro}, i} - x_{\text{Heliópolis}, i}$)

| Produto | Centro (R$) | Heliópolis (R$) | Diferença $d_i$ (R\$) |   |
|:---|:--:|:--:|:--:|
| Arroz (5 kg) | 27,90 | 27,49 | $+0{,}41$ |
| Feijão carioca (1 kg) | 8,49 | 8,29 | $+0{,}20$ |
| Açúcar cristal (2 kg) | 9,98 | 9,79 | $+0{,}19$ |
| Café (250 g) | 16,90 | 16,49 | $+0{,}41$ |
| Óleo de soja (900 mL) | 7,99 | 8,19 | $-0{,}20$ |
| Leite integral (1 L) | 5,79 | 5,49 | $+0{,}30$ |
| Farinha de mandioca (1 kg) | 6,49 | 6,29 | $+0{,}20$ |
| Macarrão (500 g) | 4,29 | 4,19 | $+0{,}10$ |
| Margarina (500 g) | 9,49 | 9,29 | $+0{,}20$ |
| Flocão de milho (500 g) | 2,99 | 2,89 | $+0{,}10$ |
| Sal (1 kg) | 2,49 | 2,59 | $-0{,}10$ |
| Charque (500 g) | 24,90 | 24,39 | $+0{,}51$ |

### Medidas Resumo das Diferenças ($n = 12$)

- **Soma das diferenças (**$\sum d_i$): $\text{R\$ } 2{,}32$
- **Média das diferenças (**$\bar{d}$): $\text{R\$ } 0{,}1933$ (aprox. $\text{R\$ } 0{,}19$ por produto)
- **Desvio padrão das diferenças (**$s_D$): $\text{R\$ } 0{,}2054$ (aprox. $\text{R\$ } 0{,}21$)

Em 10 dos 12 produtos cotados, o preço na loja **Centro** foi superior ao de **Heliópolis** (com destaque para o charque, $+0{,}51$, e para arroz e café, $+0{,}41$); apenas o óleo de soja ($-0{,}20$) e o sal ($-0{,}10$) saíram mais baratos no Centro. Na média amostral, os itens da cesta custaram cerca de **R\$ 0,19 a mais** no Centro.

------------------------------------------------------------------------

## Item (b): Diferenças Pareadas ($d_i$), Média ($\bar{d}$) e Desvio Padrão ($s_D$)

### Saída do Console R

``` text
> d
 [1]  0.41  0.20  0.19  0.41 -0.20  0.30  0.20  0.10  0.20  0.10 -0.10  0.51
> n_pares; d_barra; s_d
[1] 12
[1] 0.1933333
[1] 0.2053526
> summary(d)
   Min. 1st Qu.  Median    Mean 3rd Qu.    Max. 
-0.2000  0.1000  0.2000  0.1933  0.3275  0.5100 
```

### Tabela de Diferenças por Produto ($d_i = x_{\text{Centro}, i} - x_{\text{Heliópolis}, i}$)

| Produto | Centro (R$) | Heliópolis (R$) | Diferença $d_i$ (R\$) |   |
|:---|:--:|:--:|:--:|
| Arroz (5 kg) | 27,90 | 27,49 | $+0{,}41$ |
| Feijão carioca (1 kg) | 8,49 | 8,29 | $+0{,}20$ |
| Açúcar cristal (2 kg) | 9,98 | 9,79 | $+0{,}19$ |
| Café (250 g) | 16,90 | 16,49 | $+0{,}41$ |
| Óleo de soja (900 mL) | 7,99 | 8,19 | $-0{,}20$ |
| Leite integral (1 L) | 5,79 | 5,49 | $+0{,}30$ |
| Farinha de mandioca (1 kg) | 6,49 | 6,29 | $+0{,}20$ |
| Macarrão (500 g) | 4,29 | 4,19 | $+0{,}10$ |
| Margarina (500 g) | 9,49 | 9,29 | $+0{,}20$ |
| Flocão de milho (500 g) | 2,99 | 2,89 | $+0{,}10$ |
| Sal (1 kg) | 2,49 | 2,59 | $-0{,}10$ |
| Charque (500 g) | 24,90 | 24,39 | $+0{,}51$ |

### Medidas Resumo das Diferenças ($n = 12$)

- **Soma das diferenças (**$\sum d_i$): $\text{R\$ } 2{,}32$
- **Média das diferenças (**$\bar{d}$): $\text{R\$ } 0{,}1933$ (aprox. $\text{R\$ } 0{,}19$ por produto)
- **Desvio padrão das diferenças (**$s_D$): $\text{R\$ } 0{,}2054$ (aprox. $\text{R\$ } 0{,}21$)

Em 10 dos 12 produtos cotados, o preço na loja **Centro** foi superior ao de **Heliópolis** (com destaque para o charque, $+0{,}51$, e para arroz e café, $+0{,}41$); apenas o óleo de soja ($-0{,}20$) e o sal ($-0{,}10$) saíram mais baratos no Centro. Na média amostral, os itens da cesta custaram cerca de **R\$ 0,19 a mais** no Centro.

------------------------------------------------------------------------

## Item (b): Diferenças Pareadas ($d_i$), Média ($\bar{d}$) e Desvio Padrão ($s_D$)

### Saída do Console R

``` text
> d
 [1]  0.41  0.20  0.19  0.41 -0.20  0.30  0.20  0.10  0.20  0.10 -0.10  0.51
> n_pares; d_barra; s_d
[1] 12
[1] 0.1933333
[1] 0.2053526
> summary(d)
   Min. 1st Qu.  Median    Mean 3rd Qu.    Max. 
-0.2000  0.1000  0.2000  0.1933  0.3275  0.5100 
```

### Tabela de Diferenças por Produto ($d_i = x_{\text{Centro}, i} - x_{\text{Heliópolis}, i}$)

| Produto | Centro (R$) | Heliópolis (R$) | Diferença $d_i$ (R\$) |   |
|:---|:--:|:--:|:--:|
| Arroz (5 kg) | 27,90 | 27,49 | $+0{,}41$ |
| Feijão carioca (1 kg) | 8,49 | 8,29 | $+0{,}20$ |
| Açúcar cristal (2 kg) | 9,98 | 9,79 | $+0{,}19$ |
| Café (250 g) | 16,90 | 16,49 | $+0{,}41$ |
| Óleo de soja (900 mL) | 7,99 | 8,19 | $-0{,}20$ |
| Leite integral (1 L) | 5,79 | 5,49 | $+0{,}30$ |
| Farinha de mandioca (1 kg) | 6,49 | 6,29 | $+0{,}20$ |
| Macarrão (500 g) | 4,29 | 4,19 | $+0{,}10$ |
| Margarina (500 g) | 9,49 | 9,29 | $+0{,}20$ |
| Flocão de milho (500 g) | 2,99 | 2,89 | $+0{,}10$ |
| Sal (1 kg) | 2,49 | 2,59 | $-0{,}10$ |
| Charque (500 g) | 24,90 | 24,39 | $+0{,}51$ |

### Medidas Resumo das Diferenças ($n = 12$)

- **Soma das diferenças (**$\sum d_i$): $\text{R\$ } 2{,}32$
- **Média das diferenças (**$\bar{d}$): $\text{R\$ } 0{,}1933$ (aprox. $\text{R\$ } 0{,}19$ por produto)
- **Desvio padrão das diferenças (**$s_D$): $\text{R\$ } 0{,}2054$ (aprox. $\text{R\$ } 0{,}21$)

Em 10 dos 12 produtos cotados, o preço na loja **Centro** foi superior ao de **Heliópolis** (com destaque para o charque, $+0{,}51$, e para arroz e café, $+0{,}41$); apenas o óleo de soja ($-0{,}20$) e o sal ($-0{,}10$) saíram mais baratos no Centro. Na média amostral, os itens da cesta custaram cerca de **R\$ 0,19 a mais** no Centro.
