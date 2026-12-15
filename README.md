# aria

ARIA (Authentic Relationship Intelligence Assistant): a dating coach. First feature: a profile photo coach. Built with the my-workflow rule book (first test of version 1).

## How this project works

ARIA runs on the [my-workflow](https://github.com/priyanahubadhana/my-workflow) plugin, installed at project scope in [`.claude/settings.json`](.claude/settings.json). Claude's working rules are in [`CLAUDE.md`](CLAUDE.md). Decisions: [`docs/DECISIONS.md`](docs/DECISIONS.md). Where things stand: [`docs/STATE.md`](docs/STATE.md).

## Rebuild the environment

A new computer or a cloud session starts empty. One command sets it up again (rule I06):

```sh
bash scripts/setup.sh
```

It checks git and node 22, fetches a local copy of the my-workflow plugin into `.my-workflow/` (not committed), checks that `.claude/settings.json` installs the plugin with the template's deny and ask lists, and gets the format checker. Run it again at any time; it only changes what is missing.
