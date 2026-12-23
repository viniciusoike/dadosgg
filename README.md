# dadosgg

O dadosgg guarda as bases de dados usadas nos exemplos do livro de ggplot2 da EKIO Academy. As bases já vêm limpas e documentadas, então o leitor não precisa baixar nem tratar nada.

**Em desenvolvimento.** O pacote ainda tem poucas bases, e elas podem mudar.

## Instalação

```r
# install.packages("pak")
pak::pak("viniciusoike/dadosgg")
```

## Exemplo

```r
library(ggplot2)
library(dadosgg)

ggplot(zonas_od, aes(x = renda_familiar, y = automoveis_familia)) +
  geom_point()
```

Cada base traz a fonte na página de ajuda, como `?zonas_od`. Os scripts que geram as bases ficam em `data-raw/`.

## Fontes e licença

A licença MIT vale para o código do pacote. Os dados pertencem às fontes públicas que os produzem, e o pacote os redistribui com atribuição. Ao usar uma base, cite a fonte indicada na página de ajuda.

- `zonas_od`: Companhia do Metropolitano de São Paulo (Metrô), Pesquisa Origem e Destino 2017. O pacote traz só a tabela agregada por zona.
- `energia`, `selic`, `ipca` e `pib`: Banco Central do Brasil, Sistema Gerenciador de Séries Temporais.
- `ipca_grupos`: IBGE, Sidra.
