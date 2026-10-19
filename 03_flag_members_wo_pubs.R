library(tidyverse)

## compare the scraped, PubMed data w/ the original data
# in order to flag members w/ no publications within the last 4 years
member_names_df <- member_names_df %>%
  mutate(full_name = paste(first_name, last_name))
members_df_pubmed <- members_df_pubmed %>%
  mutate(full_name = paste(first_name, last_name))

members_wo_pubs <- member_names_df %>%
  filter(!full_name %in% members_df_pubmed$full_name)

# save filtered data in a .TXT file
options(max.print = 1000000)
capture.output(members_wo_pubs$full_name, file = "data/processed/members_wo_pubs.txt")
