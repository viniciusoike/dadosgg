# Build `ipca_grupos` from the IBGE SIDRA API. IPCA groups and weights come
# from table 1419 (2012-2019) and table 7060 (2020 onwards). The window is
# fixed so that a new run only changes the data when the source revises it.
# Run from the package root.

library(dplyr)

import::from(jsonlite, fromJSON)
import::from(purrr, map, list_rbind)
import::from(stringr, str_remove)
import::from(tibble, as_tibble)
import::from(tidyr, pivot_wider)
import::from(usethis, use_data)

# Import -------------------------------------------------------------------

# Variable 63 is the monthly change and 66 the monthly weight. The codes in
# classification 315 are the nine IPCA groups.
.codigos_grupos <- c(7170, 7445, 7486, 7558, 7625, 7660, 7712, 7766, 7786)

get_sidra <- function(tabela, periodo) {
  url <- paste0(
    "https://apisidra.ibge.gov.br/values/t/",
    tabela,
    "/n1/all/v/63,66/p/",
    periodo,
    "/c315/",
    paste(.codigos_grupos, collapse = ",")
  )
  # The first row holds the column labels.
  valores <- fromJSON(url) |>
    as_tibble() |>
    slice(-1)
  return(valores)
}

.janelas <- list(
  list(tabela = 1419, periodo = "201201-201912"),
  list(tabela = 7060, periodo = "202001-202512")
)

ipca_grupos_raw <- .janelas |>
  map(\(janela) get_sidra(janela$tabela, janela$periodo)) |>
  list_rbind()

# Clean --------------------------------------------------------------------

ipca_grupos <- ipca_grupos_raw |>
  mutate(
    data = as.Date(paste0(D3C, "01"), format = "%Y%m%d"),
    grupo = str_remove(D4N, "^\\d+\\."),
    variavel = recode_values(
      D2C,
      "63" ~ "variacao",
      "66" ~ "peso",
      unmatched = "error"
    ),
    valor = as.numeric(V),
    .keep = "none"
  ) |>
  pivot_wider(names_from = variavel, values_from = valor) |>
  select(data, grupo, variacao, peso) |>
  arrange(grupo, data)

# Check --------------------------------------------------------------------

# Every month must have one row for each of the nine groups, under these names.
.grupos <- c(
  "Alimentação e bebidas",
  "Habitação",
  "Artigos de residência",
  "Vestuário",
  "Transportes",
  "Saúde e cuidados pessoais",
  "Despesas pessoais",
  "Educação",
  "Comunicação"
)
meses <- seq(as.Date("2012-01-01"), as.Date("2025-12-01"), by = "month")
grade <- tidyr::expand_grid(data = meses, grupo = .grupos)

stopifnot(
  !anyNA(ipca_grupos),
  nrow(ipca_grupos) == nrow(grade),
  nrow(anti_join(grade, ipca_grupos, join_by(data, grupo))) == 0
)

# Export -------------------------------------------------------------------

use_data(ipca_grupos, overwrite = TRUE, compress = "xz")
