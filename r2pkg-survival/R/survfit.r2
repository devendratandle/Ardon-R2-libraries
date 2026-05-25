# survfit() — Kaplan-Meier non-parametric survival estimator.
#
# Computes S(t) = P(T > t) using the product-limit formula:
#   S(t_i) = S(t_{i-1}) * (1 - d_i/n_i)
# where d_i events occur at distinct event time t_i out of n_i at risk.
#
# Usage:   fit <- survfit(Surv(time, event))
# Returns: list with $time, $n.risk, $n.event, $surv (S(t)), $std.err
#                    (Greenwood's formula).

survfit <- function(s) {
  if (!is.Surv(s)) stop("survfit(): input must come from Surv()")

  t <- s$time
  e <- s$event
  n <- length(t)

  # Order by time ascending.
  ord <- order(t)
  t   <- t[ord]
  e   <- e[ord]

  # Distinct event times.
  ev_times <- unique(t[e == 1])

  surv     <- rep(0, length(ev_times))
  n.risk   <- rep(0, length(ev_times))
  n.event  <- rep(0, length(ev_times))
  std.err  <- rep(0, length(ev_times))

  S    <- 1.0
  varS <- 0.0
  for (i in seq_along(ev_times)) {
    ti <- ev_times[i]
    n_i <- sum(t >= ti)
    d_i <- sum(t == ti & e == 1)
    S <- S * (1 - d_i / n_i)
    varS <- varS + d_i / (n_i * (n_i - d_i))
    surv[i]    <- S
    n.risk[i]  <- n_i
    n.event[i] <- d_i
    std.err[i] <- S * sqrt(varS)
  }

  list(time = ev_times, n.risk = n.risk, n.event = n.event,
       surv = surv, std.err = std.err)
}
