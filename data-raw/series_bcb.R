# Build `energia`, `selic`, `ipca` and `pib` from the Central Bank of Brazil time
# series system (SGS). The window is fixed so that a new run only changes the
# data when the source revises it. Run from the package root.

library(dplyr)

import::from(jsonlite, fromJSON)
import::from(purrr, imap, map, list_rbind)
import::from(tibble, as_tibble)
import::from(usethis, use_data)

# Import -------------------------------------------------------------------

get_sgs <- function(id, from, to) {
  url <- paste0(
    "https://api.bcb.gov.br/dados/serie/bcdata.sgs.",
    id,
    "/dados?formato=json&dataInicial=",
    format(as.Date(from), "%d/%m/%Y"),
    "&dataFinal=",
    format(as.Date(to), "%d/%m/%Y")
  )
  series <- fromJSON(url) |>
    as_tibble() |>
    mutate(
      data = as.Date(data, format = "%d/%m/%Y"),
      valor = as.numeric(valor)
    )
  return(series)
}

.ids_energia <- c(Comercial = 1402, Residencial = 1403, Industrial = 1404)

energia_raw <- .ids_energia |>
  imap(\(id, classe) {
    get_sgs(id, "2005-01-01", "2025-12-31") |>
      mutate(classe = classe)
  }) |>
  list_rbind()

# The API limits daily series to a ten-year window, so the target comes in two parts.
.janelas_selic <- list(
  c("2015-01-01", "2019-12-31"),
  c("2020-01-01", "2025-12-31")
)

selic_raw <- .janelas_selic |>
  map(\(janela) get_sgs(432, janela[1], janela[2])) |>
  list_rbind()

ipca_raw <- get_sgs(433, "1980-01-01", "2025-12-31")

pib_raw <- get_sgs(22109, "1996-01-01", "2025-12-31")

# Clean --------------------------------------------------------------------

energia <- energia_raw |>
  rename(consumo_gwh = valor) |>
  select(data, classe, consumo_gwh) |>
  arrange(classe, data)

selic <- selic_raw |>
  arrange(data) |>
  rename(meta = valor) |>
  filter(meta != lag(meta, default = -1))

# The index compounds the monthly rates, with December 1979 = 100.
ipca <- ipca_raw |>
  arrange(data) |>
  rename(variacao = valor) |>
  mutate(indice = 100 * cumprod(1 + variacao / 100))

pib <- pib_raw |>
  arrange(data) |>
  rename(indice = valor)

# Export -------------------------------------------------------------------

use_data(energia, selic, ipca, pib, overwrite = TRUE, compress = "xz")
