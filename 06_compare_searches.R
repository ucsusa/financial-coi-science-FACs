# load configuration settings
source("config.R")

library(tidyverse)

setwd("data/processed")

## this script returns relevant additions or deletions to the PubMed database during our data collection interval

# grab all PubMed results files
pubmed_file_list <- sort(Sys.glob("*.csv"), decreasing=FALSE)

# compare all results files to a reference,
# compiling all additions and deletions in a new DataFrame
reference <- read_csv(pubmed_file_list[1])
start_date <- START_DATE
end_date <- END_DATE

members_df_pubmed_deltas <- tibble()
for(pubmed_file in pubmed_file_list[-1]){
  
  df <- read_csv(pubmed_file) %>%
    filter(date >= START_DATE & date <= END_DATE)
  
  deletions <- anti_join(reference, df) %>%
    mutate(status = "deletion")
  additions <- anti_join(df, reference) %>%
    mutate(status = "addition")
  
  deltas <- members_df_pubmed_deltas %>%
    bind_rows(additions, deletions)
}

members_df_pubmed_deltas <- members_df_pubmed_deltas %>%
  distinct()

write_csv(members_df_pubmed_deltas, "members_df_pubmed_deltas.csv")