# r2.tsfin

Time-series finance helpers built on Ardon-R2's built-in xts support.

## Install

```r
install.packages("r2.tsfin",
                 path   = "devendratandle/Ardon-R2-libraries",
                 subdir = "r2pkg-tsfin")
library(r2.tsfin)
```

## v0.0.1 (this release)

- `returns(prices)` — simple period returns.
- `log_returns(prices)` — continuously-compounded returns.
- `sharpe(r, rf=0, periods_per_year=252)` — annualized Sharpe ratio.
- `max_drawdown(prices)` — peak-to-trough worst drawdown as a fraction.

## Roadmap

- v0.1: rolling volatility, beta to a benchmark, CAPM regression.
- v0.2: GARCH(1,1) volatility forecasting.
- v0.3: simple backtest engine (signal → trades → P&L → metrics).
