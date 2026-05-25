# Surv() — survival response constructor.
#
# A Surv object pairs a follow-up time with an event indicator.
# It's the input to survfit(), survdiff(), and coxph().
#
#   time   numeric vector — observation duration
#   event  logical or 0/1 — 1 = event observed, 0 = censored
#
# Returns a list of class "Surv" with $time and $event vectors.

Surv <- function(time, event) {
  if (length(time) != length(event)) {
    stop("Surv(): time and event must have the same length")
  }
  # Coerce event to integer 0/1.
  ev <- as.integer(event)
  if (any(is.na(ev)) || any(ev < 0) || any(ev > 1)) {
    stop("Surv(): event must be 0/1 or TRUE/FALSE")
  }
  result <- list(time = time, event = ev)
  # NB: class attribute would need engine support for custom class()
  # dispatch; for now consumers should call is.Surv() explicitly.
  result
}

is.Surv <- function(x) {
  is.list(x) && all(c("time", "event") %in% names(x))
}
