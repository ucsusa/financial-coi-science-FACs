ReadMe for PubMed Screening Step to Identify Financial COIs in Science
FACs
================

Last updated: 10/18/2026

Requirements: 04_run_script_wrapper and 05_run_script require a MacBook. For scheduling scripts to run on Windows, check out [taskscheduleR](https://github.com/bnosac/taskscheduleR.git).

For this project, we employed a three-step process to assess members for
financial conflicts of interest (COI) among members of science/technical
federal advisory committees across different dimensions; the R scripts
in this repository were used in the second step.

We reviewed the meta data of members’ peer-reviewed publications in
PubMed towards this end. We collected this data from the [National
Center for Biotechnology Information’s
website](https://www.ncbi.nlm.nih.gov/home/about/policies/) (NCBI) using
the [easyPubMed R package](https://github.com/dami82/easyPubMed). See
the report for the results and full description of the methodology.

The below table summarizes each R script in the repository by name and a
short description:

| Name | Description |
|:---|:---|
| 01_prepare_data | Compiled and organized the full last and first names plus potential nicknames of all SFAC members |
| 02_scrape PubMed | Queried PubMed for each member’s name and extracted metadata of their publications within our data collection interval |
| 03_flag_members_wo_pubs | Flagged SFAC members with no publications within our data collection interval |
| 04_run_script_wrapper | Ran the previous 3 R scripts |
| 05_run_script | Scheduled R script 04 to run outside of high-traffic hours |
| 06_compare_searches | Confirmed there were no changes in publications on PubMed between initial and final data pulls |
