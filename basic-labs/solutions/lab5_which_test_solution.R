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
#% A: a) Welch two-sample t-test; b) chi-square test (Fisher's exact if an expected count is small); c) paired t-test; d) Wilcoxon rank-sum (Mann-Whitney) test.

# ── Task 2 ──────────────────────────────────────────────────────
# Goal: Systolic pressure in women and men: two independent groups, a continuous outcome.
t.test(sbp ~ sex, data = ncd)                                       #@ t.test || sbp ~ sex
#% A (Q2): means 132.1 (women) and 133.8 (men); 95% CI for women minus men -5.3 to 2.0; p = 0.38. No evidence of a difference: a difference of a few mmHg either way is still compatible with the data. This is NOT proof that the groups are the same.

# Q2. The CI is -5.3 to 2.0. Which group is subtracted from which, and what does the CI tell you?
#% A: the first group minus the second (women minus men). The interval includes 0, so no difference is compatible with the data, and so are small differences either way.

# ── Task 3 ──────────────────────────────────────────────────────
# Goal: The same test for tobacco users and non-users.
t.test(sbp ~ tobacco, data = ncd)                                   #@ tobacco
#% A (Q3): means 131.3 (No) and 137.4 (Yes); difference (No minus Yes) -6.0, 95% CI -10.1 to -1.9; p = 0.005. Tobacco users have a higher mean pressure; the interval excludes 0. The data are observational: an association, not proof of cause.

# Q3. Write one sentence for a report: direction, size with its 95% CI, and the test.
#% A: "Systolic pressure was 6.0 mmHg higher in tobacco users than in non-users (95% CI 1.9 to 10.1; Welch t-test, p = 0.005)."

# ── Task 4 ──────────────────────────────────────────────────────
# Goal: Hypertension (htn) and tobacco: make the table, look at the expected counts, then run chi-square.
tab <- table(ncd$tobacco, ncd$htn)
tab
prop.table(tab, 1)                                                  #@ prop.table
chisq.test(tab)$expected                                            #@ $expected
chisq.test(tab)                                                     #@ chisq.test
#% A (Q4): 29% of non-users and 43% of tobacco users have hypertension. All expected counts are above 26 (well above 5), so chi-square is fine: p = 0.033.

# Q4. Why do you look at the expected counts before reading the p-value?
#% A: chi-square is only reliable when the expected counts are large enough (about 5 or more in every cell). With small counts use Fisher's exact test.

# ── Task 5 ──────────────────────────────────────────────────────
# Goal: The same patients before and after: select the intervention group and run a PAIRED test.
inter <- subset(bp, group == "Intervention")                        #@ "Intervention"
t.test(inter$sbp_baseline, inter$sbp_followup, paired = TRUE)       #@ TRUE
#% A (Q5): 60 patients; mean fall 7.2 mmHg (95% CI 5.1 to 9.4), p < 0.001. paired = TRUE compares each patient with themselves.

# Q5. What would be wrong with treating baseline and follow-up as two independent groups?
#% A: the 60 patients appear in both columns. An independent-groups test ignores that, wastes the pairing and gives the wrong standard error (usually too wide).

# ── Task 6 ──────────────────────────────────────────────────────
# Goal: The rank-based alternative for tobacco and systolic pressure, and compare with Task 3.
wilcox.test(sbp ~ tobacco, data = ncd)                              #@ wilcox.test
#% A (Q6): p = 0.004: the same conclusion as the t-test (p = 0.005). When both tests agree, the choice does not matter; report the one you planned in advance.

# Q6. In one sentence each: what does a p-value say, and what does it NOT say?
#% A: a p-value says how surprising data like these would be if there were no true difference. It does not give the probability that the null hypothesis is true, nor the size of the difference, and a large p is not proof of no difference.
