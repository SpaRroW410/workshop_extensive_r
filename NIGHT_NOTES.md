# Notes — U2: Moderate track to standard (2026-12-05)

Branch `claude/u2-moderate`. Plan: `MODULES_PLAN.md` phase U2. Nothing needed a decision; the choices I made are listed below with reasons.

## ✅ Finished (committed and pushed)

| # | Session | Page | Lab (facilitator answers from real output) |
|---|---|---|---|
| 6 | Data Wrangling 2 (new page) | `data-wrangling-2` | Lab 6: dates, intervals, `fct_infreq`, relocate/rename, `pivot_longer`, join with audit |
| 7 | Messy Data Dungeon | Cleaning Messy Data | Lab 7: look first, labels, types, dates, placeholders, duplicates, cleaning log |
| 8 | Loop Labyrinth | Iteration | Lab 8: `across`, `for`, `sapply`, `map_dfr`, your own function, Holm adjustment |
| 9 | Explore by Picture | Matching Data to Plots | Lab 9: histogram, box, overplotting, facets, the pattern of missing data |
| 10 | Table 1 Forge | gtsummary Tables | Lab 10: Table 1, by group, matching test to summary, differences with CIs |
| 11 | Tests in Context | Data Analysis | Lab 11: GOF, chi-square, Fisher, McNemar, t-test with normality check, Holm |

Each page has a 5-question quiz (scores sync to the account). Plus the **Moderate cheat sheet** (2 A4 pages) and the split of the 2,266-line Data Wrangling deck.

## Decisions and why

- **Split point**: after "summarise by group" (I added that slide in U1). Part 1 keeps import, explore, clean, the five verbs; Part 2 takes dates, factors, relocate/rename, pivoting, joins, troubleshooting. Part 2 has its own setup (it re-reads the same file), so each page runs alone.
- **Basic loses Part 2's slides** (dates, pivots, joins, factors): they are Moderate content now; the Basic *Merging Datasets* page still covers joins. Part 2 is listed in the Moderate, game and Advanced menus only (not Basic, Regression, GIS, Statistics).
- **Session 9 sits on *Matching Data to Plots*** (a short deck with no code) rather than the 1,741-line *Best Practices* deck: no risk of re-running 50 chunks, and the decision tree is what the quiz asks about.
- **Session 11 sits on *Data Analysis*** (Moderate-only), not *Test Selection Guide* (shared with Basic).
- **Lab files and their datasets are published per track** (every track that shows a Moderate page), not globally, so they do not appear in the free Basic site. I caught `ncd_messy.csv` still in Basic from U1 and moved it.
- Cheat sheet in the **Moderate** menu only (paywall test).

## ⚠️ Found, fixed, and open

- **Bug in an existing page**: *Cleaning Messy Data* counted impossible SBP values *after* cleaning them, so its log always said 0 (true: 6). Fixed in the page and the lab.
- **Stale numbers I had guessed** in my first drafts of Labs 8 and 10 (means, default summary) were replaced by the real output before committing: always read the printed results.
- Open: the 4 SBP/DBP swaps and 1 weight typo in `prac_modded.xlsx` (planted for the Statistical Analysis track) touch Lab 11's SBP/DBP rows slightly; the answer notes say so.
- Open: no learner has used these labs yet (U4), and nobody has reviewed the statistics (U3).

## Checks

Quiz browser test 7/7 on the Moderate pages; all labs' solutions run; both cheat sheets 2 pages; quiz lint 0 hard failures; cloud unit tests 50, site e2e 11/11, sync e2e 10/10, custom decks 13/13.

## ☕ Start here (10 minutes)

1. Open `docs/moderate/r-foundations/data-wrangling-2.html` (slides), answer the quiz at the end.
2. Open `moderate-labs/solutions/lab7_messy_data_solution.R` and read the `#%` lines.
3. Open `docs/moderate/r-foundations/moderate-cheatsheet.html`, print preview: two pages.

---

# Night notes — U1: Basic track to standard (2026-11-30)

