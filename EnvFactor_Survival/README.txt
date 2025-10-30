Environmental Factors Influence Wildlife Populations
---------------------------------------------------
This repository contains an R project demonstrating:
 - Exploratory Factor Analysis (psych)
 - Survival analysis (survival, survminer)
 - Combining factor scores with Cox models and producing priority rankings

Files:
 - README.txt              (this file)
 - analysis.R              (single-script runnable analysis)
 - report.Rmd              (RMarkdown report template)
 - data/sample_data.csv    (synthetic example data; replace with your real data)
 - scripts/0_data_prep.R   (data loading & cleaning)
 - scripts/1_factor_analysis.R
 - scripts/2_survival_analysis.R
 - scripts/3_mapping.R     (mapping example; requires lon/lat in your data)
 - .gitignore

How to run (locally):
 1. Open the project in RStudio (recommended).
 2. Install packages used (psych, survival, survminer, dplyr, ggplot2, sf, broom).
    You can install them with:
      install.packages(c("psych","survival","survminer","dplyr","ggplot2","sf","broom"))
 3. Inspect data/sample_data.csv or replace it with your own dataset (keep column names consistent or update scripts).
 4. Run analysis.R for a single-file end-to-end run, or run the individual scripts in scripts/ for modular steps.
 5. Knit report.Rmd to create a report.

Notes:
 - This is a template with synthetic data. Replace data/sample_data.csv with your real dataset.
 - If your covariates are time-varying, modify the survival scripts to use counting-process style Surv(start, stop, event).
 - The scripts include comments to guide customization.

License: MIT (you may change as desired)
