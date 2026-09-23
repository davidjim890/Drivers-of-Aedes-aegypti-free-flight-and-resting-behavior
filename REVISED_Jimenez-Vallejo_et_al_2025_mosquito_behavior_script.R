####### The following script contains all the REVISED code used for the
## statistical analyses and data visualization for the submitted manuscript:


## Drivers of mosquito indoor free-flight and resting

#####################################################

### load packages
library(dplyr)
library(tidyverse)
library(ggplot2)
library(gridExtra)
library(knitr)
library(visreg)
library(sjPlot)
library(effects)
library(lme4)
library(Matrix)
library(xtable)
library(texreg)
library(visreg)
library(ggResidpanel)
library(bayesplot)
library(broom.mixed)
library(merTools)
library(DHARMa)
library(influence.ME)
library(glmmTMB)
library(MuMIn)
library(ggeffects)
library(RColorBrewer)
library(emmeans)
library(performance)
library(FSA)
library(purrr)
library(dunn.test)
library(ggpattern)
library(rlang)
library(broom)
library(viridis)
library(reshape2)
library(mgcv)

#####################################################

#### Statistical summaries of collected data 

# PFMD Flight Trajectories

## read in the PFMD trajectory CSV file
tracks <- read_csv("track_hobo_merged_CLEAN_8_15_2026.csv")

## set categorical variables as factors ahead of analysis
tracks$id <- as.factor(tracks$id)
tracks$strain <- as.factor(tracks$strain)
tracks$sex <- as.factor(tracks$sex)
tracks$color <- as.factor(tracks$color)
tracks$tod <- as.factor(tracks$tod)
tracks$unique.id <- as.factor(tracks$unique.id)

## recode FIELD for WT
tracks <- tracks %>% 
  mutate(strain = if_else(strain == "FIELD", "WT", strain))

## set strain as factor again
tracks$strain <- as.factor(tracks$strain)


























