# pfoliokitr 0.1.1

* Fixed: `metrics()` and `relative_metrics()` treated the annual risk-free rate as a
  per-period rate, which produced large negative Sharpe ratios. It is now converted
  to the return frequency.
* Fixed: `metrics()` converts log returns to simple returns before annualising
  return, Sharpe, Sortino, Calmar and drawdown. Max drawdown values therefore differ
  from 0.1.0.
* Fixed: the Sortino ratio is no longer multiplied by 100, and it is now annualised.
* `relative_metrics()` now computes alpha on excess returns, so `rf` is used.
* New optional `scale` argument in both functions (default 252, daily data).
