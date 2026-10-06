library(tidyverse)

setwd("~/Documents/UCS/pubmed_COI_web_scraper/data/pubmed")

## this script returns relevant additions or deletions to the PubMed database during our data collection interval
## none were returned, confirming consistency across data pulls

# compare publications returned during intial searches w/ those returned on 08/17/26
# and store the differences (pubs added and pubs removed) in two separate CSV files
data_072126 <- read_csv("members_df_PUBMED.csv")
data_080326 <- read_csv("members_df_PUBMED_080326.csv")
data_081326 <- read_csv("members_df_PUBMED_081326.csv")
all_data_earlier <- bind_rows(data_072126, data_080326, data_081326) %>%
  filter(date <= as.Date("08-01-2026"))

data_081726_a <- read_csv("members_df_PUBMED_081726_a.csv")
data_081726_b <- read_csv("members_df_PUBMED_081726_b.csv")
data_081726_c <- read_csv("members_df_PUBMED_081726_c.csv")
all_data <- bind_rows(data_081726_a, data_081726_b, data_081726_c) %>%
  filter(date >= as.Date("08-01-2022") & date <= as.Date("08-01-2026"))

data_added <- all_data %>%
  filter(doi %in% setdiff(all_data$doi, all_data_earlier$doi))
data_removed <- all_data_earlier %>%
  filter(doi %in% setdiff(all_data_earlier$doi, all_data$doi))

write_csv(data_added, "members_df_PUBMED_081726_added.csv")
write_csv(data_removed, "members_df_PUBMED_081726_removed.csv")