# ═══════════════════════════════════════════════════════════════
# LAB 4 — First Plots: the grammar of graphics and choosing the right plot
# Basic track | Session 4 (page: Grammar of Graphics) | about 30 minutes
# Replace every ___ with the missing code. Hints describe the GOAL.
# Data: data/ncd_round1.csv (synthetic NCD survey, 300 adults)
# Each task draws a plot: look at it, then answer the Q lines in the comments.
# ═══════════════════════════════════════════════════════════════

# ── Setup ───────────────────────────────────────────────────────
library(ggplot2)
library(readr)
p <- file.path(c(".", "..", "../.."), "data", "ncd_round1.csv")    # finds data/ from the project root or a subfolder
ncd <- read_csv(p[file.exists(p)][1], show_col_types = FALSE)

# ── Task 1 ──────────────────────────────────────────────────────
# Goal: ONE continuous variable -> a histogram. Draw systolic pressure in bins of 5 mmHg.
ggplot(ncd, ___) +
  ___(binwidth = 5)

# Q1. Describe the shape in one sentence. What happens if binwidth is 1 or 50?

# ── Task 2 ──────────────────────────────────────────────────────
# Goal: ONE categorical variable -> a bar chart of counts. Draw the number of adults at each education level.
ggplot(ncd, aes(x = education)) +
  ___()

# ── Task 3 ──────────────────────────────────────────────────────
# Goal: a CONTINUOUS variable by a CATEGORY -> a box plot. Compare systolic pressure in women and men.
ggplot(ncd, aes(x = sex, ___)) +
  ___()

# Q3. Which sex has the higher median, and is the difference large compared with the spread?

# ── Task 4 ──────────────────────────────────────────────────────
# Goal: TWO continuous variables -> a scatter plot. BMI on the x axis, waist on the y axis, points coloured by sex and see-through (alpha).
ggplot(ncd, aes(x = bmi, y = waist, ___)) +
  ___(alpha = 0.6)

# ── Task 5 ──────────────────────────────────────────────────────
# Goal: Make the plot publication-ready: add a title, axis labels and a clean theme to the scatter plot.
ggplot(ncd, aes(x = bmi, y = waist, colour = sex)) +
  geom_point(alpha = 0.6) +
  ___(title = "Waist circumference rises with BMI",
       x = "BMI (kg/m²)", y = "Waist (cm)", colour = "Sex") +
  ___()

# ── Task 6 ──────────────────────────────────────────────────────
# Goal: Facets: the same scatter plot in one panel for Urban and one for Rural adults.
ggplot(ncd, aes(x = bmi, y = waist)) +
  geom_point(alpha = 0.6) +
  ___(~ residence)

# Q6. Write the grammar in words: what is the data, the aesthetic mapping, the geom and the facet in Task 6?
