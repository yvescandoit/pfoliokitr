#' Compute standalone performance metrics for a return series
#'
#' @param ret An xts object of daily log returns.
#' @param rf Daily risk-free rate.
#' @param scale Return periods per year (default 252 for daily data).
#'
#' @return An object of class `portfolio_metrics` with annualised return,
#'   annualised volatility, Sharpe, Sortino, Calmar, max drawdown,
#'   skewness, and excess kurtosis.
#' @export
#' @examples
#' set.seed(1)
#' dates <- as.Date("2024-01-01") + 0:251
#' ret <- xts::xts(rnorm(252, 0.0005, 0.01), order.by = dates)
#' metrics(ret, 0.05)


metrics <- function(ret, rf, scale = 252) {
  rf_per_period <- (1 + rf)^(1 / scale) - 1   # annual rf -> same frequency as ret
  simple <- exp(ret) - 1                       # log returns -> simple returns

  result <- list(
    ann_return     = as.numeric(PerformanceAnalytics::Return.annualized(simple, scale = scale)) * 100,
    ann_volatility = as.numeric(stats::sd(ret)) * sqrt(scale) * 100,
    sharpe_ratio   = as.numeric(PerformanceAnalytics::SharpeRatio.annualized(
      simple, Rf = rf_per_period, scale = scale)),
    sortino_ratio  = as.numeric(PerformanceAnalytics::SortinoRatio(
      simple, MAR = rf_per_period)) * sqrt(scale),
    calmar_ratio   = as.numeric(PerformanceAnalytics::CalmarRatio(simple, scale = scale)),
    max_drawdown   = as.numeric(PerformanceAnalytics::maxDrawdown(simple)) * 100,
    skewness       = as.numeric(PerformanceAnalytics::skewness(ret)),
    kurtosis       = as.numeric(PerformanceAnalytics::kurtosis(ret))
  )
  structure(result, class = "portfolio_metrics")
}

#' Compute metrics relative to a benchmark
#'
#' @param ret,bench xts objects of daily log returns (need not be
#'   pre-aligned — this function aligns them internally via
#'   `aligned_returns()`).
#' @param rf Daily risk-free rate.
#' @param scale Return periods per year (default 252 for daily data)
#'
#' @return An object of class `portfolio_metrics` with `beta` and
#'   annualised `alpha` (%).
#' @export
#' @examples
#' dates <- as.Date("2024-01-01") + 0:251
#' bench <- xts::xts(rnorm(252, 0.0005, 0.01), order.by = dates)
#' ret <- xts::xts(1.2 * as.numeric(bench) + rnorm(252, 0, 0.005), order.by = dates)
#' relative_metrics(ret, bench, 0.05)

relative_metrics <- function(ret, bench, rf, scale = 252) {
  aligned <- aligned_returns(ret, bench)
  x <- as.numeric(aligned$x)
  y <- as.numeric(aligned$y)

  rf_per_period <- (1 + rf)^(1 / scale) - 1
  xe <- x - rf_per_period      # stock excess return
  ye <- y - rf_per_period      # benchmark excess return

  beta  <- stats::cov(xe, ye) / stats::var(ye)
  alpha <- (mean(xe) - beta * mean(ye)) * scale * 100

  structure(list(beta = beta, alpha = alpha), class = "portfolio_metrics")
}
