# Extract the Global-AI v3.1 aridity index (Zomer et al. 2022) at the five towers.
# Input:  data/external/aridity/ai_v31_yr.tif
#         (download "Global-AI_ET0__annual_v3_1.zip" from
#          https://doi.org/10.6084/m9.figshare.7504448 and unzip there)
# Output: scripts/midterm/site_aridity.csv (small, committed to git)

library(dplyr)
library(readr)

# Tower coordinates from the FLUXNET BIF files
towers <- tibble(
  site = c("BR-Ma2", "CN-Zha", "IT-Tor", "JP-Fhk", "US-UiB"),
  lat  = c(-2.6091, 38.97514, 45.84444, 35.4435557694444, 40.0628),
  lon  = c(-60.2093, 100.4464, 7.578055, 138.764693061111, -88.1984))

ai  <- terra::rast("data/external/aridity/ai_v31_yr.tif")
pts <- terra::vect(towers, geom = c("lon", "lat"), crs = "EPSG:4326")

towers |>
  mutate(AI = terra::extract(ai, pts)[, 2] * 0.0001) |>   # stored as AI x 10000
  select(site, AI) |>
  write_csv("scripts/midterm/site_aridity.csv")