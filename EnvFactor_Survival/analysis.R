# analysis.R
# End-to-end runnable script using the example/synthetic data.
# Replace data/sample_data.csv with your real dataset for real analysis.

packages <- c("psych","survival","survminer","dplyr","ggplot2","broom","sf")
installed <- packages %in% rownames(installed.packages())
if(any(!installed)) install.packages(packages[!installed])
lapply(packages, library, character.only = TRUE)

# Load data
dat <- read.csv("data/sample_data.csv")

# Factor analysis (example)
env_vars <- dat %>% dplyr::select(mean_temp,temp_var,precip,ndvi,forest_cover,edge_density,human_pop,road_density,elevation)
env_scaled <- scale(env_vars)

fa.parallel(env_scaled, fa="fa", n.iter=50, main="Parallel Analysis")
nf <- 3
fa_res <- psych::fa(env_scaled, nfactors = nf, rotate = "oblimin", fm = "minres")
print(fa_res, digits=2, sort=TRUE)

fscores <- as.data.frame(fa_res$scores)
names(fscores) <- paste0("F",1:ncol(fscores))
dat <- cbind(dat, fscores)

# Kaplan-Meier by quartiles of F1
dat$F1_quart <- dplyr::ntile(dat$F1, 4)
km_fit <- survival::survfit(survival::Surv(time,event) ~ F1_quart, data = dat)
survminer::ggsurvplot(km_fit, data = dat, pval=TRUE, risk.table=TRUE, title="KM by F1 quartiles")

# Cox model
cox_mod <- survival::coxph(survival::Surv(time,event) ~ F1 + F2 + F3 + protected, data = dat)
print(summary(cox_mod))
print(broom::tidy(cox_mod, exponentiate = TRUE, conf.int = TRUE))

# Check proportional hazards
zph <- survival::cox.zph(cox_mod)
print(zph)
survminer::ggcoxzph(zph)

# Predicted survival at horizon (e.g., 60 units)
time_horizon <- 60
lp <- predict(cox_mod, newdata = dat, type = "lp")
base_sf <- survfit(cox_mod)
bs <- summary(base_sf, times = time_horizon)$surv
dat$pred_surv_60 <- ifelse(length(bs)==0, NA, bs^exp(lp))
print(head(dat[order(dat$pred_surv_60), c("id","pred_surv_60","F1","protected")], 10))

# Save results
write.csv(dat, "data/analysis_results_with_scores.csv", row.names = FALSE)
message("Finished analysis. Results saved to data/analysis_results_with_scores.csv")
