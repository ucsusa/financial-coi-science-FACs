## import libraries
library(tidyverse)
library(data.table)
library(readxl)

## set working directory
setwd("/Users/noha/Documents/UCS/pubmed_COI_web_scraper")

## read in data, extracting the first and last names of all FAC members
members_df <- read_excel("data/member_COIs_[INSERT DATE PULLED].xlsx")

member_names_df <- members_df %>%
  separate_wider_delim('Member', delim = ",", names = c("last_name", "first_name")) %>%
  select(c(first_name, last_name)) %>%
  mutate(across(everything(), str_trim)) %>%
  mutate(across(everything(), str_to_lower))

## create a new col, containing members' potential nicknames *
names_df <- read_csv("data/nicknames.csv") %>%
  rename(first_name = name1, nickname = name2) %>%
  group_by(first_name) %>%
  summarize(nicknames = list(nickname), .groups = "drop")

member_names_df <- member_names_df %>%
  left_join(names_df, by = "first_name") %>%
  mutate(first_and_nicknames = map2(first_name, nicknames, c))


# * CSV file containing English first names and their associated nicknames: https://github.com/carltonnorthern/nicknames.git