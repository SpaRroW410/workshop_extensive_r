# ═══════════════════════════════════════════════════════════════
# LAB 11 — Tests in Context: choose the test the data allow, check the assumption, report an effect
# Moderate track | Session 11 (page: Data Analysis) | about 40 minutes
# Replace every ___ with the missing code. Hints describe the GOAL.
# Data: data/prac_modded.xlsx (synthetic NCD screening and 6-month follow-up, 631 adults)
# ═══════════════════════════════════════════════════════════════

# ── Setup ───────────────────────────────────────────────────────
library(tidyverse)
library(readxl)
library(janitor)
p <- file.path(c(".", "..", "../.."), "data", "prac_modded.xlsx")  # finds data/ from the project root or a subfolder
p <- read_excel(p[file.exists(p)][1]) |> clean_names()

# ── Task 1 ──────────────────────────────────────────────────────
# Goal: One categorical variable against a benchmark: were half of the adults ever screened for blood pressure? Estimate the proportion first, then test it.
obs <- table(p$ever_screened_for_bp)
obs
___(obs)
___(obs, p = c(0.5, 0.5))

# Q1. Why report the proportion, not only the p-value?

# ── Task 2 ──────────────────────────────────────────────────────
# Goal: Two categorical variables: diabetes history by sex. Look at the EXPECTED counts first, then test, and report the difference in percentages with its CI.
tab <- table(p$sex_of_participants, p$past_history_of_diabetes)
tab
chisq.test(tab)___
chisq.test(tab, correct = FALSE)
prop.test(tab[, "yes"], ___(tab), correct = FALSE)

# ── Task 3 ──────────────────────────────────────────────────────
# Goal: Small expected counts: diabetes by past hypertension. Check the expected counts and choose the test.
tab2 <- table(hypertension = p$past_history_of_hypertension, diabetes = p$past_history_of_diabetes)
tab2
round(chisq.test(tab2)$expected, 1)
___(tab2)

# Q3. Which rule tells you to use Fisher instead of chi-square here?

# ── Task 4 ──────────────────────────────────────────────────────
# Goal: Paired categories: foot pain before and after the foot-care programme in the SAME adults. Test the change and look at who changed.
pain <- table(before = p$pain_foot_bfr, after = p$pain_foot_aftr)
pain
___(pain)

# Q4. Why is chi-square the wrong test for this table?

# ── Task 5 ──────────────────────────────────────────────────────
# Goal: A numeric outcome in two groups: age by diabetes history. First look at the shape, then run Welch's t-test.
hist(p$age_of_participants)
shapiro.test(p$age_of_participants)$p.value
___(age_of_participants ~ past_history_of_diabetes, data = p)

# Q5. Shapiro-Wilk is "significant". Does that mean you must abandon the t-test? Why or why not?

# ── Task 6 ──────────────────────────────────────────────────────
# Goal: Many tests, many p-values: compare four measurements between adults with and without diabetes, then adjust for the number of tests.
vars <- c("age_of_participants", "sbp_in_mm_hg", "dbp_in_mm_hg", "height")
pv <- sapply(vars, \(v) t.test(___("past_history_of_diabetes", v), data = p)$p.value)
round(pv, 4)
round(p.adjust(pv, method = ___), 4)

# Q6. You did four tests. What would you write in the methods about multiple testing?
