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
nrow(round1); nrow(round2)                                          #@ nrow(round2)
identical(names(round1), names(round2))                             #@ names(round2)
#% A: 300 and 300; TRUE. Same columns, different people: stack the rows.

# ── Task 2 ──────────────────────────────────────────────────────
# Goal: Stack the two rounds into one table called survey.
survey <- bind_rows(round1, round2)                                 #@ bind_rows
nrow(survey)
#% A: 600 people. bind_rows() stacks tables with the same columns; cbind() would be wrong here (different people).

# Q2. Why is cbind(round1, round2) the wrong tool here?
#% A: cbind() pastes side by side by position: it would make a table with 30 columns for 300 people and mix up who is who. These are different people with the same columns, so rows must be stacked.

# ── Task 3 ──────────────────────────────────────────────────────
# Goal: Before joining to the villages table, check that its key (village) is unique.
count(villages, village) |> filter(n > 1)                           #@ n > 1
nrow(villages)                                                      #@ nrow
#% A: no village appears twice (0 rows printed), 20 villages. A key that is unique in the table you join TO means the join cannot multiply rows.

# ── Task 4 ──────────────────────────────────────────────────────
# Goal: Add the village information to every person (keep everyone, even if a village were missing).
survey2 <- left_join(survey, villages, by = "village")              #@ left_join || "village"
nrow(survey2)
ncol(survey) ; ncol(survey2)                                        #@ ncol(survey2)
#% A: still 600 rows (a left join keeps every person once); 15 columns became 18: three new ones (district, distance_to_phc_km, phc_in_village).

# Q4. What would nrow(survey2) show if a village appeared twice in villages?
#% A: more than 600 rows: every person from that village would appear twice. That is why Task 3 checks the key first.

# ── Task 5 ──────────────────────────────────────────────────────
# Goal: Audit the merge: does any person have no matching village?
anti_join(survey, villages, by = "village") |> nrow()               #@ anti_join
sum(is.na(survey2$district))                                        #@ is.na
#% A: 0 and 0: every person found a village. A non-zero count would mean a typo in the key or a village missing from the table.

# ── Task 6 ──────────────────────────────────────────────────────
# Goal: Use the merged table: how many people live in villages with and without a health centre (PHC), and their mean systolic pressure?
survey2 |>
  group_by(phc_in_village) |>                                       #@ group_by
  summarise(n = n(), mean_sbp = round(mean(sbp), 1))                #@ mean(sbp)
#% A: 322 people live in villages without a PHC and 278 in villages with one; mean SBP 133 vs 132 mmHg (almost the same). This is what a join is for: a village-level variable used on person-level rows.
