# Returns calculations. Works on plain numeric vectors OR xts objects
# (when given xts, the returned vector has one fewer element and the
# index is shifted by one period).

returns <- function(prices) {
  n <- length(prices)
  if (n < 2) stop("returns(): need at least 2 prices")
  p_lag  <- prices[1:(n-1)]
  p_curr <- prices[2:n]
  (p_curr - p_lag) / p_lag
}

log_returns <- function(prices) {
  n <- length(prices)
  if (n < 2) stop("log_returns(): need at least 2 prices")
  log(prices[2:n] / prices[1:(n-1)])
}

# Annualized Sharpe ratio. `rf` is the per-period risk-free rate
# (default 0); `periods_per_year` defaults to 252 (trading days).
sharpe <- function(r, rf = 0, periods_per_year = 252) {
  excess <- r - rf
  m <- mean(excess)
  s <- sd(excess)
  sqrt(periods_per_year) * m / s
}

# Maximum drawdown as a positive fraction (e.g. 0.18 = 18%).
max_drawdown <- function(prices) {
  n <- length(prices)
  if (n < 1) return(0)
  peak <- prices[1]
  worst <- 0
  for (i in 2:n) {
    if (prices[i] > peak) peak <- prices[i]
    dd <- (peak - prices[i]) / peak
    if (dd > worst) worst <- dd
  }
  worst
}
