---
name: full-stop
description: Take a change or GitHub issue to a PR that is ready for the user to merge. Use when the user says "full stop", even as a closing "Full stop." that reads like emphasis.
---

# Full Stop

Run the `full-send` skill with one change: the user merges. Read its steps 1–6 and 8 as written, and replace step 7 with **Stop at the gate** below.

The permissions from `full-send` hold, minus merging: never merge, enable auto-merge, enter a merge queue, or push to the default branch. In a trunk repo, stop after step 4 with the commits ready on the task branch, and report what `git push origin HEAD:<default>` would ship.

## Stop at the gate

Confirm on live GitHub that the PR is open, not a draft, up to date with the default branch, mergeable, auto-merge off, required checks green, and every review comment fixed or answered. In T3 Code, `unwatch_pull_request`. Report the PR link, head SHA, proof, review outcome, risks, and that the PR is open and unmerged.

## Pushback

When the user pushes back on an open PR (disagrees, asks for changes, questions the diff), mark it WIP before investigating: `gh pr ready --undo` and prefix the title with `WIP:`. If it's already merged or closed, stop and say so. Once the change is resolved and pushed, remove `WIP:`, run `gh pr ready`, and go back through steps 6 and **Stop at the gate**.
