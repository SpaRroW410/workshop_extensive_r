# ═══════════════════════════════════════════════════════════════
# LAB 8 — Loop Labyrinth: the same step on many variables, safely
# Moderate track | Session 8 (page: Iteration) | about 35 minutes
# Replace every ___ with the missing code. Hints describe the GOAL.
# Data: data/ncd_survey.csv (synthetic NCD survey, 600 adults)
# ═══════════════════════════════════════════════════════════════

# ── Setup ───────────────────────────────────────────────────────
library(tidyverse)
p <- file.path(c(".", "..", "../.."), "data", "ncd_survey.csv")    # finds data/ from the project root or a subfolder
ncd <- read_csv(p[file.exists(p)][1], show_col_types = FALSE)

# ── Task 1 ──────────────────────────────────────────────────────
# Goal: across(): the mean of systolic pressure, diastolic pressure and BMI in ONE step (ignore missing values).
ncd |> summarise(across(c(sbp, dbp, bmi), \(x) mean(x, na.rm = TRUE)))   #@ across || na.rm = TRUE
#% A: SBP 132.3, DBP 59.7 and BMI 23.0. across() applies the function to each listed column inside summarise().

# Q1. What does \(x) mean(x, na.rm = TRUE) stand for, and what is x?
#% A: a small unnamed function; x stands for "the column" that across() hands it, one column at a time.

# ── Task 2 ──────────────────────────────────────────────────────
# Goal: across() with SEVERAL functions: the mean and the SD of sbp and bmi, with names.
ncd |> summarise(across(c(sbp, bmi), list(mean = \(x) mean(x, na.rm = TRUE), sd = \(x) sd(x, na.rm = TRUE))))   #@ list(
#% A: four columns named sbp_mean (132), sbp_sd (16.8), bmi_mean (23.0) and bmi_sd (3.6).

# ── Task 3 ──────────────────────────────────────────────────────
# Goal: Pick columns by TYPE instead of by name: the mean of every numeric column.
ncd |> summarise(across(where(is.numeric), \(x) round(mean(x, na.rm = TRUE), 1)))   #@ where(is.numeric)
#% A: the means of id, age (48.4), bmi, waist, salt_g, sbp, dbp and htn (0.3: the proportion with hypertension). Picking by type is shorter but includes columns you may not want (id): check the list.

# ── Task 4 ──────────────────────────────────────────────────────
# Goal: A for loop: print the mean of each of three variables, one line each.
for (v in c("sbp", "dbp", "bmi")) {
  cat(v, ": mean", round(mean(ncd[[v]], na.rm = TRUE), 1), "\n")     #@ ncd[[v]]
}
#% A: sbp 132.3, dbp 59.7, bmi 23. ncd[[v]] picks the column WHOSE NAME is stored in v; ncd$v would look for a column called "v" and return NULL.

# Q4. What goes wrong if you write ncd$v inside the loop?
#% A: $ looks for a column literally called "v", finds none and returns NULL, so mean() gives a warning and NA. [[ ]] uses the text stored in v.

# ── Task 5 ──────────────────────────────────────────────────────
# Goal: Collect results instead of printing them: a named vector of means with sapply().
sapply(ncd[c("sbp", "dbp", "bmi")], mean, na.rm = TRUE)             #@ sapply
#% A: a named vector (sbp, dbp, bmi). sapply() returns one result per item, already collected: no empty vector to grow by hand.

# ── Task 6 ──────────────────────────────────────────────────────
# Goal: One t-test per outcome (sbp, dbp, bmi) comparing women and men, results in one table.
outcomes <- c("sbp", "dbp", "bmi")
res <- map_dfr(outcomes, \(y) {
  t <- t.test(reformulate("sex", y), data = ncd)                    #@ reformulate
  tibble(outcome = y, difference = unname(diff(rev(t$estimate))), p = t$p.value)
})
res$p_holm <- p.adjust(res$p, method = "holm")                    #@ "holm"
res
#% A: women minus men: SBP -3.8 mmHg (p = 0.006), DBP -1.6 (p = 0.039), BMI +0.4 (p = 0.19). After the Holm adjustment for three tests: 0.018, 0.077 and 0.19, so only SBP stays below 0.05. reformulate("sex", y) builds the formula y ~ sex from text so the loop can change the outcome.

# Q6. You ran three tests. What should you do about the three p-values?
#% A: adjust for the number of tests (Holm or Bonferroni) or label them exploratory: every extra test is another chance of a false positive. Decide the main comparison in advance.

# ── Task 7 ──────────────────────────────────────────────────────
# Goal: Your own function: the percentage of values at or above a cut-off. Test it on a case where you know the answer.
pct_above <- function(x, cut) {
  mean(x >= cut, na.rm = TRUE) * 100                                #@ mean(x >= cut
}
pct_above(c(1, 5, 10, 20), 10)                                      #@ 10
pct_above(ncd$sbp, 140)
#% A: 50 (the two values 10 and 20 are at or above 10: 2 of 4); then the share of adults with SBP of 140 or more: 32%. A function is tested on a case with a known answer.
