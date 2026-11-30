# ═══════════════════════════════════════════════════════════════
# LAB 1 — Your First Script: objects, types, factors, missing values, reading data
# Basic track | Session 1 (page: Introduction to R) | about 25 minutes
# Replace every ___ with the missing code. Hints describe the GOAL.
# Data: data/ncd_round1.csv (synthetic NCD survey, 300 adults). Work in an RStudio PROJECT
# whose folder contains data/ so that "data/ncd_round1.csv" works.
# ═══════════════════════════════════════════════════════════════

# ── Task 1 ──────────────────────────────────────────────────────
# Goal: Make a vector of four systolic pressures and look at its type.
sbp <- ___118, 126, 140, 132)
___(sbp)
sbp___
mean(sbp)

# Q1. What does sbp[2] return, and why is it not 118?

# ── Task 2 ──────────────────────────────────────────────────────
# Goal: Text that looks like numbers is text. Fix it so the mean works.
age_text <- c("45", "52", "38")
class(age_text)
age <- ___(age_text)
mean(age)

# ── Task 3 ──────────────────────────────────────────────────────
# Goal: A factor: look at its levels, then set the reference level deliberately.
res <- factor(c("Urban", "Rural", "Urban"))
___(res)
res2 <- factor(c("Urban", "Rural", "Urban"), ___ c("Urban", "Rural"))
levels(res2)

# Q3. Which level is the reference level in res, and why?

# ── Task 4 ──────────────────────────────────────────────────────
# Goal: Missing values spread. Compute the mean weight with and without the missing value.
wt <- c(60, 72, NA, 58)
mean(wt)
mean(wt, na.rm = ___)

# ── Task 5 ──────────────────────────────────────────────────────
# Goal: Load the tidyverse reader, read the survey file and look at it.
library(___)
ncd <- ___("data/ncd_round1.csv", show_col_types = FALSE)
___(ncd)
head(ncd, 3)

# ── Task 6 ──────────────────────────────────────────────────────
# Goal: Inspect before analysing: column types, missing values, a quick summary, a count.
str(ncd)
sum(___(ncd$bmi))
___(ncd$sbp)
___(ncd$sex)

# Q6. Which variables look like categories stored as text, and which should become factors?
