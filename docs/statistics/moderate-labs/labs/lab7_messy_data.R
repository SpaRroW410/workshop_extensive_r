# ═══════════════════════════════════════════════════════════════
# LAB 7 — Messy Data Dungeon: look first, change second, keep a log
# Moderate track | Session 7 (page: Cleaning Messy Data) | about 35 minutes
# Replace every ___ with the missing code. Hints describe the GOAL.
# Data: data/ncd_messy.csv (synthetic field survey, 313 rows; 300 people were surveyed)
# Never edit the raw file: this script reads it and makes a clean copy.
# ═══════════════════════════════════════════════════════════════

# ── Setup ───────────────────────────────────────────────────────
library(tidyverse)
library(janitor)
p <- file.path(c(".", "..", "../.."), "data", "ncd_messy.csv")     # finds data/ from the project root or a subfolder
raw <- read_csv(p[file.exists(p)][1], show_col_types = FALSE)

# ── Task 1 ──────────────────────────────────────────────────────
# Goal: Look before you change: rows, column names and types.
nrow(raw)
___(raw)

# Q1. Name three problems you can already see before changing anything.

# ── Task 2 ──────────────────────────────────────────────────────
# Goal: Tidy the column names, then count the labels in sex.
d <- raw |> ___()
names(d)
___(d, sex)

# ── Task 3 ──────────────────────────────────────────────────────
# Goal: Make sex consistent (Male/Female) and trim stray spaces in residence. Check again after each change.
d <- d |> mutate(sex = case_when(str_to_lower(sex) %in% c("m", "male") ~ "Male",
                                 ___(sex) %in% c("f", "female") ~ ___))
d <- d |> mutate(residence = ___(residence))
count(d, sex)
count(d, residence)

# Q3. Why is there no `TRUE ~ ...` catch-all line in the case_when() above?

# ── Task 4 ──────────────────────────────────────────────────────
# Goal: Fix the types: age and salt are text. Which entries are not plain numbers? Then convert.
d |> filter(is.na(___(age_yrs))) |> count(age_yrs)
d <- d |> mutate(age = parse_number(age_yrs), salt_g = parse_number(salt_g_day))
summary(d$salt_g)

# ── Task 5 ──────────────────────────────────────────────────────
# Goal: Dates come in two formats (2025-03-14 and 14/03/2025). Parse each format and combine; count what failed.
d <- d |> mutate(visit = ___(ymd(visit_date, quiet = TRUE), dmy(visit_date, quiet = TRUE)))
sum(___(d$visit))

# ── Task 6 ──────────────────────────────────────────────────────
# Goal: Placeholders and impossible values: 999 means "unknown" for age; SBP below 60 or above 300 is impossible. Set both to NA (do not delete rows, do not fill with the mean).
summary(d$sbp)
d <- d |> mutate(age = ___(age, 999),
                 sbp = if_else(sbp < 60 | sbp > 300, NA_real_, sbp))
colSums(is.na(d[c("age", "sbp")]))

# Q6. Why set impossible values to NA instead of replacing them with the mean?

# ── Task 7 ──────────────────────────────────────────────────────
# Goal: Duplicates: exact copies versus the same ID with different values.
nrow(d); nrow(___(d))
d |> ___(pt_id) |> select(pt_id, age, sbp, visit_date) |> head(6)

# ── Task 8 ──────────────────────────────────────────────────────
# Goal: Write the cleaning log: what you changed and how many rows it touched.
tibble(step = c("rows in raw file", "after removing exact duplicates", "age placeholders set to NA", "impossible SBP set to NA"),
       n = c(nrow(raw), nrow(distinct(raw)), sum(raw$`Age (yrs)` == "999", na.rm = TRUE), sum(___ < 60 | raw$SBP > 300, na.rm = TRUE)))
