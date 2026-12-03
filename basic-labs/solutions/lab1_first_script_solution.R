# ═══════════════════════════════════════════════════════════════
# LAB 1 — Your First Script: objects, types, factors, missing values, reading data
# Basic track | Session 1 (page: Introduction to R) | about 25 minutes
# Replace every ___ with the missing code. Hints describe the GOAL.
# Data: data/ncd_round1.csv (synthetic NCD survey, 300 adults). Work in an RStudio PROJECT
# whose folder contains data/ so that "data/ncd_round1.csv" works.
# ═══════════════════════════════════════════════════════════════

# ── Task 1 ──────────────────────────────────────────────────────
# Goal: Make a vector of four systolic pressures and look at its type.
sbp <- c(118, 126, 140, 132)                                        #@ c(
class(sbp)                                                          #@ class
sbp[2]                                                              #@ [2]
mean(sbp)
#% A: "numeric"; 126 (R counts from 1); mean 129.

# Q1. What does sbp[2] return, and why is it not 118?
#% A: 126, the second value. R counts positions from 1 (not 0), and the index picks the element at that position.

# ── Task 2 ──────────────────────────────────────────────────────
# Goal: Text that looks like numbers is text. Fix it so the mean works.
age_text <- c("45", "52", "38")
class(age_text)
age <- as.numeric(age_text)                                         #@ as.numeric
mean(age)
#% A: "character"; after as.numeric() the mean is 45. mean(age_text) would fail (warning, NA).

# ── Task 3 ──────────────────────────────────────────────────────
# Goal: A factor: look at its levels, then set the reference level deliberately.
res <- factor(c("Urban", "Rural", "Urban"))
levels(res)                                                         #@ levels
res2 <- factor(c("Urban", "Rural", "Urban"), levels = c("Urban", "Rural"))   #@ levels =
levels(res2)
#% A: "Rural" "Urban" (alphabetical: Rural would be the reference in a model); then "Urban" "Rural" (Urban is the reference).

# Q3. Which level is the reference level in res, and why?
#% A: "Rural", because R sorts levels alphabetically and the first level is the reference in a model. Set levels = yourself to choose.

# ── Task 4 ──────────────────────────────────────────────────────
# Goal: Missing values spread. Compute the mean weight with and without the missing value.
wt <- c(60, 72, NA, 58)
mean(wt)
mean(wt, na.rm = TRUE)                                              #@ TRUE
#% A: NA, then 63.33. na.rm = TRUE drops the missing value for this calculation; report that you did.

# ── Task 5 ──────────────────────────────────────────────────────
# Goal: Load the tidyverse reader, read the survey file and look at it.
library(readr)                                                      #@ readr
ncd <- read_csv("data/ncd_round1.csv", show_col_types = FALSE)      #@ read_csv
dim(ncd)                                                            #@ dim
head(ncd, 3)
#% A: 300 rows and 15 columns. library() must be called in every new R session; install.packages() only once.

# ── Task 6 ──────────────────────────────────────────────────────
# Goal: Inspect before analysing: column types, missing values, a quick summary, a count.
str(ncd)
sum(is.na(ncd$bmi))                                                 #@ is.na
summary(ncd$sbp)                                                    #@ summary
table(ncd$sex)                                                      #@ table
#% A: 6 adults have no BMI; systolic pressure runs from 96 to 183 (mean 133); 144 women and 156 men. Always count missing values before analysing.

# Q6. Which variables look like categories stored as text, and which should become factors?
#% A: village, sex, residence, education, tobacco, alcohol and phys_act are text (chr): turn the ones you analyse into factors with a chosen level order. htn is coded 0/1 (a yes/no outcome stored as a number): label it.
