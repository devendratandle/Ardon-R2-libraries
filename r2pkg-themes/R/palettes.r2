# Color palettes for Ardon-R2 plots.

# The brand R2 palette: blue + orange (matches the logo).
palette_r2 <- function(n) {
  pool <- c("#234274", "#E45F2B", "#7497C9", "#F2A98F",
            "#102745", "#A93D17", "#B3C8DB", "#FBE3D5")
  rep_len(pool, n)
}

# Solarized — Ethan Schoonover's classic 8-color palette.
palette_solarized <- function(n) {
  pool <- c("#268bd2", "#2aa198", "#859900", "#b58900",
            "#cb4b16", "#dc322f", "#d33682", "#6c71c4")
  rep_len(pool, n)
}

# Viridis — perceptually uniform 8 stops.
palette_viridis <- function(n) {
  pool <- c("#440154", "#482878", "#3e4989", "#31688e",
            "#26828e", "#1f9e89", "#35b779", "#6ece58")
  rep_len(pool, n)
}
