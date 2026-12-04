library(lubridate)
library(tidyverse)

Flagstaff_Weather <-
  read.csv("./data-raw/Pulliam_Airport_Weather_Station.csv")

Flagstaff_Weather <- Flagstaff_Weather %>%
select(TMIN, TMAX, PRCP, SNOW, DATE) %>%
  mutate(DATE = lubridate::ymd(DATE)) %>%
  rename(
    date = DATE,
    tmax = TMAX,
    tmin = TMIN,
    precip_in = PRCP,
    snow = SNOW
) %>%
  filter(date >= ymd("2015-01-01") & date <= ymd("2019-12-31"))

usethis::use_data(Flagstaff_Weather, overwrite = TRUE)
