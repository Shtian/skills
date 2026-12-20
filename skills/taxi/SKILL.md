---
name: taxi
description: Take a change or GitHub issue to a PR that is ready for the user to merge. Use when the user says "taxi", alone or with issue numbers ("taxi #123").
---

# Taxi

Run the `land` skill and **hold short**: bring the PR to the runway and let the user merge. Read its steps 1–6 as written, and replace steps 7 and 8 with **Hold short** below.

The permissions from `land` hold, minus merging: never merge, enable auto-merge, enter a merge queue, or push to the default branch. In a trunk repo, stop after step 4 with the commits ready on the task branch, and report what `git push origin HEAD:<default>` would ship.

## Hold short

Confirm on live GitHub that the PR is open, not a draft, up to date with the default branch, mergeable, auto-merge off, required checks green, and every review comment fixed or answered. In T3 Code, `unwatch_pull_request`. Report the PR link, head SHA, proof, review outcome, risks, and that the PR is open and unmerged.

## Pushback

When the user pushes back on an open PR (disagrees, asks for changes, questions the diff), mark it WIP before investigating: `gh pr ready --undo` and prefix the title with `WIP:`. If it's already merged or closed, stop and say so. Once the change is resolved and pushed, remove `WIP:`, run `gh pr ready`, and go back through step 6 and **Hold short**.
