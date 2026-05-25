# r2.survival — survival analysis for Ardon-R2.
# Mirrors the most-used parts of R's `survival` package
# (Therneau): Surv(), survfit() Kaplan-Meier, log-rank test,
# coxph() Cox proportional-hazards model.

package_name        <- "r2.survival"
package_version     <- "0.0.1"
package_description <- "Survival analysis: Surv(), Kaplan-Meier, log-rank, Cox PH."
package_author      <- "Ardon-R2 contributors"
package_license     <- "AGPL-3.0"
package_exports     <- c("Surv", "survfit", "survdiff", "coxph", "is.Surv")
