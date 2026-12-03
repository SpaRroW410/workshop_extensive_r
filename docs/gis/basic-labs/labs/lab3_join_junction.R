# ═══════════════════════════════════════════════════════════════
# LAB 3 — Join Junction: stack, join, and audit a merge
# Basic track | Session 3 (page: Merging Datasets) | about 20 minutes
# Replace every ___ with the missing code. Hints describe the GOAL.
# Data: data/ncd_round1.csv, data/ncd_round2.csv, data/villages.csv (synthetic)
# ═══════════════════════════════════════════════════════════════

# ── Setup ───────────────────────────────────────────────────────
library(dplyr)
library(readr)
find <- function(f) { p <- file.path(c(".", "..", "../.."), "data", f); p[file.exists(p)][1] }   # finds data/ from the project root or a subfolder
round1   <- read_csv(find("ncd_round1.csv"), show_col_types = FALSE)
round2   <- read_csv(find("ncd_round2.csv"), show_col_types = FALSE)
villages <- read_csv(find("villages.csv"),   show_col_types = FALSE)

# ── Task 1 ──────────────────────────────────────────────────────
# Goal: How many people in each round, and do the two rounds have the same columns?
nrow(round1); ___
identical(names(round1), ___)

# ── Task 2 ──────────────────────────────────────────────────────
# Goal: Stack the two rounds into one table called survey.
survey <- ___(round1, round2)
nrow(survey)

# Q2. Why is cbind(round1, round2) the wrong tool here?

# ── Task 3 ──────────────────────────────────────────────────────
# Goal: Before joining to the villages table, check that its key (village) is unique.
count(villages, village) |> filter(___)
___(villages)

# ── Task 4 ──────────────────────────────────────────────────────
# Goal: Add the village information to every person (keep everyone, even if a village were missing).
survey2 <- ___(survey, villages, by = ___)
nrow(survey2)
ncol(survey) ; ___

# Q4. What would nrow(survey2) show if a village appeared twice in villages?

# ── Task 5 ──────────────────────────────────────────────────────
# Goal: Audit the merge: does any person have no matching village?
___(survey, villages, by = "village") |> nrow()
sum(___(survey2$district))

# ── Task 6 ──────────────────────────────────────────────────────
# Goal: Use the merged table: how many people live in villages with and without a health centre (PHC), and their mean systolic pressure?
survey2 |>
  ___(phc_in_village) |>
  summarise(n = n(), mean_sbp = round(___, 1))
