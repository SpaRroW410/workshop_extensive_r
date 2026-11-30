# ═══════════════════════════════════════════════════════════════
# LAB 2 — Tidy Tavern: filter, select, mutate, group_by and summarise, in a pipeline
# Basic track | Session 2 (page: Data Wrangling in R) | about 30 minutes
# Replace every ___ with the missing code. Hints describe the GOAL.
# Data: data/ncd_round1.csv (synthetic NCD survey, 300 adults)
# ═══════════════════════════════════════════════════════════════

# ── Setup ───────────────────────────────────────────────────────
library(dplyr)
library(readr)
p <- file.path(c(".", "..", "../.."), "data", "ncd_round1.csv")    # finds data/ from the project root or a subfolder
ncd <- read_csv(p[file.exists(p)][1], show_col_types = FALSE)

# ── Task 1 ──────────────────────────────────────────────────────
# Goal: filter() keeps ROWS. How many adults are aged 60 or over AND have systolic pressure of 140 or more?
ncd |> filter(___ & ___) |> nrow()

# Q1. What would the count mean if you wrote age >= 60 | sbp >= 140 instead?

# ── Task 2 ──────────────────────────────────────────────────────
# Goal: select() keeps COLUMNS. Keep only id, age, sex and sbp.
ncd |> ___(id, age, sex, sbp) |> head(3)

# ── Task 3 ──────────────────────────────────────────────────────
# Goal: mutate() adds a COLUMN. Create bmi_group: Underweight below 18.5, Normal below 25, otherwise Overweight or obese. Keep missing BMI as NA.
ncd2 <- ncd |>
  mutate(bmi_group = case_when(
    ___(bmi)  ~ NA_character_,
    bmi < 18.5  ~ "Underweight",
    bmi < 25    ~ "Normal",
    ___        ~ "Overweight or obese"
  ))
___(ncd2, bmi_group)

# Q3. Why is the missing-value line the first line inside case_when()?

# ── Task 4 ──────────────────────────────────────────────────────
# Goal: group_by() + summarise(): number of adults, mean systolic pressure and mean BMI for women and men.
ncd |>
  ___(sex) |>
  summarise(n = ___,
            mean_sbp = round(mean(sbp), 1),
            mean_bmi = round(mean(bmi, ___), 1))

# ── Task 5 ──────────────────────────────────────────────────────
# Goal: Missing values: how many adults have a BMI, and what share of the rows is that?
sum(___(ncd$bmi))
mean(is.na(ncd$bmi))

# ── Task 6 ──────────────────────────────────────────────────────
# Goal: The full pipeline: for each residence (Urban/Rural), the number of adults and the percentage with hypertension (htn = 1), highest first.
ncd |>
  group_by(residence) |>
  summarise(n = n(), pct_htn = round(100 * ___, 1)) |>
  arrange(___(pct_htn))

# Q6. Read the pipeline aloud, one step per line, in plain words.
