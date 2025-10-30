# scripts/3_mapping.R
# Requires 'lon' and 'lat' columns in your data to map results.
library(sf); library(ggplot2); library(dplyr)
dat <- read.csv("data/analysis_results_with_scores.csv")
if(!all(c("lon","lat") %in% names(dat))){
  stop("Add lon and lat columns to your data before running mapping.")
}
sf_pts <- st_as_sf(dat, coords = c("lon","lat"), crs = 4326)
ggplot(sf_pts) + geom_sf(aes(size = 1 - pred_surv_60)) + ggtitle("Priority map (larger = lower predicted survival)")
