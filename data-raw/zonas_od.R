# Build `zonas_od` from the São Paulo Origin-Destination survey table.
# table_pod.csv was built with viniciusoike/tidypod and copied from
# restateinsight/posts/tutorial-ggplot2/table_pod.csv (last changed there in
# 55e40ea9 2025-08-18). Run from the package root.

library(dplyr)

import::from(here, here)
import::from(readr, read_csv)
import::from(usethis, use_data)

# Import -------------------------------------------------------------------

pod <- read_csv(here("data-raw", "table_pod.csv"), show_col_types = FALSE)

# Clean --------------------------------------------------------------------

.cols_rename <- c(
  zona = "name_zone",
  distrito = "name_district",
  regiao = "name_region",
  populacao = "pop",
  familias = "fami",
  automoveis = "cars",
  empregos = "jobs",
  renda_familiar = "income_avg",
  renda_per_capita = "income_pc",
  automoveis_familia = "car_rate",
  densidade = "pop_density",
  pct_superior = "prop_educ_superior"
)

zonas_od <- pod |>
  filter(name_muni == "São Paulo", pop > 0) |>
  rename(all_of(.cols_rename)) |>
  mutate(centro = is_cbd == 1) |>
  select(
    zona,
    distrito,
    regiao,
    centro,
    populacao,
    familias,
    automoveis,
    empregos,
    area_ha,
    renda_familiar,
    renda_per_capita,
    automoveis_familia,
    densidade,
    pct_superior
  )

# Export -------------------------------------------------------------------

use_data(zonas_od, overwrite = TRUE, compress = "xz")
