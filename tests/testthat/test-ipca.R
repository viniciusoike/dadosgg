test_that("ipca has one row per month from 1980 to 2025", {
  expect_s3_class(ipca, "tbl_df")
  expect_named(ipca, c("data", "variacao", "indice"))
  expect_false(anyNA(ipca))
  expect_s3_class(ipca$data, "Date")
  expect_equal(nrow(ipca), 552)
  expect_equal(min(ipca$data), as.Date("1980-01-01"))
  expect_equal(max(ipca$data), as.Date("2025-12-01"))
  expect_false(is.unsorted(ipca$data, strictly = TRUE))
})

test_that("ipca keeps known monthly rates", {
  variacao_em <- function(data) ipca$variacao[ipca$data == as.Date(data)]
  expect_equal(variacao_em("1990-03-01"), 82.39)
  expect_equal(variacao_em("1994-06-01"), 47.43)
  expect_equal(variacao_em("1994-07-01"), 6.84)
})

test_that("ipca indice compounds the monthly rates from a base of 100", {
  indice_esperado <- 100 * cumprod(1 + ipca$variacao / 100)
  expect_equal(ipca$indice, indice_esperado)
  anual <- function(ano) {
    meses <- ipca$variacao[format(ipca$data, "%Y") == ano]
    100 * (prod(1 + meses / 100) - 1)
  }
  expect_equal(anual("1993"), 2477.15, tolerance = 1e-4)
  expect_equal(anual("2015"), 10.67, tolerance = 1e-3)
})
