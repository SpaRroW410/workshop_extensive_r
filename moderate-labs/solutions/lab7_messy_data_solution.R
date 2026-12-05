# ═══════════════════════════════════════════════════════════════
# LAB 7 — Messy Data Dungeon: look first, change second, keep a log
# Moderate track | Session 7 (page: Cleaning Messy Data) | about 35 minutes
# Replace every ___ with the missing code. Hints describe the GOAL.
# Data: data/ncd_messy.csv (synthetic field survey, 313 rows; 300 people were surveyed)
# Never edit the raw file: this script reads it and makes a clean copy.
# ═══════════════════════════════════════════════════════════════

# ── Setup ───────────────────────────────────────────────────────
library(tidyverse)
library(janitor)
p <- file.path(c(".", "..", "../.."), "data", "ncd_messy.csv")     # finds data/ from the project root or a subfolder
raw <- read_csv(p[file.exists(p)][1], show_col_types = FALSE)

# ── Task 1 ──────────────────────────────────────────────────────
# Goal: Look before you change: rows, column names and types.
nrow(raw)
glimpse(raw)                                                        #@ glimpse
#% A: 313 rows (but 300 people were surveyed: expect duplicates). Awkward names (Pt ID, Age (yrs)); Age (yrs) and Salt g/day are text (chr), and SBP reaches 1350.

# Q1. Name three problems you can already see before changing anything.
#% A: any three of: awkward column names; age and salt stored as text; sex written in eight ways; two date formats; an impossible SBP such as 1350; 313 rows for 300 people.

# ── Task 2 ──────────────────────────────────────────────────────
# Goal: Tidy the column names, then count the labels in sex.
d <- raw |> clean_names()                                           #@ clean_names
names(d)
count(d, sex)                                                       #@ count
#% A: lower-case names with underscores (pt_id, age_yrs, salt_g_day). sex has eight spellings (F, FEMALE, Female, female, M, MALE, Male, male) for two categories.

# ── Task 3 ──────────────────────────────────────────────────────
# Goal: Make sex consistent (Male/Female) and trim stray spaces in residence. Check again after each change.
d <- d |> mutate(sex = case_when(str_to_lower(sex) %in% c("m", "male") ~ "Male",
                                 str_to_lower(sex) %in% c("f", "female") ~ "Female"))   #@ str_to_lower || "Female"
d <- d |> mutate(residence = str_trim(residence))                   #@ str_trim
count(d, sex)
count(d, residence)
#% A: only Male and Female remain, and no NA appeared (so every label was recognised); residence has two values after trimming ("Urban " and "Urban" were different to R).

# Q3. Why is there no `TRUE ~ ...` catch-all line in the case_when() above?
#% A: a label the rule does not recognise should show up as NA in the check, not be hidden under a guessed category. Here none did: 151 women and 162 men.

# ── Task 4 ──────────────────────────────────────────────────────
# Goal: Fix the types: age and salt are text. Which entries are not plain numbers? Then convert.
d |> filter(is.na(parse_number(age_yrs))) |> count(age_yrs)         #@ parse_number
d <- d |> mutate(age = parse_number(age_yrs), salt_g = parse_number(salt_g_day))
summary(d$salt_g)
#% A: three ages are the word "unknown" (they become NA); salt has nine entries such as "NA g" that hold no number. parse_number("7.2 g") reads 7.2 and drops the unit, while as.numeric("7.2 g") would give NA. Always look at what turned into NA before accepting a conversion.

# ── Task 5 ──────────────────────────────────────────────────────
# Goal: Dates come in two formats (2025-03-14 and 14/03/2025). Parse each format and combine; count what failed.
d <- d |> mutate(visit = coalesce(ymd(visit_date, quiet = TRUE), dmy(visit_date, quiet = TRUE)))   #@ coalesce
sum(is.na(d$visit))                                                 #@ is.na
#% A: 0: every date was read by one of the two formats. Never guess a date format for the whole column; parse each format and combine.

# ── Task 6 ──────────────────────────────────────────────────────
# Goal: Placeholders and impossible values: 999 means "unknown" for age; SBP below 60 or above 300 is impossible. Set both to NA (do not delete rows, do not fill with the mean).
summary(d$sbp)
d <- d |> mutate(age = na_if(age, 999),                             #@ na_if
                 sbp = if_else(sbp < 60 | sbp > 300, NA_real_, sbp))
colSums(is.na(d[c("age", "sbp")]))
#% A: age is NA for 7 people (4 coded 999 plus the 3 "unknown") and SBP for 6 (values such as 0 and 1350). Setting to NA keeps the row (its other values are still useful) and is honest about what is unknown.

# Q6. Why set impossible values to NA instead of replacing them with the mean?
#% A: a mean would invent a measurement that nobody made and shrink the spread; NA says "unknown" and every analysis then handles it openly (and you report how many).

# ── Task 7 ──────────────────────────────────────────────────────
# Goal: Duplicates: exact copies versus the same ID with different values.
nrow(d); nrow(distinct(d))                                          #@ distinct
d |> get_dupes(pt_id) |> select(pt_id, age, sbp, visit_date) |> head(6)   #@ get_dupes
#% A: 313 rows become 303 after removing 10 exact copies. There are 300 distinct IDs, so 3 rows still repeat an ID with DIFFERENT values: a repeat visit, a re-entry or a wrong ID. Check the source forms; do not drop one blindly.

# ── Task 8 ──────────────────────────────────────────────────────
# Goal: Write the cleaning log: what you changed and how many rows it touched.
tibble(step = c("rows in raw file", "after removing exact duplicates", "age placeholders set to NA", "impossible SBP set to NA"),
       n = c(nrow(raw), nrow(distinct(raw)), sum(raw$`Age (yrs)` == "999", na.rm = TRUE), sum(raw$SBP < 60 | raw$SBP > 300, na.rm = TRUE)))   #@ raw$SBP
#% A: 313 rows in the raw file; 303 after exact duplicates; 4 age placeholders; 6 impossible SBP values. The SBP count must come from the RAW data: counting after the fix would always give 0. This table goes in the methods section.
