## import libraries
library(tidyverse)
library(easyPubMed)
library(keyring)

### query PubMed for each member's name, 
### extracting metadata for all publications within our data collection interval (post- August 1, 2022)
### and storing the results in a new DataFrame

members_df_PUBMED <- tibble()
for (i in 1:nrow(member_names_df))
{
  slctd_proc_data <- tibble()
  
  member <- slice(member_names_df, i)
  
  for (name in member$first_and_nicknames) {
    try({
      
      ## query PubMed for each member's name
      setTimeLimit(elapsed = 4.9)
      query <- paste(member$last_name, ",", name, "[AU]")
      
      print(paste("system has begun querying", query)) # 1st checkpoint
      res1 <- epm_query(query_string = query,
                        verbose = FALSE,
                        api_key = key_get("API-KEY")) # *
      setTimeLimit(elapsed = Inf)
      Sys.sleep(4)
      
      ## extract PMIDs all results
      pmids <- list()
      if (get_epm_meta(res1)$exp_count > 0) {
        print(paste("system has begun retrieving PMIDs for", query)) # 2nd checkpoint
        res1 <- epm_fetch(res1)
        pmids <- get_epm_uilist(res1)
        Sys.sleep(4)
        
        print(paste("system is done retrieving PMIDs for", query, ":", pmids)) # 3rd checkpoint
      }
      
      if (length(pmids) > 0) {
        
        ## query PubMed for those PMIDs
        print(paste("system has begun querying", pmids)) # 4th checkpoint
        res2 <- epm_query_by_pmid(pmids = pmids,
                                  verbose = FALSE,
                                  api_key = key_get("API-KEY")) # *
        
        print(paste("system has begun retrieving data for", pmids)) # 5th checkpoint
        res2 <- epm_fetch(res2)
        res2 <- epm_parse(res2)
        proc_data <- getEPMData(res2)
        Sys.sleep(4)
        
        print(paste("system is done retrieving data for", pmids)) # final checkpoint
        
        ## extract DOI, year, month, day, authors, and COI for all results
        slctd_fields <- c('pmid',
                          'doi',
                          'year',
                          'month',
                          'day',
                          'authors',
                          'affiliation',
                          'coi')
        
        ## use available data to compile date,
        # such that we can filter those results to our data collection interval
        date <- NA
        try({
          if (all(c("year", "month", "day") %in% colnames(proc_data))) {
            date_cols <- c("year", "month", "day")
          }
          else if (all(c("year", "month") %in% colnames(proc_data))) {
            date_cols <- c("year", "month")
          }
          else {
            date_cols <- "year"
          }
          date <- as.Date(do.call(ISOdate, proc_data[date_cols]))
        }, silent = TRUE)
        
        ## store filtered data in a new DataFrame
        slctd_proc_data <- proc_data[, slctd_fields] %>%
          mutate(
            first_name = member$first_name,
            last_name = member$last_name,
            date = date,
            .before = 1
          ) %>%
          filter(date >= as.Date("2022-08-01"))
        
        members_df_PUBMED <- members_df_PUBMED %>%
          bind_rows(slctd_proc_data)
      }
    }, silent = TRUE)
  }
}

## save results in a CSV file
write_csv(members_df_PUBMED, "data/members_df_PUBMED.csv")

# * how to get an API key: https://www.ncbi.nlm.nih.gov/datasets/docs/v2/api/api-keys#:~:text=with%20NCBI%20Datasets.-,Get%20your%20API%20key,-To%20get%20your