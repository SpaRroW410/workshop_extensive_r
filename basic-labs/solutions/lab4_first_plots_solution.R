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
ggplot(ncd, aes(x = sbp)) +                                         #@ aes(x = sbp)
  geom_histogram(binwidth = 5)                                      #@ geom_histogram
#% A: roughly bell-shaped, centred near 132 mmHg (the median), from 96 to 183. A histogram shows the shape of ONE continuous variable.

# Q1. Describe the shape in one sentence. What happens if binwidth is 1 or 50?
#% A: symmetric with one peak. Binwidth 1 gives a ragged, noisy picture; binwidth 50 only 3-4 bars that hide the shape.

# ── Task 2 ──────────────────────────────────────────────────────
# Goal: ONE categorical variable -> a bar chart of counts. Draw the number of adults at each education level.
ggplot(ncd, aes(x = education)) +
  geom_bar()                                                        #@ geom_bar
#% A: Graduate+ 92, Secondary 81, Primary 75, No schooling 45. geom_bar() counts the rows itself; the bars are in alphabetical order unless you set the factor levels.

# ── Task 3 ──────────────────────────────────────────────────────
# Goal: a CONTINUOUS variable by a CATEGORY -> a box plot. Compare systolic pressure in women and men.
ggplot(ncd, aes(x = sex, y = sbp)) +                                #@ y = sbp
  geom_boxplot()                                                    #@ geom_boxplot
#% A: the two boxes are almost level: median 131 mmHg in women and 132 in men, with similar spread. The box is the middle half of the data, the line the median.

# Q3. Which sex has the higher median, and is the difference large compared with the spread?
#% A: men by 1 mmHg, which is tiny compared with the spread of the boxes (about 20 mmHg). A plot cannot prove a difference: that needs a test (Session 5).

# ── Task 4 ──────────────────────────────────────────────────────
# Goal: TWO continuous variables -> a scatter plot. BMI on the x axis, waist on the y axis, points coloured by sex and see-through (alpha).
ggplot(ncd, aes(x = bmi, y = waist, colour = sex)) +                #@ colour = sex
  geom_point(alpha = 0.6)                                           #@ geom_point
#% A: a clear upward trend: adults with a higher BMI have a larger waist (correlation 0.95). The two colours overlap: sex does not change the pattern much. R warns that 6 rows with a missing BMI were removed: read warnings, do not ignore them.

# ── Task 5 ──────────────────────────────────────────────────────
# Goal: Make the plot publication-ready: add a title, axis labels and a clean theme to the scatter plot.
ggplot(ncd, aes(x = bmi, y = waist, colour = sex)) +
  geom_point(alpha = 0.6) +
  labs(title = "Waist circumference rises with BMI",                #@ labs
       x = "BMI (kg/m²)", y = "Waist (cm)", colour = "Sex") +
  theme_minimal()                                                   #@ theme_minimal
#% A: a labelled plot with units. Always label axes with units and name the legend.

# ── Task 6 ──────────────────────────────────────────────────────
# Goal: Facets: the same scatter plot in one panel for Urban and one for Rural adults.
ggplot(ncd, aes(x = bmi, y = waist)) +
  geom_point(alpha = 0.6) +
  facet_wrap(~ residence)                                           #@ facet_wrap
#% A: two panels with the same upward pattern in both: residence does not change the BMI-waist relationship. facet_wrap() splits one plot into small multiples by a variable.

# Q6. Write the grammar in words: what is the data, the aesthetic mapping, the geom and the facet in Task 6?
#% A: data = ncd; mapping = BMI on x, waist on y; geom = points (alpha 0.6); facet = one panel per residence.
