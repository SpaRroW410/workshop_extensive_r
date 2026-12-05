# ═══════════════════════════════════════════════════════════════
# LAB 6 — Data Wrangling 2: dates, factors, column order, reshaping and joins
# Moderate track | Session 6 (page: Data Wrangling 2) | about 35 minutes
# Replace every ___ with the missing code. Hints describe the GOAL.
# Data: data/PublicHealth_BP_Dataset.xlsx (synthetic blood-pressure study, 200 patients)
# ═══════════════════════════════════════════════════════════════

# ── Setup ───────────────────────────────────────────────────────
library(tidyverse)
library(readxl)
library(janitor)
library(lubridate)
p <- file.path(c(".", "..", "../.."), "data", "PublicHealth_BP_Dataset.xlsx")   # finds data/ from the project root or a subfolder
bp <- read_excel(p[file.exists(p)][1]) |> clean_names()

# ── Task 1 ──────────────────────────────────────────────────────
# Goal: Dates: extract the month name of each baseline visit and count the patients per month.
bp |>
  mutate(month_name = month(baseline_date, label = TRUE)) |>        #@ month( || label = TRUE
  count(month_name)
#% A: baseline visits run from January to June 2025: Jan 30, Feb 31, Mar 29, Apr 37, May 39, Jun 34 patients. month(x, label = TRUE) gives names (Apr, May, ...) instead of numbers.

# ── Task 2 ──────────────────────────────────────────────────────
# Goal: Date arithmetic: the planned 3-month and 6-month follow-up dates of the first five patients.
bp |>
  mutate(visit_3m = baseline_date + months(3),                      #@ months(3)
         visit_6m = baseline_date + months(6)) |>
  select(patient_id, baseline_date, visit_3m, visit_6m) |>
  head(5)
#% A: the baseline date with 3 and 6 calendar months added. Periods (months(), years()) add calendar time; do not add 90 by hand.

# Q2. Why use months(3) instead of adding 90 days?
#% A: months have different lengths: 90 days is not always 3 calendar months, so the date would drift (and a 3-month visit should fall on the same day of the month). months(3) adds calendar time correctly.

# ── Task 3 ──────────────────────────────────────────────────────
# Goal: Age from two dates, tested on a case where you know the answer.
ex <- tibble(birthdate  = ymd(c("1980-05-15", "1965-12-20")),
             visit_date = ymd(c("2024-05-15", "2024-12-20")))
ex |> mutate(age_years = interval(birthdate, visit_date) / years(1))   #@ interval
#% A: exactly 44 and 59 years: both visits fall on the birthday. Test a date calculation on a case with a known answer before using it on the real data.

# ── Task 4 ──────────────────────────────────────────────────────
# Goal: Factors: count patients by region, then reorder the levels from the most to the least common.
bp |> count(region)
bp |> mutate(region = fct_infreq(region)) |> count(region)          #@ fct_infreq
#% A: North 66, South 47, West 46, East 41. The first count lists regions alphabetically; after fct_infreq() the most common comes first (North), which is what a bar chart should show.

# ── Task 5 ──────────────────────────────────────────────────────
# Goal: Column order and names: move age to just after patient_id and rename the baseline blood-pressure columns.
bp |>
  relocate(age, .after = patient_id) |>                             #@ .after
  rename(systolic_baseline = sys_bp_0m, diastolic_baseline = dia_bp_0m) |>
  select(patient_id, age, systolic_baseline, diastolic_baseline) |>  #@ systolic_baseline
  head(3)
#% A: patient_id, age, systolic_baseline, diastolic_baseline. rename() is new_name = old_name (new on the left).

# ── Task 6 ──────────────────────────────────────────────────────
# Goal: Reshape: systolic pressure is in three columns (0, 3 and 6 months). Make it LONG (one row per patient and visit), then take the mean at each visit.
long <- bp |>
  select(patient_id, sys_bp_0m, sys_bp_3m, sys_bp_6m) |>
  pivot_longer(starts_with("sys_bp"), names_to = "visit", values_to = "sbp")   #@ pivot_longer
nrow(long)
long |> group_by(visit) |> summarise(mean_sbp = round(mean(sbp, na.rm = TRUE), 1))   #@ group_by
#% A: 600 rows (200 patients x 3 visits). Mean systolic pressure falls from 135.1 (0 months) to 132.2 (3 months) and 130.4 mmHg (6 months). Long format is what ggplot2 and repeated-measures models expect; pivot_wider() goes back.

# Q6. How many rows does the long table have, and why?
#% A: 600: each of the 200 patients now has one row for each of the three visits (200 x 3), with the visit name in one column and the value in another.

# ── Task 7 ──────────────────────────────────────────────────────
# Goal: Join: a small lab table holds results for only some patients. Keep every patient and audit the result.
labs <- tibble(patient_id = bp$patient_id[c(1, 3, 5)], hba1c = c(6.1, 7.4, 8.0))
joined <- left_join(bp, labs, by = "patient_id")                    #@ left_join
nrow(bp); nrow(joined)
sum(!is.na(joined$hba1c))                                           #@ !is.na
#% A: 200 and 200 (a left join keeps every patient once); 3 patients have an HbA1c and 197 have NA. Count the rows before and after every join, and make sure the key is unique in the table you join to.
