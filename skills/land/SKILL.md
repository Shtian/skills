---
name: land
description: Take a change or GitHub issue all the way to merged or pushed, unattended. Use when the user says "land", alone, with issue numbers ("land #123") or "land next".
---

# Land

Take the work from where it stands to **landed**: merged into the default branch, or pushed to it in a repo without PRs. "Land" grants these permissions for this task's branch:

- commit, push, rebase and `--force-with-lease` against the pre-rebase head SHA;
- run any proof the change needs (tests, app, browser, simulator) without asking first;
- merge once the merge gate passes, or push to the default branch in a trunk repo.

`taxi` runs these same steps and holds short of merging.

## 1. Start

The work is an issue the user named (`land #123`, several numbers for one PR), the change in the current thread, or, for `land next`, the oldest open issue labelled ready for agents (the label string is in `docs/agents/triage-labels.md`) that is unassigned, not blocked by an open issue, and not already in an open PR.

**From an issue:** read it with its comments. The latest **Agent Brief** comment is the contract; the body and discussion are context. Assign it to yourself (`gh issue edit <n> --add-assignee @me`). In T3 Code, rename the thread `#<n> <few-word title>` with `t3_thread_update`. Run `git fetch origin` and branch `<n>-<short-slug>` from `origin/<default>`. A fresh worktree branch with no commits or changes of its own can be moved there with `git reset --hard origin/<default>` instead.

**From the thread:** if you're on the default branch, branch first. Uncommitted changes that aren't part of this task stay out of every commit.

Done when you're on a task branch that contains `origin/<default>` and you can state the goal in one sentence.

## 2. Build and prove

Make the smallest change that meets the goal. Where the repo has tests, build test-first with `tdd`. You agree its seams on the user's behalf: the seams the Agent Brief names, otherwise the public interfaces the repo already tests in this area. List them in the report. Run single test files as you go and the full checks at the end.

Prove every change directly: the repo's checks, a before/after repro, or running the app for UI and runtime work. Find the check command where the repo keeps it: `CLAUDE.md`/`AGENTS.md`, `package.json` scripts, the CI workflows, T3 Code's project scripts. For UI changes, regenerate screenshots if the repo has a tool for it. Keep a permanent test only when it guards a regression the user would notice; assert values and behaviour, never copy text.

Done when the checks are green, you hold proof for every behaviour in the diff, and the work is committed.

## 3. Review

Run the `second-opinion` skill on the diff from `origin/<default>`, with the issue or the user's request as the spec.

Done when `second-opinion` reports approved (or you've asked the user about its stuck findings), every acceptance criterion in the Agent Brief is met or explained, the checks are green, and the fixes are committed.

## 4. Release note

If the repo records releases (`.bumpy/`, `.changeset/`) and the diff touches shipped files, add the entry the repo's docs describe (`add-change` where it exists). Write it for the people who use the product.

## 5. Ship

Pick the **ship mode** from the repo: its docs first, then its history. Merged PRs into the default branch (`gh pr list --state merged --limit 5`) mean **PR mode**. Commits pushed straight to the default branch with no PRs mean **trunk mode**.

**PR mode:** fetch, rebase onto `origin/<default>`, re-run the checks, push, and open the PR with `open-pr` (`Closes #<n>` first when working from an issue).

**Trunk mode:** fetch, rebase onto `origin/<default>`, re-run the checks, and push with `git push origin HEAD:<default>`.

## 6. Watch to green

**In T3 Code:** handle any checks and comments already there, call `watch_pull_request`, and end your turn. Each wake: act on what's newer than your latest push, then end the turn again, silently when nothing needs doing.

**Elsewhere:** run `gh pr checks <n> --watch --fail-fast` in the background (trunk mode: `gh run watch <run-id> --exit-status` for the run on your pushed SHA) and act when it exits.

On a failure, separate a real break from a flake: read the log, re-run a flake once, fix a real break and prove the fix before pushing. Verify each bot or human review comment against the code; fix the real ones, answer the rest with a reason. If review fixes start to grow the PR by more than a third, stop and ask.

## 7. Merge

The **merge gate**, all true on the latest commit:

- proof covers every change in the diff;
- required checks are green;
- every review comment is fixed or answered, and no human review requests changes;
- the branch is up to date with the default branch (`BEHIND` or `DIRTY`: rebase, re-prove, push, back to 6).

Merge with a method the repo allows (`gh repo view --json mergeCommitAllowed,squashMergeAllowed,rebaseMergeAllowed`), matching recent merges. Never `--admin`. With a merge queue or auto-merge, wait until GitHub shows the PR merged. In T3 Code, call `unwatch_pull_request` afterwards.

A **release PR** (bumpy's "Versioned release", changesets' "Version Packages") follows the same gate and merges as soon as it's green.

Trunk mode has no merge: landed means the CI run on your pushed SHA is green.

## 8. Confirm and report

If the repo deploys on merge (a deploy job in CI, a deploy poller, a health or version endpoint in its docs), confirm the new version is live. If you can't check it, say so.

Report: the PR link or pushed SHA, the merge commit, the proof, the review outcome, and every decision you made on the user's behalf.

## Asking the user

Stop and ask with the question tool, recommendation first, when you can't prove the change, the merge gate can't pass, the goal is ambiguous, the work turns out to be obsolete, or the next step reaches outside this task (production data, other people's PRs). In T3 Code, `unwatch_pull_request` before asking. Decide everything else yourself and list it in the report.
