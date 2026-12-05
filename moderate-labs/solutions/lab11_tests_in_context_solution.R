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
prop.table(obs)                                                     #@ prop.table
chisq.test(obs, p = c(0.5, 0.5))                                    #@ chisq.test
#% A: 429 of 631 (68%) were screened; chi-square goodness of fit against 50% gives p < 0.001. The test only says "not 50%": the proportion says how many.

# Q1. Why report the proportion, not only the p-value?
#% A: the test only says the share is not 50%; the proportion (68%, 95% CI about 64 to 72%) says how large it is, which is what a reader needs.

# ── Task 2 ──────────────────────────────────────────────────────
# Goal: Two categorical variables: diabetes history by sex. Look at the EXPECTED counts first, then test, and report the difference in percentages with its CI.
tab <- table(p$sex_of_participants, p$past_history_of_diabetes)
tab
chisq.test(tab)$expected                                            #@ $expected
chisq.test(tab, correct = FALSE)
prop.test(tab[, "yes"], rowSums(tab), correct = FALSE)              #@ rowSums
#% A: 14 of 335 women (4.2%) and 13 of 296 men (4.4%); all expected counts are above 12, so chi-square is fine: p = 0.90. Difference (women minus men) -0.2 percentage points, 95% CI -3.6 to 3.2: no evidence of a difference.

# ── Task 3 ──────────────────────────────────────────────────────
# Goal: Small expected counts: diabetes by past hypertension. Check the expected counts and choose the test.
tab2 <- table(hypertension = p$past_history_of_hypertension, diabetes = p$past_history_of_diabetes)
tab2
round(chisq.test(tab2)$expected, 1)
fisher.test(tab2)                                                   #@ fisher.test
#% A (Q3): one expected count is 2.6 (below 5), so use Fisher's exact test: odds ratio 6.3 (95% CI 2.5 to 15.6), p < 0.001. The interval is wide because only 10 adults have both conditions.

# Q3. Which rule tells you to use Fisher instead of chi-square here?
#% A: in a 2 x 2 table, if ANY expected count is below 5 chi-square is unreliable (the approximation fails): use Fisher's exact test. The observed counts may be small; the EXPECTED counts decide.

# ── Task 4 ──────────────────────────────────────────────────────
# Goal: Paired categories: foot pain before and after the foot-care programme in the SAME adults. Test the change and look at who changed.
pain <- table(before = p$pain_foot_bfr, after = p$pain_foot_aftr)
pain
mcnemar.test(pain)                                                  #@ mcnemar.test
#% A (Q4): 104 adults went from pain to no pain and 17 from no pain to pain; McNemar p < 0.001. Only the adults who CHANGED carry information about change. The same people appear in both columns, so chi-square would be wrong.

# Q4. Why is chi-square the wrong test for this table?
#% A: chi-square assumes independent groups; here the same 631 adults are in both the "before" and the "after" rows, so the observations are paired. McNemar uses the 121 adults who changed (104 and 17).

# ── Task 5 ──────────────────────────────────────────────────────
# Goal: A numeric outcome in two groups: age by diabetes history. First look at the shape, then run Welch's t-test.
hist(p$age_of_participants)
shapiro.test(p$age_of_participants)$p.value
t.test(age_of_participants ~ past_history_of_diabetes, data = p)    #@ t.test
#% A (Q5): the histogram is a little right-skewed (skewness 0.7) and Shapiro-Wilk gives p < 0.001, because with 631 adults it flags even a mild departure. The groups (27 vs 604) are unequal in size, so Welch's t-test is the right choice: 53.8 vs 42.9 years, difference 10.9 (95% CI 6.4 to 15.4), p < 0.001.

# Q5. Shapiro-Wilk is "significant". Does that mean you must abandon the t-test? Why or why not?
#% A: no: with large samples the test flags trivial departures. With mild skew, a reasonable group size and Welch's test (which allows unequal spread and sizes) the t-test is sound. Decide from the plot, the skewness and the sample size, and report how you checked (the Statistical Analysis track goes into this).

# ── Task 6 ──────────────────────────────────────────────────────
# Goal: Many tests, many p-values: compare four measurements between adults with and without diabetes, then adjust for the number of tests.
vars <- c("age_of_participants", "sbp_in_mm_hg", "dbp_in_mm_hg", "height")
pv <- sapply(vars, \(v) t.test(reformulate("past_history_of_diabetes", v), data = p)$p.value)   #@ reformulate
round(pv, 4)
round(p.adjust(pv, method = "holm"), 4)                             #@ "holm"
#% A (Q6): raw p-values: age < 0.001, SBP 0.005, DBP 0.059, height 0.047. After the Holm adjustment for four tests: age < 0.001, SBP 0.016, DBP 0.094 and height 0.094: height is no longer below 0.05. Adjust a planned family of tests, and decide the main comparison in advance. (The SBP and DBP columns of this practice file hold a few entry errors; the Statistical Analysis track finds and corrects them.)

# Q6. You did four tests. What would you write in the methods about multiple testing?
#% A: e.g. "Four comparisons were made; p-values were adjusted with Holm's method (family-wise 5%)", or name them exploratory and unadjusted. Say which was the pre-planned primary comparison.
