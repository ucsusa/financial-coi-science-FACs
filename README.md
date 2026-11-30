ReadMe: Reviewing PubMed for Potential Financial COIs Among Federal Science Advisory Committee Members
================

--------------------------------------

Last updated: 11/30/2026

> [!NOTE] 
> Two R scripts in this repository (04_run_script_wrapper and 05_run_script) require a MacBook. To schedule similar R scripts to run on Windows, see the [taskscheduleR](https://github.com/bnosac/taskscheduleR.git) R package.

--------------------------------------

Federal science advisory committees (FSACs) are critical sources of 
independent scientific advice for federal agencies. The
[*Undue Influence: Financial Conflicts of Interest and Corporate Bias in Federal Science Advice*](https://www.ucs.org/resources/undue-influence) 
report (or the *Undue Influence* report) summarized the composition of FSACs, as well as the prevalence of 
terminations/disruptions of FSACs and financial conflicts of interest (COI)
among their members, during the first two years of the second Trump administration.

The scripts in this repository were used in step two of the three-step
process employed to assess financial COI among FSAC members. For this step, we 
reviewed the meta data of members’ peer-reviewed publications in PubMed. We 
collected this data from the [National Center for Biotechnology Information’s](https://www.ncbi.nlm.nih.gov/home/about/policies/) 
(NCBI) website using the [easyPubMed R package](https://github.com/dami82/easyPubMed). See
[the report](https://www.ucs.org/resources/undue-influence) for the
results and full description of the methodology.

The below table summarizes each R script in the repository by name and a
short description:

| Name | Description |
|:---|:---|
| 01_prepare_data | Compiled and organized the full last and first names plus potential nicknames of all FSAC members |
| 02_scrape PubMed | Queried PubMed for each member’s name and extracted metadata of their publications within our data collection interval |
| 03_flag_members_wo_pubs | Flagged FSAC members with no publications within our data collection interval |
| 04_run_script_wrapper | Ran the previous 3 R scripts |
| 05_run_script | Scheduled R script 04 to run outside of high-traffic hours |
| 06_compare_searches | Confirmed there were no changes in publications on PubMed between initial and final data pulls |


The Center for Science and Democracy at the Union of Concerned Scientists 
and the Health and Toxics Policy Lab at Stanford University co-authored the
[*Undue Influence*](https://www.ucs.org/resources/undue-influence) report.