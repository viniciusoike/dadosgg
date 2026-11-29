grupos_ipca <- c(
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

test_that("ipca_grupos has one row per month and group from 2012 to 2025", {
  expect_s3_class(ipca_grupos, "tbl_df")
  expect_named(ipca_grupos, c("data", "grupo", "variacao", "peso"))
  expect_false(anyNA(ipca_grupos))
  expect_s3_class(ipca_grupos$data, "Date")
  expect_setequal(ipca_grupos$grupo, grupos_ipca)
  expect_equal(anyDuplicated(ipca_grupos[c("data", "grupo")]), 0)

  meses <- seq(as.Date("2012-01-01"), as.Date("2025-12-01"), by = "month")
  for (nome in grupos_ipca) {
    expect_equal(ipca_grupos$data[ipca_grupos$grupo == nome], meses)
  }
})

test_that("ipca_grupos keeps known monthly rates", {
  variacao_em <- function(data, nome) {
    linha <- ipca_grupos$data == as.Date(data) & ipca_grupos$grupo == nome
    ipca_grupos$variacao[linha]
  }
  expect_equal(variacao_em("2025-01-01", "Alimentação e bebidas"), 0.96)
  expect_equal(variacao_em("2025-01-01", "Habitação"), -3.08)
})

test_that("ipca_grupos weights add up to the headline index", {
  por_mes <- split(ipca_grupos, ipca_grupos$data)
  soma_pesos <- vapply(por_mes, \(m) sum(m$peso), numeric(1))
  expect_true(all(abs(soma_pesos - 100) < 0.01))

  contribuicao <- vapply(
    por_mes,
    \(m) sum(m$variacao * m$peso) / 100,
    numeric(1)
  )
  geral <- ipca$variacao[match(as.Date(names(por_mes)), ipca$data)]
  expect_true(all(abs(contribuicao - geral) < 0.02))
})
