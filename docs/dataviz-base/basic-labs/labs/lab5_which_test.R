# ═══════════════════════════════════════════════════════════════
# LAB 5 — Which Test? Match the question to the test, run it, read it
# Basic track | Session 5 (page: Statistical Tests and Analysis) | about 35 minutes
# Replace every ___ with the missing code. Hints describe the GOAL.
# Data: data/ncd_round1.csv (survey of 300 adults) and data/bp_followup.csv (120 patients, before and after)
# ═══════════════════════════════════════════════════════════════

# ── Setup ───────────────────────────────────────────────────────
library(readr)
find <- function(f) { p <- file.path(c(".", "..", "../.."), "data", f); p[file.exists(p)][1] }   # finds data/ from the project root or a subfolder
ncd <- read_csv(find("ncd_round1.csv"),   show_col_types = FALSE)
bp  <- read_csv(find("bp_followup.csv"), show_col_types = FALSE)

# ── Task 1 ──────────────────────────────────────────────────────
# Goal: Choose the test for each question (write the name in a comment; no code).
# a) Is mean systolic pressure different in women and men?
# b) Is hypertension (yes/no) associated with tobacco use (yes/no)?
# c) Did systolic pressure fall between baseline and follow-up in the SAME patients?
# d) Is systolic pressure different in people who use tobacco, when the outcome is clearly skewed?

# ── Task 2 ──────────────────────────────────────────────────────
# Goal: Systolic pressure in women and men: two independent groups, a continuous outcome.
___(___, data = ncd)

# Q2. The CI is -5.3 to 2.0. Which group is subtracted from which, and what does the CI tell you?

# ── Task 3 ──────────────────────────────────────────────────────
# Goal: The same test for tobacco users and non-users.
t.test(sbp ~ ___, data = ncd)

# Q3. Write one sentence for a report: direction, size with its 95% CI, and the test.

# ── Task 4 ──────────────────────────────────────────────────────
# Goal: Hypertension (htn) and tobacco: make the table, look at the expected counts, then run chi-square.
tab <- table(ncd$tobacco, ncd$htn)
tab
___(tab, 1)
chisq.test(tab)___
___(tab)

# Q4. Why do you look at the expected counts before reading the p-value?

# ── Task 5 ──────────────────────────────────────────────────────
# Goal: The same patients before and after: select the intervention group and run a PAIRED test.
inter <- subset(bp, group == ___)
t.test(inter$sbp_baseline, inter$sbp_followup, paired = ___)

# Q5. What would be wrong with treating baseline and follow-up as two independent groups?

# ── Task 6 ──────────────────────────────────────────────────────
# Goal: The rank-based alternative for tobacco and systolic pressure, and compare with Task 3.
___(sbp ~ tobacco, data = ncd)

# Q6. In one sentence each: what does a p-value say, and what does it NOT say?
