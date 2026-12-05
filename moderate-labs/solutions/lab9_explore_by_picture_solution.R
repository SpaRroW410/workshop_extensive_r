# ═══════════════════════════════════════════════════════════════
# LAB 9 — Explore by Picture: match the plot to the data, then look for skew, outliers, overplotting and missing values
# Moderate track | Session 9 (page: Matching Data to Plots) | about 35 minutes
# Replace every ___ with the missing code. Hints describe the GOAL.
# Data: data/ncd_missing.csv (synthetic cohort, 2,000 adults; some measurements are missing)
# Each task draws a plot: look at it, then answer the Q lines in the comments.
# ═══════════════════════════════════════════════════════════════

# ── Setup ───────────────────────────────────────────────────────
library(tidyverse)
p <- file.path(c(".", "..", "../.."), "data", "ncd_missing.csv")   # finds data/ from the project root or a subfolder
ncd <- read_csv(p[file.exists(p)][1], show_col_types = FALSE)

# ── Task 1 ──────────────────────────────────────────────────────
# Goal: Write down the plot for each data type (no code): one numeric variable; one categorical variable; numeric by category; two numeric variables.
#% A: histogram or density; bar chart of counts; box plot (or violin); scatter plot.

# ── Task 2 ──────────────────────────────────────────────────────
# Goal: ONE numeric variable: draw weekly physical activity (hours) as a histogram. Is it symmetric?
ggplot(ncd, aes(x = activity)) +
  geom_histogram(binwidth = 1)                                      #@ geom_histogram
summary(ncd$activity)
#% A (Q2): right-skewed: most adults are between 0 and 6 hours, with a long tail up to 24.1 (mean 3.8 above the median 3.2). 245 adults have no value (the warning says "Removed 245 rows"). For a skewed variable report the median (IQR).

# Q2. What does the long right tail tell you about the choice between mean and median?

# ── Task 3 ──────────────────────────────────────────────────────
# Goal: Numeric by category: systolic pressure by smoking status, as a box plot. Look for outliers.
ncd |> filter(!is.na(smoker)) |>                                    #@ !is.na
  ggplot(aes(x = factor(smoker), y = sbp)) +
  geom_boxplot()                                                    #@ geom_boxplot
#% A (Q3): the smokers' box sits a little higher (mean 126.7 vs 123.6 mmHg); points beyond the whiskers are possible outliers, to be checked against the source, not deleted because they look odd.

# Q3. What is an outlier on a box plot, and what do you do about one?

# ── Task 4 ──────────────────────────────────────────────────────
# Goal: TWO numeric variables with 2,000 points: age and sbp. Points overlap (overplotting): make them see-through.
ggplot(ncd, aes(x = age, y = sbp)) +
  geom_point(alpha = 0.2)                                           #@ alpha
#% A: a positive trend (correlation about 0.44) that is easier to see with alpha = 0.2: dense areas look darker. Without alpha 2,000 solid dots would hide the density.

# ── Task 5 ──────────────────────────────────────────────────────
# Goal: Facets: the same scatter plot in one panel per sex.
ggplot(ncd, aes(x = age, y = sbp)) +
  geom_point(alpha = 0.2) +
  facet_wrap(~ sex)                                                 #@ sex
#% A: two panels (1,020 women and 980 men) with the same upward trend in both.

# ── Task 6 ──────────────────────────────────────────────────────
# Goal: The PATTERN of missing data: what share of each variable is missing? Plot it as a horizontal bar chart, largest first.
miss <- ncd |>
  summarise(across(everything(), \(x) mean(is.na(x)))) |>           #@ is.na
  pivot_longer(everything(), names_to = "variable", values_to = "share_missing") |>
  filter(share_missing > 0)
ggplot(miss, aes(x = share_missing, y = reorder(variable, share_missing))) +   #@ reorder
  geom_col() +
  labs(x = "Share missing", y = NULL)
#% A (Q6): BMI is missing for 26.4% of adults, HbA1c 20.6%, activity 12.2%, smoking 9.2%, SBP 5.9%; id, age, sex and education are complete. Ordering the bars makes the problem variables obvious.

# Q6. Is HbA1c missing equally in all education groups? (Draw or compute it before you answer.)
ncd |> group_by(education) |> summarise(n = n(), pct_missing_hba1c = round(100 * mean(is.na(hba1c))))
#% A: about 20-21% in every group (None 20, Primary 21, Secondary+ 21): no obvious pattern by education. A plot can show whether missingness depends on another variable; it cannot prove that it does not.

# ── Task 7 ──────────────────────────────────────────────────────
# Goal: Make one plot ready for others: add a title, axis labels with units, and remove clutter with a minimal theme.
ggplot(ncd, aes(x = age, y = sbp)) +
  geom_point(alpha = 0.2) +
  labs(title = "Systolic pressure rises with age",                  #@ labs
       x = "Age (years)", y = "Systolic BP (mmHg)") +
  theme_minimal()                                                   #@ theme_minimal
#% A: a labelled plot with units and no unnecessary decoration (the principle: maximise the information per unit of ink).
