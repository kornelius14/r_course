library(tidyverse)
library(here)
library(dplyr)
library(ggplot2)

tv_show <- gss_cat %>% 
  filter(age>=30) %>% 
  group_by(marital) %>%
  summarise(mean_tv_hours = mean(tvhours, na.rm = TRUE))

tv_show 
write.csv(tv_show, here("Tv_hours_by_marital.csv")) 
