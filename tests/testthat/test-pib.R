test_that("pib has one row per quarter from 1996 to 2025", {
  expect_s3_class(pib, "tbl_df")
  expect_named(pib, c("data", "indice"))
  expect_false(anyNA(pib))
  expect_s3_class(pib$data, "Date")
  trimestres <- seq(
    as.Date("1996-01-01"),
    as.Date("2025-10-01"),
    by = "quarter"
  )
  expect_equal(pib$data, trimestres)
})

test_that("pib keeps known index values", {
  indice_em <- function(data) pib$indice[pib$data == as.Date(data)]
  expect_equal(indice_em("1996-01-01"), 99.41)
  expect_equal(indice_em("2014-01-01"), 177.03)
  expect_equal(indice_em("2020-04-01"), 153.16)
})
