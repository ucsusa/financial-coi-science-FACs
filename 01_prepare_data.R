# CSV file containing English first names and their associated nicknames: 
# https://raw.githubusercontent.com/carltonnorthern/nicknames/refs/heads/master/names.csv

## import libraries
library(tidyverse)
library(data.table)
library(readxl)

## read in data, extracting the first and last names of all FAC members
raw_file_list <- sort(Sys.glob('data/raw/*.xlsx'), decreasing=TRUE)
members_df <- read_excel(raw_file_list[1])
members_df_date <- substr(raw_file_list[1], 10, 15)

member_names_df <- members_df %>%
  separate_wider_delim('Member', delim = ",", names = c("last_name", "first_name")) %>%
  select(c(first_name, last_name)) %>%
  mutate(across(everything(), str_trim)) %>%
  mutate(across(everything(), str_to_lower))

## create a new col, containing members' potential nicknames
url <- "https://raw.githubusercontent.com/carltonnorthern/nicknames/refs/heads/master/names.csv"
names_df <- read_csv(url) %>%
  rename(first_name = name1, nickname = name2) %>%
  group_by(first_name) %>%
  summarize(nicknames = list(nickname), .groups = "drop")

member_names_df <- member_names_df %>%
  left_join(names_df, by = "first_name") %>%
  mutate(first_and_nicknames = map2(first_name, nicknames, c))