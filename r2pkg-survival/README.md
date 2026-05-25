# r2.survival

Survival analysis for Ardon-R2. Mirrors R's `survival` package (Therneau)
for the most common workflows: time-to-event response objects,
Kaplan-Meier curves, log-rank tests, Cox proportional-hazards models.

## Install

```r
install.packages("r2.survival",
                 path   = "devendratandle/Ardon-R2-libraries",
                 subdir = "r2pkg-survival")
library(r2.survival)
```

## Usage (target API — full impl coming v0.1.0)

```r
# Survival response: 10 subjects, each with follow-up time + event flag.
s <- Surv(time  = c(5,  6,  6,  8, 10, 12, 12, 15, 17, 21),
          event = c(1,  1,  0,  1,  0,  1,  0,  1,  1,  0))

# Kaplan-Meier (works in v0.0.1):
fit <- survfit(s)
print(fit)         # step-wise S(t) with confidence band

# Two-group log-rank (v0.1.0):
survdiff(s, group = c(rep("A", 5), rep("B", 5)))

# Cox proportional hazards (v0.1.0):
coxph(s, x = data.frame(age = c(...), dose = c(...)))
```

## Status

| Function | v0.0.1 (scaffold) | v0.1.0 (target) |
|---|---|---|
| `Surv()` | implemented | implemented |
| `is.Surv()` | implemented | implemented |
| `survfit()` (Kaplan-Meier) | implemented | + plotting hook |
| `survdiff()` (log-rank) | stub | implemented |
| `coxph()` | stub | implemented |
