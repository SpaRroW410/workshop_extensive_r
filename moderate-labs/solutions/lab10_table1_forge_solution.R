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
t1 <- ncd |> select(-htn) |> tbl_summary()                          #@ tbl_summary
as_tibble(t1)
#% A: N = 600. Continuous variables default to the median (Q1, Q3) (age 49 (41, 56)) and categories to n (%) (Female 284 (47%)). The row "Unknown" under BMI shows 18 missing values.

# Q1. Which summary does tbl_summary() use by default for a continuous variable, and for a category?
#% A: median (Q1, Q3) for a continuous variable and n (%) for a category: the summary may not be the one you want, so choose it with statistic =.

# ── Task 2 ──────────────────────────────────────────────────────
# Goal: Split the columns by hypertension and add an Overall column.
t2 <- ncd |> tbl_summary(by = htn) |> add_overall()                 #@ by = htn || add_overall
as_tibble(t2)
#% A: columns Overall (N = 600), No (N = 408) and Yes (N = 192). The percentages are column percentages: within each group (52% of the No group are women, 38% of the Yes group).

# ── Task 3 ──────────────────────────────────────────────────────
# Goal: Choose the summary on purpose: mean (SD) for age and BMI (roughly symmetric), median (IQR) for sbp, n (%) for categories. Give readable labels.
t3 <- ncd |>
  tbl_summary(by = htn,
              statistic = list(c(age, bmi) ~ "{mean} ({sd})",       #@ {mean} ({sd})
                               sbp ~ "{median} ({p25}, {p75})",
                               all_categorical() ~ "{n} ({p}%)"),
              label = list(age ~ "Age (years)", bmi ~ "BMI (kg/m²)", sbp ~ "Systolic BP (mmHg)"),
              missing_text = "Missing") |>                          #@ missing_text
  add_overall()
as_tibble(t3)
#% A: age and BMI as mean (SD), SBP as median (IQR), categories as n (%), a "Missing" row for BMI. Say in the footnote which summary each row uses.

# Q3. Why is it wrong to use mean (SD) for a clearly skewed variable such as length of hospital stay?
#% A: a few very long stays pull the mean up and inflate the SD, so neither describes the typical patient; the median (IQR) does. Check the shape (histogram) before choosing.

# ── Task 4 ──────────────────────────────────────────────────────
# Goal: Add p-values, but MATCH the test to the summary: a t-test for the variables shown as mean (SD), the default rank test for SBP.
t4 <- ncd |>
  tbl_summary(by = htn,
              statistic = list(c(age, bmi) ~ "{mean} ({sd})", sbp ~ "{median} ({p25}, {p75})", all_categorical() ~ "{n} ({p}%)")) |>
  add_p(test = list(c(age, bmi) ~ "t.test"))                        #@ t.test || add_p
as_tibble(t4)
#% A: age, BMI and SBP p < 0.001; sex 0.002 and tobacco 0.002; residence > 0.9. The footnote names the test for each row. Age and BMI use a t-test because they are SUMMARISED as means; SBP keeps the rank test that goes with a median.

# Q4. In a randomised trial, should Table 1 show p-values comparing the groups at baseline? Why?
#% A: no: in a randomised trial any baseline difference arose by chance, so a p-value tests nothing useful. Show the sizes of the differences (or standardised differences) instead. In an observational study the p-values are only descriptive.

# ── Task 5 ──────────────────────────────────────────────────────
# Goal: Show SIZES, not only p-values: the difference in means (with its 95% CI) for age and BMI.
t5 <- ncd |>
  select(htn, age, bmi) |>
  tbl_summary(by = htn, statistic = all_continuous() ~ "{mean} ({sd})") |>
  add_difference()                                                  #@ add_difference
as_tibble(t5)
#% A: age: No minus Yes -9.0 years (95% CI -11 to -7.4); BMI -2.0 kg/m² (-2.6 to -1.4); both p < 0.001. A confidence interval shows how large the difference could be; a p-value alone does not.

# ── Task 6 ──────────────────────────────────────────────────────
# Goal: Read your own Table 1 critically: how many adults are in each group, and which variable differs most between them?
as_tibble(t3) |> head(6)
table(ncd$htn)                                                      #@ table
#% A: 408 without and 192 with hypertension. The largest gaps between the columns are SBP (125 vs 149 mmHg, by definition of hypertension), age (46 vs 55 years) and the share of men (48% vs 62%). Table 1 DESCRIBES the sample: effects and models belong in later tables.

# Q6. Table 1 describes who was studied. Where do the effect estimates (odds ratios, adjusted differences) go instead?
#% A: in a later table of results, for example a regression table made with tbl_regression(): Table 1 is for the sample, not for findings.
