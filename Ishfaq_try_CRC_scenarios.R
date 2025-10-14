library(readr)
library(dplyr)

#Read the Rds data
control_data <- readRDS("/home/groups/CEDAR/MCED_sim/mced-results/scr_parmID_0_blockID_0_scenarioID_1_person.rds")
colonoscopy_data <- readRDS("/home/groups/CEDAR/MCED_sim/mced-results/scr_parmID_0_blockID_0_scenarioID_2_person.rds")
annual_fit_data <- readRDS("/home/groups/CEDAR/MCED_sim/mced-results/scr_parmID_0_blockID_0_scenarioID_3_person.rds")
mced_annual_data <- readRDS("/home/groups/CEDAR/MCED_sim/mced-results/scr_parmID_0_blockID_0_scenarioID_4_person.rds")

colonoscopy_data_revised <- colonoscopy_data %>% 
  rename(screen_diagnosis_time=age_screendet,
         cancer_death_time_screen=age_death_crc_screendet)%>%
  mutate(screen_diagnosis_stage=ifelse(stage_screendet%in%c(1,2),"Early","Late"))%>%
  select(c("p_id","screen_diagnosis_time", "cancer_death_time_screen", "screen_diagnosis_stage"))


mced_annual_data_revised <- mced_annual_data %>% 
  rename(screen_diagnosis_time=age_screendet,
         cancer_death_time_screen=age_death_crc_screendet)%>%
  mutate(screen_diagnosis_stage=ifelse(stage_screendet%in%c(1,2),"Early","Late"))%>%
  select(c("p_id","screen_diagnosis_time", "cancer_death_time_screen", "screen_diagnosis_stage"))


control_data_revised <- colonoscopy_data %>% 
  rename(start_age=age_at_index,
         other_cause_death_time = age_death_oc, 
         clinical_diagnosis_time=age_clindet,
         cancer_death_time_no_screen=age_death_crc_noscreen)%>%
  mutate(sex=ifelse(fem==F,"Male","Female"),
         clinical_diagnosis_stage=ifelse(stage_clindet%in%c(1,2),"Early","Late"))%>%
  select(c("sex","p_id","start_age", "other_cause_death_time", "clinical_diagnosis_time", "cancer_death_time_no_screen", "clinical_diagnosis_stage"))

colonoscopy_control_data <-colonoscopy_data_revised%>%left_join(control_data_revised,by="p_id")

mced_control_data <- mced_annual_data_revised %>%left_join(control_data_revised,by="p_id")

# Save the all the datasets in one file 
save(colonoscopy_data_revised, 
     control_data_revised,
     mced_annual_data_revised,
     colonoscopy_control_data,
     mced_control_data,
     file = "Input_data.RData")




