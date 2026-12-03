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
ncd |> filter(age >= 60 & sbp >= 140) |> nrow()                     #@ age >= 60 || sbp >= 140
#% A: 31 adults. & means both conditions must hold; | would mean either.

# Q1. What would the count mean if you wrote age >= 60 | sbp >= 140 instead?
#% A: adults who are 60 or older OR have a high pressure (or both): a bigger group. | is "or", & is "and".

# ── Task 2 ──────────────────────────────────────────────────────
# Goal: select() keeps COLUMNS. Keep only id, age, sex and sbp.
ncd |> select(id, age, sex, sbp) |> head(3)                         #@ select
#% A: a table with four columns; the other eleven are dropped for this result (the data frame ncd itself is unchanged).

# ── Task 3 ──────────────────────────────────────────────────────
# Goal: mutate() adds a COLUMN. Create bmi_group: Underweight below 18.5, Normal below 25, otherwise Overweight or obese. Keep missing BMI as NA.
ncd2 <- ncd |>
  mutate(bmi_group = case_when(
    is.na(bmi)  ~ NA_character_,                                    #@ is.na
    bmi < 18.5  ~ "Underweight",
    bmi < 25    ~ "Normal",
    TRUE        ~ "Overweight or obese"                             #@ TRUE
  ))
count(ncd2, bmi_group)                                              #@ count
#% A: Normal 173, Overweight or obese 86, Underweight 35, and 6 with no BMI (NA). The rows are kept, not dropped.

# Q3. Why is the missing-value line the first line inside case_when()?
#% A: case_when() uses the FIRST condition that is true. Without the is.na line a missing BMI fails every comparison and falls to TRUE, so it would be wrongly labelled Overweight or obese.

# ── Task 4 ──────────────────────────────────────────────────────
# Goal: group_by() + summarise(): number of adults, mean systolic pressure and mean BMI for women and men.
ncd |>
  group_by(sex) |>                                                  #@ group_by
  summarise(n = n(),                                                #@ n()
            mean_sbp = round(mean(sbp), 1),
            mean_bmi = round(mean(bmi, na.rm = TRUE), 1))           #@ na.rm = TRUE
#% A: 144 women (mean SBP 132, mean BMI 22.8) and 156 men (mean SBP 134, BMI 22.8). Without na.rm = TRUE the BMI mean would be NA for any group that has a missing BMI.

# ── Task 5 ──────────────────────────────────────────────────────
# Goal: Missing values: how many adults have a BMI, and what share of the rows is that?
sum(!is.na(ncd$bmi))                                                #@ !is.na
mean(is.na(ncd$bmi))
#% A: 294 adults have a BMI; 2% of rows are missing it.

# ── Task 6 ──────────────────────────────────────────────────────
# Goal: The full pipeline: for each residence (Urban/Rural), the number of adults and the percentage with hypertension (htn = 1), highest first.
ncd |>
  group_by(residence) |>
  summarise(n = n(), pct_htn = round(100 * mean(htn), 1)) |>        #@ mean(htn)
  arrange(desc(pct_htn))                                            #@ desc
#% A: Urban 86 adults, 34.9% with hypertension; Rural 214 adults, 31.8%. mean() of a 0/1 variable is the proportion; times 100 is a percentage.

# Q6. Read the pipeline aloud, one step per line, in plain words.
#% A: Take the survey; group the adults by residence; for each group count them and take the percentage with hypertension; sort with the highest percentage first.