Branch `claude/eager-newton-ai0u3z` (restarted from `main` after PR #9). Plan: `MODULES_PLAN.md` phase U1 (decided 2026-11-20: "next phase starts from Basic").
Nothing here needed a decision from you, so I carried on; the points to look at are under "Questions".

## ❓ Questions for you (none blocks anything)

1. **Basic quizzes and labs use the Region 1 practice files** (`ncd_round1.csv`, `villages.csv`, `bp_followup.csv`): the same data as the game, so a
   learner meets one dataset everywhere. Happy with that, or should Basic use the Statistical Analysis dataset (`prac_modded.xlsx`)?
2. **"Practice Slides" (`data_wrangling_prac_s`) ends with an "Instructor Key" slide**, i.e. the answers are public and free. I left it alone;
   tell me if it should go behind the facilitator pack.
3. **The Basic cheat sheet is in the Basic site only** (Moderate buyers reach it there): the paywall test forbids a page sold in Moderate and free in Basic.

## ✅ Finished (committed and pushed; tests below)

| Session (game world) | Page | Quiz | Lab (facilitator answers from real output) |
|---|---|---|---|
| 1 Your First Script | Introduction to R | 5 | Lab 1: vectors, types, factors, `NA`, reading and inspecting a file |
| 2 Tidy Tavern | Data Wrangling in R | 5 | Lab 2: filter, select, mutate/case_when, group_by + summarise, a full pipeline |
| 3 Join Junction | Merging Datasets | 5 | Lab 3: bind_rows, key check, left_join, audit the merge |
| 4 First Plots | Grammar of Graphics | 5 | Lab 4: histogram, bar, box, scatter, labels, facets |
| 5 Which Test? | Test Selection Guide | 5 | Lab 5: choose the test, t-test, chi-square, paired t, Wilcoxon, read p-values |

Plus a **Basic cheat sheet** (`r-foundations/basic-cheatsheet.qmd`, prints on exactly 2 A4 pages), `basic-labs/` (solutions are the source;
`Rscript basic-labs/build_labs.R` makes the student labs), the quiz engine in root `assets/` (kept in sync with the master), the lab data files
published in every track, and CI steps for the Basic quiz lint and the lab sync.

**Content gaps I filled** (the rule: the labs and the game only test what the pages teach): *Introduction to R* had no "read a data file and look at it";
*Data Wrangling* had no `group_by()` + `summarise()` slide; *Grammar of Graphics* was a list of links, now with a worked example and a which-plot table.

Tests: quiz browser test `node basic-labs/tests/quiz_pages.js` 10/10 (5 pages × Basic and Moderate); all 5 labs' solutions run
(`Rscript basic-labs/run_solutions.R`); quiz lint 0 hard failures in all 12 workshops and the 5 pages; cheat sheet = 2 pages; cloud unit tests 50,
site e2e 11/11, sync e2e 10/10, custom-deck e2e 13/13; profiles, quiz assets, labs and slide IDs checked.

## ⚠️ What broke on the way (fixed), and what is not done

- **The quiz linter had been skipping pages** whose quiz chunk loaded the helper itself (it reported "0 questions"). Those pages now load it in a hidden chunk;
  on the real check, 6 questions needed rebalancing (the correct answer was the longest option).
- **Paywall test caught me**: I first put the cheat sheet in the Moderate menu too; a Moderate page may not also be free in Basic. Fixed.
- **Lab 1 only runs from a project folder** (by design: it teaches project-relative paths); Labs 2–5 find `data/` from a subfolder as well.
- Not done: U2 (Moderate to standard, incl. splitting `data-wrangling.qmd`, 2,266 lines); the lab for Session 2 uses the survey, not the deck's own
  blood-pressure file; no learner has tried the labs yet (U4).

## ☕ Start here (about 10 minutes)

1. Open `docs/basic/r-foundations/merging_dataset.html` → scroll to **Check yourself**, answer, watch the score; open **Practice lab**, download `lab3_join_junction.R`.
2. Open `basic-labs/solutions/lab5_which_test_solution.R` and read the `#%` lines: those are the facilitator answers, all from real output.
3. Open `r-foundations/basic-cheatsheet.html` and print preview: two pages.

---

# Night notes — custom decks, notes, own slides, runnable code (2026-11-27/28)

Branch `claude/eager-newton-ai0u3z` (from `main` after PR #8). Plan: [`CUSTOM_DECKS_PLAN.md`](CUSTOM_DECKS_PLAN.md);
what I decided on the way is its §10 (B1–B11).

## ❓ Questions for you — answered 2026-11-28

Answers: 1 export for custom decks, open to all · 2 limits stay · 3 images after the Cloudflare launch · 4 notes on Basic
and Moderate pages too (**built**: 142 pages, tested) · 5 viewers see own slides but not the owner's speaker notes
(**built**: the share API strips them, tested). Original questions below.
Follow-up to 1 ("open for all"): **⬇ PowerPoint** on `/decks` now makes the file in the browser for any user (text, tables, code
editable; charts as pictures; locked slides left out). Tested in the custom-deck browser suite (13/13).

1. **PowerPoint export and group sharing:** a Facilitator product, or part of the all-tracks bundle? For now the
   "⬇ For PowerPoint" button is shown to everyone (the export runs on the user's own machine, so there is nothing to gate yet).
2. **Free-account limits:** built as the plan says (20 decks, 200 own slides, 20,000-character notes). Lower for free?
3. **Images in own slides** (C6, needs Cloudflare R2): now or later? Not built.
4. **Notes on reading pages** (Basic, Moderate)? Built for workshop decks only.
5. **Shared decks:** viewers currently see the owner's own slides (they are part of the deck) but **not** the owner's
   notes. Is that right?

## ✅ Finished (committed and pushed; every phase has its own tests)

| Phase | What works | Proof |
|---|---|---|
| C0 Stable slide IDs | all 1,256 workshop slides carry an explicit `{#id}` (Quarto's own IDs, so links still work); `slides.lock.json`; CI fails on a missing, duplicate, non-ASCII or silently removed ID; `docs/slides.json` catalogue | `node scripts/slide_ids.mjs --check`; a re-rendered deck has identical section IDs |
| C1 Edit mode + webR | ✎ Edit (top right) on every deck: each R chunk editable, ▶ Run in the browser, ↺ Reset; the deck's setup, data and earlier chunks run first; View mode unchanged and downloads nothing | `scripts/tests/edit_mode.e2e.mjs` 7/7; on the staged Cloudflare site a Run loads webR **from our own domain** and gives `[1] 631` |
| C2 Notes | 📝 panel per slide in Edit mode, shown as a card in View mode; account when signed in, else this device; no server request for signed-out readers | API tests; browser: written on one page, shown after reload, stored in the account |
| C3 Custom decks | `/decks` builder (search 1,256 slides, add, reorder, save, share link, delete); `/deck` player assembles **one** reveal.js deck; paid slides the viewer lacks become a 🔒 card (no content leaks); ⬇ PDF opens print layout | `cloud/tests/e2e/decks.e2e.mjs` (signed out on device, signed in in the account, owner vs link viewer without the product, PDF) |
| C4 Own slides | editor: 6 layouts, 4 fonts, sizes S–XL, alignment (left/centre/right/justify, top/middle), two-column split, text/box/table blocks, **code + output** with output space (fits / S / M / L / N lines, below or beside) and ▶ Run-and-keep; live preview with an overflow warning; "＋ Add slide after this" in any deck, visible only to you | browser test: made in the editor, `<script>` stays text, renders in its font and alignment, lands right after its anchor, absent when signed out |
| C5 PowerPoint | `tools/export_pptx.R deck.json` → 16:9 `.pptx`: text boxes, real tables, **charts as editable vector shapes**, quiz answer + your notes in speaker notes | `tools/tests/test_export.R` 11/11; checked visually via LibreOffice |

Also: D1 migration `0003_slides.sql`; APIs `/api/notes`, `/api/decks`, `/api/slides` (7 new tests, **49 pass**);
`stage.mjs` self-hosts webR 0.6.1 (browser build from the GitHub release, not committed: ~45 MB) and publishes `/st/`;
account page links to Custom decks.

Other checks after the full re-render: site e2e 11/11, sync e2e 10/10, 67 deck quizzes, quiz lint 0 failures in all
12 workshops, labs in sync, item bank strict, profiles and quiz assets match.

## ⚠️ What broke on the way (all fixed), and what is not done

- **Cloudflare serves `deck.html` as `deck`**: the deck tools did not recognise a deck there (notes, own slides, Run
  would all have failed live). Fixed and covered by the staged-site test.
- **The npm webR package is the Node.js build**: self-hosted webR silently fell back to webR's server. Now staged from
  the GitHub release; the test checks that `R.wasm` comes from our domain.
- **Race:** a just-saved own slide could vanish when the deck's first load of your slides arrived late. Fixed.
- **Direct `quarto render --profile` deletes the `regression-quest/` redirect stubs and `.render-stamp` files**
  (`render-all-profiles.sh` writes them). Restored. After changing only `assets/slide-tools.*`, use
  `quarto render --profile <track>` for the workshop tracks and then restore those files (`git checkout -- docs/regression/regression-quest docs/*/.render-stamp`),
  or `bash render-all-profiles.sh --force` (wipes and re-renders everything: slow). The incremental script does not notice a change in a workshop's `assets/`.
- `npm test` rewrites the gate's hidden-folder name with a test value: run `node stage.mjs` **after** it, before the
  browser tests. (`deploy.sh` stages right before uploading, so a deploy is not affected.)
- Not built: C6 images, C7 group sharing (with launch phase 5), "Save my version" of edited workshop code (B7).
- Not reviewed by a person yet: the editor's look on a phone (it works, but the dialog is dense below 860 px).

## ☕ Start here (about 15 minutes)

1. `cd cloud && npm ci && npm test && node stage.mjs && npx wrangler pages dev` (or `npm run dev`), open
   `http://localhost:8788/statistics/stats-workshop/s1_know_your_data`, press **✎ Edit**, change `head(5)` to `head(10)`
   and **▶ Run** (first run downloads R, ~20–40 s).
2. Open `/decks`, add three slides (one from Regression: it shows 🔒), **＋ New slide of your own**, **Save**, **▶ Play**.
3. Answer the five questions above; each is a small change.

---

# Night notes — launch plan, phases 0 to 3 (2026-11-19)

## ❓ Questions for you (nothing is waiting on them; I carried on)

**Q1. Moderate and the two Data Viz tracks sell nothing that Basic does not already give away.**
Every shared page (iteration, best practices, ggplot modules 1–4, all plot galleries, gtsummary…) is rendered
into *every* track site, including the free `basic/` one; the navbar only hides them. I checked: `moderate/`,
`dataviz-base/` and `dataviz-complete/` contain **no page** that `basic/` lacks. Gating `/moderate/` therefore
stops nobody who types `/basic/…`. Options:
- **(a) recommended:** render into each track only the pages in its own menu (a change to `_quarto.yml` /
  `curriculum.yml` and a full re-render). Then Basic holds only Basic pages and Moderate has something to sell.
- (b) make Moderate and Data Viz free and sell only Regression, GIS, Advanced and the full game.
- (c) leave it; accept that Moderate is a convenience, not a lock.

**Q2. Confirm the free tier and product list** (plan, phase 2 "needs from you"). What I built is the plan's
proposal plus D8–D10 below: every track's home page free, Session 1 = slides + lab 1 + cheat sheet + data,
Data Viz Foundations → `moderate`, Data Viz Complete → `advanced`. All of it lives in `cloud/src/products.js`.

## ✅ Finished (all committed and pushed to `claude/eager-newton-ai0u3z`, CI green on every push)

| Phase | What works | Proof |
|---|---|---|
| 0 Deploy | `cloud/stage.mjs` + `cloud/deploy.sh` (direct upload, never on push), manual GitHub Action, CI check that facilitator solutions stay out | unit tests; real site served by local Cloudflare, no 404s |
| 1 Sign-in | Google sign-in (Better Auth on D1), `/api/me`, `grant.mjs` to give products by hand | Google redirect, forged callback/cookie refused, sign-out, grants |
| 2 Gate | Paid pages only for holders; `/account` explains what to do; landing page lock badges from `/api/me`; keys kept on GitHub Pages | 16 path tricks, signed-out refusal, browser test on the real site 10/10 |
| 3 Sync | Game, quiz scores and study-plan ticks follow the account; last visit → "Continue where you left off"; quiz results per workshop on the profile card | the plan's proof (item on one device, seen on another), reset, shared computer: 10/10 |

Tests: `cd cloud && npm test` → **41 pass**. Browser: `site.e2e` 10/10, `sync.e2e` 10/10. Repo checks (profiles,
quiz assets, quiz lint, labs, item bank) pass; `quiz_all.js` passes on all 56 decks; the game's `quest_e2e.js` 115/115.

## ⚠️ What broke, or is not done

- **Found and fixed: a way round the gate.** Locally, Cloudflare picks "run the gate or not" on the *raw* path,
  but serves files from the *decoded* path, so `/%72egression/…` opened paid pages with no sign-in. Fixed by
  moving paid files out of their public paths at deploy time (D13). Production may differ; the fix holds either way.
- **Found and fixed: Quarto copied 26 files from `cloud/.deploy` into `docs/cloud/`** (one commit, removed in
  the next; no keys or secrets). `_quarto.yml` now excludes `cloud/` — so the next `render-all-profiles.sh`
  re-renders everything (it needs the full R package set).
- **Not tested against real Cloudflare or real Google** — that needs your accounts (start below).
- **Unknown, as the plan says:** what Cloudflare does when the 100,000 daily Function requests run out.
- **Phases 4 (Razorpay) and 5 (seat codes, cohorts) not started**: they need your Razorpay account, prices and legal pages.
- **The repository is still public**, so paid pages can be read on GitHub (plan §8.1). Your decision, after the switch.
- Nothing is parked on a broken branch: everything that was built works and is committed.

## ☕ Start here (about 15 minutes)

1. Answer **Q1** (one line is enough: a, b or c).
2. Skim `cloud/README.md` — one page: what each file does, and the 7 steps to go live.
3. If you want to see it running: steps 1–6 of "Going live" in `cloud/README.md` put it on a **preview**
   address (`bash cloud/deploy.sh --preview`); the live GitHub Pages site is not touched.

## Decisions taken, and why

| # | Decision | Why |
|---|---|---|
| D1 | "The plan" = `LAUNCH_PLAN.md` (branch `launch-plan`), merged into `claude/eager-newton-ai0u3z`. | It is the only plan with phases; it builds on the profile card from the last session. |
| D2 | Phases 0 to 3 tonight, only the parts that need no account of yours. | The plan says phases 0 to 3 cost nothing and take no payment. Cloudflare, Google and Razorpay accounts, the domain, and making the repository private are yours to do. |
| D3 | All Cloudflare code lives in `cloud/` with its own `package.json`. | Keeps the Quarto project at the root untouched; one folder to read. |
| D4 | Pinned the newest releases that are at least two weeks old (wrangler 4.157.0, better-auth 1.7.17). | Releases from the last few days are the ones most likely to be pulled or patched. |
| D5 | Better Auth is the auth library. | Plan §4 asks for an established open-source library on our own database. Better Auth runs on Workers and talks to D1 directly (no extra adapter), and is where Auth.js development moved. |
| D6 | Free and paid paths are written once, in `cloud/src/products.js`, in Cloudflare's own `_routes.json` syntax. | The gate and Cloudflare must agree on what is free; one list means they cannot drift. |
| D7 | Only a trailing `*` in rules. | Cloudflare documents nothing else. Pages redirects `page.html` to `/page`, so page rules are written `page*` to cover both. |
| D8 | Every paid track's home page (`welcome`) and its CSS/JS (`site_libs`, `assets`) are free. | The plan's free list does not mention them, but without them a locked visitor sees nothing of what they would buy, and every paid page view would cost ~20 Function calls (one per stylesheet). |
| D9 | "Session 1 is free" includes Session 1's lab file and the synthetic datasets. | The free slides point to the lab; the lab needs the data. The data is synthetic. |
| D10 | Data Viz Foundations → `moderate`, Data Viz Complete → `advanced`. | They are not in the plan's product list; this matches what they contain. See Q1. |
| D11 | `_routes.json` uses 99 of 100 rules; `make_gis_data.R`, the game's roadmap and site-design pages are free but run the Function. | Cloudflare's 100-rule limit. A test fails if a change goes over. |
| D12 | The workshop keys are removed from `config.json` only in the copy uploaded to Cloudflare. | GitHub Pages still serves `docs/` with keys until you switch. Removing them from `docs/` now would lock everyone out of the live site. |
| D13 | Paid files are moved, at staging, out of their public paths into `/_p/<128 random bits>/`, new each deploy. The gate fetches them from there after checking the user. | Found tonight: locally, Cloudflare matches `_routes.json` against the **raw** path while its file server **decodes** it. `/%72egression/…`, `/basic%2F..%2Fregression/…` and similar served paid pages with no gate at all. Whether production behaves the same is unknown, so I assumed it does. With the files gone from their public paths, those tricks find nothing; 16 of them are now tests. The plan's design (gate on paid paths only, free pages static) is unchanged. |
| D14 | Signed-out visitors to a paid page go to `/account`, which offers Google sign-in, or (signed in) says which product to ask the organiser for. | The plan says "refused"; a page that explains why and what to do beats a bare 401 for a learner. Non-page requests (files, `search.json`) do get a plain 401/403. |
| D15 | The landing page switches to the account service only when the published `config.json` says `gate: "server"` (added at staging). | GitHub Pages never calls `/api/me` and keeps working with keys exactly as today; tested in a browser. |
| D16 | Test-only email + password sign-in. | Real Google sign-in cannot be completed without your Google client. Test login is on only when `AUTH_TEST_MODE=1` **and** the site runs on localhost; a test proves it stays off on a real address. |
| D17 | Excluded `cloud/` from Quarto resources (`_quarto.yml`). | A bare `config.json` resource pattern copied 26 harmless files from the staging folder into `docs/cloud/` (committed once, removed in the next commit; no keys or secrets in them). Side effect: the next `render-all-profiles.sh` re-renders every profile in full. |
| D18 | Progress sync lives in one script, `ws-sync.js`, added to every page at staging. It watches the localStorage keys the pages already write. | No change to how the game, quizzes or plan pages save; GitHub Pages never gets the script. |
| D19 | It syncs only when signed in (a flag set by `/account` and the landing page). | Signed-out visitors cost no Function requests, keeping the plan's rule that free pages work whatever happens to the quota. |
| D20 | Merge rules: game = better result per item; quiz answers = union; study-plan ticks = newest copy wins. | The plan says "keep the better result per item" for the game. Ticks can be undone, so a union would make un-ticking impossible. |
| D21 | A Reset leaves a timestamped marker on the server; copies changed before it are not merged back. | Found by the sync test: without it, a reset on the phone was undone by the laptop's old copy. |
| D22 | Signing out clears that browser's synced progress (after saving anything pending). A different account signing in on the same browser never receives the previous person's progress. | Workshops run on shared lab computers. Progress made before ever signing in is merged into the account on first sign-in, as the plan says. |
| D23 | Quiz scores are now stored per workshop folder and deck (`quiz-score:survey-workshop/s5_…`); the old key is read once for the deck's own questions. The 56 rendered decks were patched with the new engine text instead of re-rendered. | Deck names repeat across workshops. A real render re-runs R (missing packages here) and would change every deck; the engine is inlined verbatim, so a text replacement equals what a render produces. `quiz_all.js` passes on all 56. |
| D24 | After a sync brings newer progress, the page reloads once (per page, per tab session). | Simpler and safer than teaching every page to redraw itself. |
