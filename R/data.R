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
"zonas_od"
