library(MCEDsimCarolyn)
#' #Load the other-cause mortality tables
data("cdc_hmd_data")
#' #Load the prefitted natural history models
data("combined_fits")
#' #Load the prefitted cause-specific survival models
data("parametric_surv_fits")

#########################################
args<-commandArgs(trailingOnly = T)
theseed=as.numeric(args[1L])
thedirname=args[2L]
scenario_no <- as.numeric(args[3L])

# theseed= 1
# thedirname= "Testdir"
# scenario_no <- 3
# screen_interval<-1
# 
set.seed(theseed)

#' #Cancer sites in the MCED test
cancer_sites_vec=c("Anus",  "Bladder",  "Breast", "Esophagus",
                   "Gastric", "Headandneck","Liver" , 
                   "Lung",   "Pancreas", "Prostate", "Renal",  "Uterine","Ovary")



# Screening scenario
if(scenario_no == 1) {
  OMST <- 1; LMST <- 0.5; screen_interval <- 1
} else if(scenario_no == 2) {
  OMST <- 1; LMST <- 0.5; screen_interval <- 2
} else if(scenario_no == 3) {
  OMST <- 1; LMST <- 0.5; screen_interval <- 3
} else if(scenario_no == 4) {
  OMST <- 2; LMST <- 0.5; screen_interval <- 1
} else if(scenario_no == 5) {
  OMST <- 2; LMST <- 0.5; screen_interval <- 2
} else if(scenario_no == 6) {
  OMST <- 2; LMST <- 0.5; screen_interval <- 3
}

#' #overall mean sojourn time=2 years for all sites
OMST_vec <- rep(OMST, times = 13)
#' #late mean sojourn time=.5 years for all sites
LMST_vec <- rep(LMST, times = 13)

#' #early-stage sensitivity
early_sens=rep(.65,times=13)
#' #late-stage sensitivity
late_sens=rep(.95,times=13)

#' #dataframe with all of the test performance inputs
test_performance_dataframe = data.frame(early_sens, late_sens,cancer_site = cancer_sites_vec)

#start_time <- Sys.time()

results <- sim_multiple_individuals_MCED_parallel_universe(cancer_sites = cancer_sites_vec,
                                                           LMST_vec = LMST_vec,
                                                           OMST_vec = OMST_vec,
                                                           test_performance_dataframe = test_performance_dataframe,
                                                           starting_age = 45,
                                                           ending_age=500,
                                                           num_screens = 30,
                                                           screen_interval = screen_interval,
                                                           num_males = 10000,
                                                           num_females = 10000,
                                                           all_rates_male = all_rates_male,
                                                           all_rates_female = all_rates_female,
                                                           all_meta_data_female = all_meta_data_female,
                                                           all_meta_data_male = all_meta_data_male,
                                                           cdc_data = all_cause_cdc,
                                                           hmd_data = hmd_data,
                                                           MCED_cdc = MCED_cdc,
                                                           surv_param_table=param_table,
                                                           MCED_specificity = .995)



#end_time <- Sys.time()
#elapsed_time <- end_time - start_time
#Time difference of 10.6618 mins
#print(elapsed_time)

#results <- results$results

#save results to a file with index given by the argument 
#save(results, file = paste0("/home/groups/CEDAR/MCED_sim/Output/CRC_out/Carolyn_sim_results_", i, ".Rdata"))

# Save results
save(results, file = paste("/home/groups/CEDAR/MCED_sim/Output/",thedirname,"/Out_","seed_",theseed,".Rdata",sep=""))











