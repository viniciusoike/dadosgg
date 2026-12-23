#' Zonas da Pesquisa Origem e Destino em São Paulo
#'
#' Indicadores socioeconômicos das zonas habitadas da cidade de São Paulo,
#' segundo a Pesquisa Origem e Destino (OD) de 2017. As zonas OD subdividem os
#' distritos e são recortes territoriais definidos pela pesquisa.
#'
#' @format Um tibble com uma linha por zona e as colunas abaixo.
#' \describe{
#'   \item{zona}{Nome da zona OD.}
#'   \item{distrito}{Distrito da zona.}
#'   \item{regiao}{Região da cidade.}
#'   \item{centro}{`TRUE` se a zona fica no centro expandido, delimitado pelo minianel viário.}
#'   \item{populacao}{População estimada.}
#'   \item{familias}{Número de famílias.}
#'   \item{automoveis}{Número de automóveis.}
#'   \item{empregos}{Número de empregos.}
#'   \item{area_ha}{Área em hectares.}
#'   \item{renda_familiar}{Renda familiar média mensal, em reais.}
#'   \item{renda_per_capita}{Renda média mensal por pessoa, em reais.}
#'   \item{automoveis_familia}{Automóveis por família.}
#'   \item{densidade}{Habitantes por hectare.}
#'   \item{pct_superior}{Percentual de pessoas com ensino superior completo.}
#' }
#' @source Companhia do Metropolitano de São Paulo (Metrô), Pesquisa Origem e
#'   Destino: <https://www.metro.sp.gov.br/pesquisa-od/>. Tabela tratada com
#'   <https://github.com/viniciusoike/tidypod>.
#'
#'   Os dados pertencem ao Metrô, que os publica abertamente no portal de
#'   transparência. O pacote redistribui só a tabela agregada por zona, com
#'   atribuição, e a licença MIT do pacote não se aplica a eles. Ao usar a base,
#'   cite a fonte: Metrô, Pesquisa Origem e Destino 2017.
"zonas_od"

#' Consumo de energia elétrica no Brasil
#'
#' Consumo mensal de energia elétrica no Brasil por classe, de janeiro de 2005
#' a dezembro de 2025.
#'
#' @format Um tibble com uma linha por mês e classe e as colunas abaixo.
#' \describe{
#'   \item{data}{Primeiro dia do mês.}
#'   \item{classe}{Classe de consumo: `Comercial`, `Industrial` ou `Residencial`.}
#'   \item{consumo_gwh}{Consumo no mês, em GWh.}
#' }
#' @source Banco Central do Brasil, Sistema Gerenciador de Séries Temporais,
#'   séries 1402, 1403 e 1404: <https://www3.bcb.gov.br/sgspub/>.
"energia"

#' Meta da taxa Selic
#'
#' Meta da taxa Selic definida pelo Copom, de 2015 a 2025. Cada linha marca o
#' início da vigência de uma nova meta, e a primeira linha traz a meta em vigor
#' em 1º de janeiro de 2015.
#'
#' @format Um tibble com uma linha por mudança na meta e as colunas abaixo.
#' \describe{
#'   \item{data}{Data em que a meta passou a valer.}
#'   \item{meta}{Meta da taxa Selic, em % ao ano.}
#' }
#' @source Banco Central do Brasil, Sistema Gerenciador de Séries Temporais,
#'   série 432: <https://www3.bcb.gov.br/sgspub/>.
"selic"

#' Inflação medida pelo IPCA
#'
#' Variação mensal do Índice Nacional de Preços ao Consumidor Amplo (IPCA), de
#' janeiro de 1980 a dezembro de 2025, e um número-índice que acumula essas
#' variações.
#'
#' @format Um tibble com uma linha por mês e as colunas abaixo.
#' \describe{
#'   \item{data}{Primeiro dia do mês.}
#'   \item{variacao}{Variação do IPCA no mês, em %.}
#'   \item{indice}{Número-índice do IPCA, com dezembro de 1979 = 100.}
#' }
#' @source IBGE, Sistema Nacional de Índices de Preços ao Consumidor, obtido
#'   no Banco Central do Brasil, Sistema Gerenciador de Séries Temporais, série
#'   433: <https://www3.bcb.gov.br/sgspub/>. O número-índice é calculado a partir
#'   da série.
"ipca"

#' Inflação por grupo do IPCA
#'
#' Variação mensal e peso de cada um dos nove grupos do Índice Nacional de
#' Preços ao Consumidor Amplo (IPCA), de janeiro de 2012 a dezembro de 2025.
#' A soma das variações ponderadas pelos pesos se aproxima da variação do
#' índice geral, disponível em [ipca].
#'
#' @format Um tibble com uma linha por mês e grupo e as colunas abaixo.
#' \describe{
#'   \item{data}{Primeiro dia do mês.}
#'   \item{grupo}{Grupo do IPCA, como `Alimentação e bebidas` ou `Transportes`.}
#'   \item{variacao}{Variação dos preços do grupo no mês, em %.}
#'   \item{peso}{Peso do grupo no índice geral no mês, em %.}
#' }
#' @source IBGE, Sistema Nacional de Índices de Preços ao Consumidor, tabelas
#'   1419 (2012 a 2019) e 7060 (desde 2020) do Sidra:
#'   <https://sidra.ibge.gov.br/pesquisa/snipc/ipca/tabelas>.
"ipca_grupos"

#' PIB trimestral do Brasil
#'
#' Número-índice de volume do Produto Interno Bruto (PIB) a preços de mercado, com
#' ajuste sazonal, do primeiro trimestre de 1996 ao quarto trimestre de 2025. O
#' índice acompanha o PIB real, já descontada a inflação.
#'
#' @format Um tibble com uma linha por trimestre e as colunas abaixo.
#' \describe{
#'   \item{data}{Primeiro dia do trimestre.}
#'   \item{indice}{Número-índice de volume, encadeado, com média de 1995 = 100.}
#' }
#' @source IBGE, Sistema de Contas Nacionais Trimestrais, obtido no Banco
#'   Central do Brasil, Sistema Gerenciador de Séries Temporais, série 22109:
#'   <https://www3.bcb.gov.br/sgspub/>.
"pib"
