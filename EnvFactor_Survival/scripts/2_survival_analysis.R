# scripts/2_survival_analysis.R
library(survival); library(survminer); library(dplyr); library(broom)
dat <- read.csv("data/with_factors.csv")
cox_mod <- coxph(Surv(time,event) ~ F1 + F2 + F3 + protected, data = dat)
print(summary(cox_mod))
write.csv(broom::tidy(cox_mod, exponentiate=TRUE, conf.int=TRUE), "data/cox_results.csv", row.names=FALSE)
message("Cox results saved to data/cox_results.csv")
