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
  mutate(month_name = ___baseline_date, ___)) |>
  count(month_name)

# ── Task 2 ──────────────────────────────────────────────────────
# Goal: Date arithmetic: the planned 3-month and 6-month follow-up dates of the first five patients.
bp |>
  mutate(visit_3m = baseline_date + ___,
         visit_6m = baseline_date + months(6)) |>
  select(patient_id, baseline_date, visit_3m, visit_6m) |>
  head(5)

# Q2. Why use months(3) instead of adding 90 days?

# ── Task 3 ──────────────────────────────────────────────────────
# Goal: Age from two dates, tested on a case where you know the answer.
ex <- tibble(birthdate  = ymd(c("1980-05-15", "1965-12-20")),
             visit_date = ymd(c("2024-05-15", "2024-12-20")))
ex |> mutate(age_years = ___(birthdate, visit_date) / years(1))

# ── Task 4 ──────────────────────────────────────────────────────
# Goal: Factors: count patients by region, then reorder the levels from the most to the least common.
bp |> count(region)
bp |> mutate(region = ___(region)) |> count(region)

# ── Task 5 ──────────────────────────────────────────────────────
# Goal: Column order and names: move age to just after patient_id and rename the baseline blood-pressure columns.
bp |>
  relocate(age, ___ = patient_id) |>
  rename(systolic_baseline = sys_bp_0m, diastolic_baseline = dia_bp_0m) |>
  select(patient_id, age, ___, diastolic_baseline) |>
  head(3)

# ── Task 6 ──────────────────────────────────────────────────────
# Goal: Reshape: systolic pressure is in three columns (0, 3 and 6 months). Make it LONG (one row per patient and visit), then take the mean at each visit.
long <- bp |>
  select(patient_id, sys_bp_0m, sys_bp_3m, sys_bp_6m) |>
  ___(starts_with("sys_bp"), names_to = "visit", values_to = "sbp")
nrow(long)
long |> ___(visit) |> summarise(mean_sbp = round(mean(sbp, na.rm = TRUE), 1))

# Q6. How many rows does the long table have, and why?

# ── Task 7 ──────────────────────────────────────────────────────
# Goal: Join: a small lab table holds results for only some patients. Keep every patient and audit the result.
labs <- tibble(patient_id = bp$patient_id[c(1, 3, 5)], hba1c = c(6.1, 7.4, 8.0))
joined <- ___(bp, labs, by = "patient_id")
nrow(bp); nrow(joined)
sum(___(joined$hba1c))
