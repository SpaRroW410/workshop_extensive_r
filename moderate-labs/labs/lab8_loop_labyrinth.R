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
ncd |> summarise(___(c(sbp, dbp, bmi), \(x) mean(x, ___)))

# Q1. What does \(x) mean(x, na.rm = TRUE) stand for, and what is x?

# ── Task 2 ──────────────────────────────────────────────────────
# Goal: across() with SEVERAL functions: the mean and the SD of sbp and bmi, with names.
ncd |> summarise(across(c(sbp, bmi), ___mean = \(x) mean(x, na.rm = TRUE), sd = \(x) sd(x, na.rm = TRUE))))

# ── Task 3 ──────────────────────────────────────────────────────
# Goal: Pick columns by TYPE instead of by name: the mean of every numeric column.
ncd |> summarise(across(___, \(x) round(mean(x, na.rm = TRUE), 1)))

# ── Task 4 ──────────────────────────────────────────────────────
# Goal: A for loop: print the mean of each of three variables, one line each.
for (v in c("sbp", "dbp", "bmi")) {
  cat(v, ": mean", round(mean(___, na.rm = TRUE), 1), "\n")
}

# Q4. What goes wrong if you write ncd$v inside the loop?

# ── Task 5 ──────────────────────────────────────────────────────
# Goal: Collect results instead of printing them: a named vector of means with sapply().
___(ncd[c("sbp", "dbp", "bmi")], mean, na.rm = TRUE)

# ── Task 6 ──────────────────────────────────────────────────────
# Goal: One t-test per outcome (sbp, dbp, bmi) comparing women and men, results in one table.
outcomes <- c("sbp", "dbp", "bmi")
res <- map_dfr(outcomes, \(y) {
  t <- t.test(___("sex", y), data = ncd)
  tibble(outcome = y, difference = unname(diff(rev(t$estimate))), p = t$p.value)
})
res$p_holm <- p.adjust(res$p, method = ___)
res

# Q6. You ran three tests. What should you do about the three p-values?

# ── Task 7 ──────────────────────────────────────────────────────
# Goal: Your own function: the percentage of values at or above a cut-off. Test it on a case where you know the answer.
pct_above <- function(x, cut) {
  ___, na.rm = TRUE) * 100
}
pct_above(c(1, 5, ___, 20), 10)
pct_above(ncd$sbp, 140)
