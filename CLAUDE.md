# ARIA

ARIA (Authentic Relationship Intelligence Assistant) is a dating coach app. The first feature is a profile photo coach. The project runs on the my-workflow plugin and its rule book, version 1: [`RULEBOOK.md`](https://github.com/priyanahubadhana/my-workflow/blob/main/RULEBOOK.md) and [`PRINCIPLES.md`](https://github.com/priyanahubadhana/my-workflow/blob/main/PRINCIPLES.md). They are the only rules for this project. Rule changes happen only in `my-workflow` (rule F03).

## Lines from the my-workflow template (`templates/CLAUDE-lines.md`)

- **Already decided? (owner, 14 Dec):** Before you ask the owner a question, search the decision home named in this file. Use pstack's `/why` for the reason behind a decision. Put one line on each question: "Already decided: <file:line>" or "Already decided: no (searched)". If you find an answer, do not ask. An answer marked "later, on the owner's yes" is decided: only its timing is open, so it is never asked again as a new question. A questionnaire page made earlier is checked again this way before it is shown. Follow it, and say if it is still the best choice now; if it is not, say why and give the better option. During a build, do not stop for a doubt: follow the current decision, add a "Doubt:" line to "Decisions to review" in the decision home, and continue. The owner's stop list still applies.
- **Decision home:** `docs/DECISIONS.md` (this project's decisions) and the rule book (how we work).

Plain words: every project keeps one answer book. Before Claude asks you anything, it looks there first. Example: "how big may the first download be?" is already answered (320 KB), so Claude writes where it found the answer and does not ask you.

## How the decision home is read (rules F05, N08)

1. Search `docs/DECISIONS.md` first (for example `grep -n -i "<topic>" docs/DECISIONS.md`), then the rule book.
2. Put the result on the question: `Already decided: docs/DECISIONS.md:<line>` or `Already decided: no (searched)`.
3. A lesson or a decision goes into `docs/DECISIONS.md` only. There is no second answer book and no lessons wiki (rule N08). A workflow lesson goes to `my-workflow`, on the owner's yes (rule F03).

## Project facts

- Open Claude Code at the repository root, so the plugin's hooks and agents load (rules K01, G10).
- Environment rebuild: `bash scripts/setup.sh` (rule I06).
- State file: `docs/STATE.md` (rule F11). Task log: `docs/metrics/tasks.csv`, one line per finished ticket (rule F21).
- Test log of rule book version 1: `docs/TEST-LOG.md`. Add one line for every rule that was hard to follow, unclear, missing or broken, and every time the owner had to step in.
