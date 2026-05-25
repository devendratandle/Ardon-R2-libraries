# r2.themes

Color palettes (and, in future versions, plot themes) for Ardon-R2.

## Install

```r
install.packages("r2.themes",
                 path   = "devendratandle/Ardon-R2-libraries",
                 subdir = "r2pkg-themes")
library(r2.themes)
```

## v0.0.1

- `palette_r2(n)` — brand blue + orange (matches the Ardon-R2 logo).
- `palette_solarized(n)` — Ethan Schoonover's 8-color set.
- `palette_viridis(n)` — perceptually uniform.

## Roadmap

- v0.1: `theme_minimal()`, `theme_dark()`, etc. that adjust the default
  graphics parameters (margins, axis colors, gridlines).
- v0.2: gradient palettes (`palette_*_continuous()`) for heatmaps.
