library(cronR)

## scripts 04 and 05 work together to schedule code execution using the cronR package for Mac
cmd <- cron_rscript("04_run_script_wrapper.R")
cron_add(command = cmd, frequency = 'daily', at = "21:00" , description = "scraping PubMed for COIs")
cron_clear()