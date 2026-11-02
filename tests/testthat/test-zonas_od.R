test_that("zonas_od keeps inhabited zones of São Paulo only", {
  expect_s3_class(zonas_od, "tbl_df")
  expect_gt(nrow(zonas_od), 300)
  expect_true(all(zonas_od$populacao > 0))
  expect_false(anyDuplicated(zonas_od$zona) > 0)
})

test_that("zonas_od has the documented columns, without missing values", {
  expect_named(
    zonas_od,
    c(
      "zona",
      "distrito",
      "regiao",
      "centro",
      "populacao",
      "familias",
      "automoveis",
      "empregos",
      "area_ha",
      "renda_familiar",
      "renda_per_capita",
      "automoveis_familia",
      "densidade",
      "pct_superior"
    )
  )
  expect_false(anyNA(zonas_od))
})

test_that("zonas_od columns have the expected types and ranges", {
  expect_type(zonas_od$centro, "logical")
  expect_setequal(
    zonas_od$regiao,
    c(
      "Centro",
      "Centro-Oeste",
      "Centro-Sul",
      "Leste I",
      "Leste II",
      "Norte",
      "Sul"
    )
  )
  expect_true(all(zonas_od$renda_familiar > 0))
  expect_true(all(zonas_od$pct_superior >= 0 & zonas_od$pct_superior <= 100))
})

test_that("automoveis_familia equals automobiles over families", {
  expect_equal(
    zonas_od$automoveis_familia,
    zonas_od$automoveis / zonas_od$familias,
    tolerance = 1e-6
  )
})

test_that("zonas_od reproduces the source table for São Paulo", {
  path <- test_path("..", "..", "data-raw", "table_pod.csv")
  skip_if_not(file.exists(path))

  source_table <- utils::read.csv(path, encoding = "UTF-8")
  keep <- source_table$name_muni == "São Paulo" & source_table$pop > 0
  source_table <- source_table[keep, ]

  expect_equal(zonas_od$zona, source_table$name_zone)
  expect_equal(zonas_od$centro, source_table$is_cbd == 1)
  expect_equal(zonas_od$renda_familiar, source_table$income_avg)
  expect_equal(zonas_od$familias, source_table$fami)
})
