# ═══════════════════════════════════════════════════════════════
# LAB 10 — Table 1 Forge: describe who was studied with gtsummary
# Moderate track | Session 10 (page: gtsummary Tables) | about 35 minutes
# Replace every ___ with the missing code. Hints describe the GOAL.
# Data: data/ncd_survey.csv (synthetic NCD survey, 600 adults)
# In RStudio, type the name of a table (t1) to see it formatted in the Viewer; as_tibble(t1) prints it as plain text.
# ═══════════════════════════════════════════════════════════════

# ── Setup ───────────────────────────────────────────────────────
library(tidyverse)
library(gtsummary)
p <- file.path(c(".", "..", "../.."), "data", "ncd_survey.csv")    # finds data/ from the project root or a subfolder
ncd <- read_csv(p[file.exists(p)][1], show_col_types = FALSE) |>
  mutate(htn = factor(htn, 0:1, c("No", "Yes")))                    # the grouping variable as a labelled factor
ncd <- ncd |> select(age, sex, residence, bmi, sbp, tobacco, htn)

# ── Task 1 ──────────────────────────────────────────────────────
# Goal: A first Table 1 for everyone: tbl_summary() on all variables except the group.
t1 <- ncd |> select(-htn) |> ___()
as_tibble(t1)

# Q1. Which summary does tbl_summary() use by default for a continuous variable, and for a category?

# ── Task 2 ──────────────────────────────────────────────────────
# Goal: Split the columns by hypertension and add an Overall column.
t2 <- ncd |> tbl_summary(___) |> ___()
as_tibble(t2)

# ── Task 3 ──────────────────────────────────────────────────────
# Goal: Choose the summary on purpose: mean (SD) for age and BMI (roughly symmetric), median (IQR) for sbp, n (%) for categories. Give readable labels.
t3 <- ncd |>
  tbl_summary(by = htn,
              statistic = list(c(age, bmi) ~ "___",
                               sbp ~ "{median} ({p25}, {p75})",
                               all_categorical() ~ "{n} ({p}%)"),
              label = list(age ~ "Age (years)", bmi ~ "BMI (kg/m²)", sbp ~ "Systolic BP (mmHg)"),
              ___ = "Missing") |>
  add_overall()
as_tibble(t3)

# Q3. Why is it wrong to use mean (SD) for a clearly skewed variable such as length of hospital stay?

# ── Task 4 ──────────────────────────────────────────────────────
# Goal: Add p-values, but MATCH the test to the summary: a t-test for the variables shown as mean (SD), the default rank test for SBP.
t4 <- ncd |>
  tbl_summary(by = htn,
              statistic = list(c(age, bmi) ~ "{mean} ({sd})", sbp ~ "{median} ({p25}, {p75})", all_categorical() ~ "{n} ({p}%)")) |>
  ___(test = list(c(age, bmi) ~ "___"))
as_tibble(t4)

# Q4. In a randomised trial, should Table 1 show p-values comparing the groups at baseline? Why?

# ── Task 5 ──────────────────────────────────────────────────────
# Goal: Show SIZES, not only p-values: the difference in means (with its 95% CI) for age and BMI.
t5 <- ncd |>
  select(htn, age, bmi) |>
  tbl_summary(by = htn, statistic = all_continuous() ~ "{mean} ({sd})") |>
  ___()
as_tibble(t5)

# ── Task 6 ──────────────────────────────────────────────────────
# Goal: Read your own Table 1 critically: how many adults are in each group, and which variable differs most between them?
as_tibble(t3) |> head(6)
___(ncd$htn)

# Q6. Table 1 describes who was studied. Where do the effect estimates (odds ratios, adjusted differences) go instead?
