# ARIA decisions

The decision home of ARIA (rules F05, N08), together with the my-workflow rule book. Search here before any question to the owner. Log format for an owner override (rule F08): `owner chose X because Z; the reason against was Y`.

## Decisions

- **D1, 15 Dec 2026: set up ARIA on the my-workflow plugin.** Owner's yes, 15 Dec 2026, by voice: "Yes ... let's start it." Scope: set-up only; no planning, no questions page, no app code yet. In force: now.
- **D2, 15 Dec 2026: the decision home is this file, `docs/DECISIONS.md`.** Went ahead, 15 Dec 2026. Rule: two-way door, see rule P08. Case against: none found; it is the book's own example path (rule N08).
- **D3, 15 Dec 2026: the task log is `docs/metrics/tasks.csv`**, columns `date,model,tokens,review_rounds,hours,ticket` (rule F21). A value that was not measured is written `not reported` (rule P22). Went ahead, 15 Dec 2026. Rule: two-way door, see rule P08. Case against: the book names no file; this copies the Learning Notes example path.
- **D4, 15 Dec 2026: the environment rebuild is `scripts/setup.sh`** (rule I06). It checks git and node 22, keeps a local copy of the plugin in `.my-workflow/` (not committed) and checks the plugin install in `.claude/settings.json`. Went ahead, 15 Dec 2026. Rule: two-way door, see rule P08. Case against: ARIA has no app code yet, so the script grows when the stack is chosen in planning.
- **D5, 15 Dec 2026: the format check uses prettier 3.8.1 with its default settings** and `--ignore-unknown` (rule F14). Went ahead, 15 Dec 2026. Rule: two-way door, see rule P08. Case against: the plugin repo uses its own `.prettierrc.json`; ARIA may want the same settings once code exists.

## Decisions to review

(None yet. A "Doubt:" line goes here during a build, rule F07.)
