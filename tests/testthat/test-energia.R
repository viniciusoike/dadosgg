test_that("energia has one row per month and class", {
  expect_s3_class(energia, "tbl_df")
  expect_named(energia, c("data", "classe", "consumo_gwh"))
  expect_false(anyNA(energia))
  expect_setequal(energia$classe, c("Comercial", "Industrial", "Residencial"))
  expect_equal(anyDuplicated(energia[c("data", "classe")]), 0)
  expect_equal(nrow(energia), 3 * 12 * 21)
})

test_that("energia keeps every class in ascending monthly order", {
  months <- seq(as.Date("2005-01-01"), as.Date("2025-12-01"), by = "month")
  for (class_name in unique(energia$classe)) {
    expect_equal(energia$data[energia$classe == class_name], months)
  }
})

test_that("energia covers full years, in GWh", {
  expect_s3_class(energia$data, "Date")
  expect_equal(min(energia$data), as.Date("2005-01-01"))
  expect_equal(max(energia$data), as.Date("2025-12-01"))
  expect_true(all(format(energia$data, "%d") == "01"))
  expect_true(all(energia$consumo_gwh > 1000 & energia$consumo_gwh < 30000))
})
