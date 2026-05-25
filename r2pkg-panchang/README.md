# r2.panchang

Drik-Panchang accurate Hindu almanac for Ardon-R2.

The built-in `tithi()` and `hnc.date()` use Meeus' abbreviated
formulas (sub-day accuracy, ±1 tithi). This addon will provide
location-aware, almanac-grade accuracy:

- Latitude/longitude argument for tithi-at-sunrise convention.
- Full VSOP87 series for the Sun (sub-arcsecond).
- Truncated ELP-2000 series for the Moon (sub-arcminute).
- Precise saṅkrānti boundaries — accurate Adhik Maas detection.
- Optional nakshatra, yoga, karana, hora outputs.

## Install (when v0.1.0 lands)

```r
install.packages("r2.panchang",
                 path   = "devendratandle/Ardon-R2-libraries",
                 subdir = "r2pkg-panchang")
library(r2.panchang)
p <- panchang(as.Date("2024-03-25"), lat = 18.5204, lon = 73.8567)
print(p$tithi)            # Drik-accurate
print(p$nakshatra)
print(p$festivals)
```

## Roadmap

- v0.0.1 (this): scaffold + manifest.
- v0.1.0: VSOP87 + ELP-2000 series; tithi-at-sunrise; nakshatra.
- v0.2.0: yoga, karana, hora.
- v0.3.0: 2000–2100 festival table lookup with manual overrides for
  regional variations (Tamil, Bengali, Marathi calendars).
