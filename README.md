# Ardon-R2 Libraries

Official addon-package monorepo for [Ardon-R2](https://github.com/devendratandle/Ardon-R2).
Each subdirectory `r2pkg-<name>/` is one self-contained addon you can install with:

```r
install.packages("r2.<name>",
                 path   = "devendratandle/Ardon-R2-libraries",
                 subdir = "r2pkg-<name>")
```

Examples:

```r
install.packages("r2.survival", path = "devendratandle/Ardon-R2-libraries", subdir = "r2pkg-survival")
install.packages("r2.tsfin",    path = "devendratandle/Ardon-R2-libraries", subdir = "r2pkg-tsfin")
install.packages("r2.panchang", path = "devendratandle/Ardon-R2-libraries", subdir = "r2pkg-panchang")
```

---

## Why a separate repo

The main Ardon-R2 binary stays lean (~4 MB installed) by shipping only
the 80% of functionality every user needs — base, stats, graphics,
linalg, formula engine, addon loader. Domain-specific tools live here
as optional addons users opt into.

This split also means: faster CI on the core repo, smaller surface for
the language itself, and a clear contract — anyone can publish their
own library in the same shape, without touching the engine.

---

## Catalog

| Package         | What it does                                    | Status     |
|-----------------|-------------------------------------------------|------------|
| `r2.survival`   | Survival analysis: `Surv()`, KM curves, Cox PH  | scaffolded |
| `r2.tsfin`      | Time-series finance: returns, GARCH, backtests  | scaffolded |
| `r2.themes`     | Plot themes + color palettes                    | scaffolded |
| `r2.panchang`   | Drik-Panchang accurate tithi + festival tables  | scaffolded |

Scaffolded = directory + `package.r2` manifest + skeleton `R/*.r2` files,
not yet implemented. Each package's own README has the design notes.

---

## Package layout (the contract)

Every package directory must look like this:

```
r2pkg-<name>/
  package.r2          ← required manifest
  R/
    *.r2              ← sourced alphabetically by library()
  tests/              ← optional, run with library(testthat-equivalent)
  examples/           ← optional, *.r2 files
  README.md           ← what the package does (recommended)
  CHANGELOG.md        ← recommended
```

**`package.r2` manifest format:**

```r
package_name        <- "r2.<name>"
package_version     <- "0.1.0"
package_description <- "One-line elevator pitch."
package_author      <- "Your Name"
package_license     <- "AGPL-3.0"            # or MIT/Apache-2.0/etc.
package_exports     <- c("fun1", "fun2")     # functions visible after library()
```

Anything not in `package_exports` is treated as internal (won't be
attached to the search path; users can still reach it via
`r2.<name>::internal_helper()` if they really need to).

---

## Contributing a new package

1. Fork `Ardon-R2-libraries`.
2. Copy `r2pkg-template/` to `r2pkg-<your-name>/`.
3. Edit `package.r2` with your metadata.
4. Implement functions in `R/*.r2`.
5. Test locally:
   ```r
   install.packages("r2.<your-name>", path = "../path/to/your/r2pkg-<your-name>")
   library(r2.<your-name>)
   ```
6. Open a PR. The CI will install and smoke-test it against the latest
   Ardon-R2 release.

---

## License

The libraries repo is AGPL-3.0 by default to match the engine. Individual
packages may declare a different (more permissive) license in their
`package_license` field — users will see this when they
`installed.packages()`.

---

## Roadmap

* **v0.1 (this release)**: scaffolding for survival, tsfin, themes,
  panchang. Each ships with a stub that documents the intended API.
* **v0.2**: r2.survival reaches feature-parity with R's `survival::Surv`,
  `survfit`, `coxph`.
* **v0.3**: r2.tsfin reaches feature-parity with `PerformanceAnalytics`
  for returns + risk metrics.
* **v0.4**: r2.panchang ships full Drik-Panchang ephemeris (VSOP87/ELP-2000
  truncated series, location-aware sunrise, samkrānti precision).
