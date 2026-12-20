# skills

My own agent skills, for Claude Code and Codex. Edit them here: every project picks up the change at once.

| Skill | Say | What it does |
|---|---|---|
| `land` | "land", "land #123", "land next" | Takes a change or an issue all the way to landed: merged, or pushed in a repo without PRs. Build, prove, review, PR, watch CI, merge. |
| `taxi` | "taxi", "taxi #123" | Same as `land`, but holds short: stops when the PR is ready for me to merge. |
| `second-opinion` | "get a review and fix the feedback", "second opinion" | Runs `code-review` on a model from another provider and loops until it approves. |
| `open-pr` | "make a PR" | Opens a PR with a `pr` body plus proof and how-to-test steps. |
| `reply` | "draft a reply to this report" | Plain-language reply to someone who reported a bug or asked for a feature. Draft first, post when approved. |

They build on [mattpocock/skills](https://github.com/mattpocock/skills) (`code-review`, `pr`, `tdd`), installed separately with the `skills` CLI. They work in any repo: each reads the repo's own docs, scripts and history for its check command, release files and whether it ships through PRs.

## Install

```bash
git clone https://github.com/Shtian/skills ~/Code/shtian/skills
~/Code/shtian/skills/install.sh
```

`install.sh` links each skill into `~/.agents/skills` (Codex) and `~/.claude/skills` (Claude Code). Run it again after adding a skill.

## Credits

`land`, `taxi`, `second-opinion` and `open-pr` are adapted from `full-send`, `full-stop`, `sol-loop`/`council` and `file-pr` in Theo Browne's [tstack](https://github.com/t3dotgg/tstack) (MIT).
