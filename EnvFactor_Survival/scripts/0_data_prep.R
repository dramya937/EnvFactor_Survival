# scripts/0_data_prep.R
# Load and do minimal checks. Customize to your dataset.

library(dplyr)

dat <- read.csv("data/sample_data.csv")
str(dat)
summary(dat)
stopifnot(all(c("id","time","event") %in% names(dat)))
message("Basic checks passed.")
