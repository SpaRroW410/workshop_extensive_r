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

# ── Task 2 ──────────────────────────────────────────────────────
# Goal: ONE numeric variable: draw weekly physical activity (hours) as a histogram. Is it symmetric?
ggplot(ncd, aes(x = activity)) +
  ___(binwidth = 1)
summary(ncd$activity)

# Q2. What does the long right tail tell you about the choice between mean and median?

# ── Task 3 ──────────────────────────────────────────────────────
# Goal: Numeric by category: systolic pressure by smoking status, as a box plot. Look for outliers.
ncd |> filter(___(smoker)) |>
  ggplot(aes(x = factor(smoker), y = sbp)) +
  ___()

# Q3. What is an outlier on a box plot, and what do you do about one?

# ── Task 4 ──────────────────────────────────────────────────────
# Goal: TWO numeric variables with 2,000 points: age and sbp. Points overlap (overplotting): make them see-through.
ggplot(ncd, aes(x = age, y = sbp)) +
  geom_point(___ = 0.2)

# ── Task 5 ──────────────────────────────────────────────────────
# Goal: Facets: the same scatter plot in one panel per sex.
ggplot(ncd, aes(x = age, y = sbp)) +
  geom_point(alpha = 0.2) +
  facet_wrap(~ ___)

# ── Task 6 ──────────────────────────────────────────────────────
# Goal: The PATTERN of missing data: what share of each variable is missing? Plot it as a horizontal bar chart, largest first.
miss <- ncd |>
  summarise(across(everything(), \(x) mean(___(x)))) |>
  pivot_longer(everything(), names_to = "variable", values_to = "share_missing") |>
  filter(share_missing > 0)
ggplot(miss, aes(x = share_missing, y = ___(variable, share_missing))) +
  geom_col() +
  labs(x = "Share missing", y = NULL)

# Q6. Is HbA1c missing equally in all education groups? (Draw or compute it before you answer.)
ncd |> group_by(education) |> summarise(n = n(), pct_missing_hba1c = round(100 * mean(is.na(hba1c))))

# ── Task 7 ──────────────────────────────────────────────────────
# Goal: Make one plot ready for others: add a title, axis labels with units, and remove clutter with a minimal theme.
ggplot(ncd, aes(x = age, y = sbp)) +
  geom_point(alpha = 0.2) +
  ___(title = "Systolic pressure rises with age",
       x = "Age (years)", y = "Systolic BP (mmHg)") +
  ___()
