
<!-- README.md is generated from README.Rmd. Please edit that file -->

# pfoliokitr

<!-- badges: start -->
<!-- badges: end -->

pfoliokitr is a small toolkit for fetching stock price data, computing
returns, and evaluating performance and risk for stocks and benchmarks.
Built on top of `quantmod`, `PerformanceAnalytics`, and `xts`.

## Installation

You can install the development version of pfoliokitr like so:

``` r
devtools::install_github("yvescandoit/pfoliokitr")
```

## Example

This is a basic example which shows you how to solve a common problem:

``` r
library(pfoliokitr)

lly <- tckr_data("LLY", from = "2021-04-01")
spy <- tckr_data("SPY", from = "2021-04-01")

lly_ret <- log_ret(lly)
spy_ret <- log_ret(spy)

rf <- 0.05
metrics(lly_ret, rf)
#> 
#> =====  =====
#> Annualised return   : +43.45%
#> Annualised Vol      : 32.13%
#> Sharpe Ratio        : 1.134
#> Sortino Ratio       : 1.760
#> Calmar Ratio        : 1.260
#> Max Drawdown        : 34.48%
#> Skewness            : 0.2476
#> Excess Kurtosis     : 7.7151
relative_metrics(lly_ret, spy_ret, rf = rf)
#> 
#> =====  =====
#> Beta vs Benchmark   : 0.553
#> Alpha (annualised)  : +27.79%
```

## What’s included

- **`tckr_data()`** — fetch adjusted close prices for a ticker
- **`log_ret()`** — compute daily log returns
- **`aligned_returns()`** — align two return series on shared dates
- **`metrics()`** — annualised return, volatility, Sharpe, Sortino,
  Calmar, max drawdown, skewness, kurtosis
- **`risk_metrics()`** — VaR / CVaR, switchable between historical,
  Gaussian, and modified (Cornish-Fisher) methods
- **`bootstrap_returns()`** — block bootstrap simulation for multi-day
  risk estimates
- **`relative_metrics()`** — beta and alpha vs. a benchmark
- **`combine_metrics()` / `print()` / `as.data.frame()`** — merge,
  display, and export results

See `vignette("pfoliokitr-walkthrough")` for a full walkthrough.
