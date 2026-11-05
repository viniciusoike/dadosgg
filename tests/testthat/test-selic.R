test_that("selic has one row per change in the target", {
  expect_s3_class(selic, "tbl_df")
  expect_named(selic, c("data", "meta"))
  expect_false(anyNA(selic))
  expect_s3_class(selic$data, "Date")
  expect_false(is.unsorted(selic$data, strictly = TRUE))
  expect_true(all(diff(selic$meta) != 0))
})

test_that("selic keeps known changes in the target", {
  meta_em <- function(data) selic$meta[selic$data == as.Date(data)]
  expect_equal(meta_em("2020-08-06"), 2)
  expect_equal(meta_em("2022-08-04"), 13.75)
  expect_equal(meta_em("2025-01-30"), 13.25)
  expect_equal(selic$data[nrow(selic)], as.Date("2025-06-19"))
  expect_equal(selic$meta[nrow(selic)], 15)
})

test_that("selic starts in 2015 and stays in a plausible range", {
  expect_equal(min(selic$data), as.Date("2015-01-01"))
  expect_lte(max(selic$data), as.Date("2025-12-31"))
  expect_true(all(selic$meta >= 2 & selic$meta <= 16))
})
