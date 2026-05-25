# r2.panchang — Drik-Panchang accurate Hindu almanac.
#
# Provides higher-accuracy versions of the built-in tithi()/hnc.date()
# that account for:
#   * Latitude/longitude (for local sunrise → tithi-at-sunrise convention)
#   * Full VSOP87 series for Sun (sub-arcsecond)
#   * Truncated ELP-2000 series for Moon (sub-arcminute)
#   * Saṅkrānti boundaries (precise Adhik Maas detection)
#
# v0.0.1 is a scaffold; full implementation pending.

panchang <- function(date, lat = 18.5204, lon = 73.8567) {
  # Default location: Pune, India. Most Indian almanacs are computed
  # against Ujjain (23.18, 75.78) — change as appropriate.
  stop("panchang(): not yet implemented — coming in r2.panchang v0.1.0. ",
       "For now use built-in tithi() / hnc.date() which give sub-day accuracy.")
}

festivals_for_year <- function(year) {
  stop("festivals_for_year(): coming in r2.panchang v0.1.0")
}
