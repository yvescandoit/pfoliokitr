test_that("metrics() Sharpe reconciles with return, vol and rf", {
  set.seed(42)
  r <- xts::xts(rnorm(1000, 0.0006, 0.013), order.by = as.Date("2021-01-04") + 0:999)
  m <- metrics(r, rf = 0.05)
  expected <- ((1 + m$ann_return / 100) / 1.05 - 1) / (m$ann_volatility / 100)
  expect_equal(m$sharpe_ratio, expected, tolerance = 0.02)
})

test_that("relative_metrics() matches a regression on excess returns", {
  set.seed(1)
  d  <- as.Date("2021-01-04") + 0:999
  b  <- xts::xts(rnorm(1000, 0.0004, 0.010), order.by = d)
  s  <- xts::xts(0.0002 + 1.2 * as.numeric(b) + rnorm(1000, 0, 0.005), order.by = d)
  rp <- 1.04^(1 / 252) - 1
  out <- relative_metrics(s, b, rf = 0.04)
  fit <- lm(I(as.numeric(s) - rp) ~ I(as.numeric(b) - rp))
  expect_equal(out$beta,  unname(coef(fit)[2]), tolerance = 1e-6)
  expect_equal(out$alpha, unname(coef(fit)[1]) * 252 * 100, tolerance = 1e-6)
})
