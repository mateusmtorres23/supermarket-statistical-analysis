# Etapa 3 — Preços da Cesta Básica

------------------------------------------------------------------------

## Item (a): Justificativa do Pareamento e Fonte do Pareamento

### Por que as duas amostras devem ser tratadas como pareadas?

As amostras das lojas **Centro** e **Heliópolis** são **dependentes (pareadas)** porque cada observação de uma loja possui correspondência direta, natural e biunívoca (1 para 1) com uma observação específica da outra loja: ambos os preços referem-se exatamente ao **mesmo produto** (mesma categoria e mesma unidade/peso, como Arroz 5 kg, Feijão carioca 1 kg até Charque 500 g), cotados na **mesma data**.

Tratar esses dados como amostras independentes seria estatisticamente inadequado devido à grande heterogeneidade natural entre os itens da cesta básica — por exemplo, o arroz de 5 kg custa cerca de R\$ 27,90 enquanto o sal de 1 kg custa cerca de R\$ 2,49. Em um teste para amostras independentes, essa variabilidade elevada entre produtos diferentes inflaria o erro-padrão e mascararia diferenças sistemáticas de preço entre as duas lojas (que são da ordem de centavos por item). O pareamento controla e elimina o efeito da variação entre produtos ao trabalhar diretamente com as diferenças intrapar ($d_i = x_{\text{Centro}, i} - x_{\text{Heliópolis}, i}$), isolando apenas a diferença atribuível às lojas.

### Fonte do pareamento

A fonte do pareamento é o **próprio produto da cesta básica** (cada um dos 12 itens padronizados em tipo e embalagem), avaliado simultaneamente nas duas lojas em uma **mesma data de cotação**.
