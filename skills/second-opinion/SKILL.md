---
name: second-opinion
description: Review a change with a model from another provider, fix what it finds, and repeat until it approves. Use when the user asks for a code review and to fix the feedback, names a reviewer model, or says "second opinion".
---

# Second Opinion

`code-review` defines the review: two axes, Standards and Spec, each in its own reviewer. This skill runs that review on a **second opinion** (a model from another provider), settles the findings, and loops.

## 1. Scope

Run `git fetch origin`. The fixed point is `git merge-base HEAD origin/<default>` unless the user names one. Check `git status --short`: changes that aren't part of this task stay out of the review; stop and ask if they overlap with it. Run the repo's checks and note the results. Record `git diff --shortstat <fixed-point>` as the starting size.

## 2. Pick the reviewer

The user's named model wins. Otherwise pick the flagship of the other provider: from a Claude session, the latest GPT model in Codex; from a Codex or other session, the latest Claude Opus.

**In T3 Code:** call `orchestrator_capabilities` once, then run each reviewer with `delegate_task` (`role: "review"`) on that model. If the model isn't available, say so and ask.

**Elsewhere:** use native subagents and report that the review stayed on one provider.

## 3. Run a round

Build the Standards and Spec briefs the way `code-review` steps 1–4 do (fixed point, spec source, standards sources, smell baseline). Send them to two reviewers in parallel, with this added to each:

```
Review only: no edits, commits, pushes, comments or subagents.
Repo: <abs path>   Diff: git diff <fixed-point>   (plus untracked files in git status --short)
Checks: <results>

Severity: blocker (the goal is broken), should (a real bug users or callers will hit), nit (everything else).
Flag code, guards and tests that aren't needed, and say whether to delete or trim them.
Ask for a test only when you can name the realistic regression it catches and why the existing checks miss it. Tests of wording or copy text are brittle: ask for value and behaviour checks instead.

Reply:
VERDICT: APPROVE or CHANGES
S1 [blocker|should|nit] <file>:<line> <issue>. Fix: <suggestion>
```

Verify every finding against the code as results arrive. Edit nothing until both reviewers have finished the round.

## 4. Settle the findings

Judge each finding's severity yourself; a rare edge case or a bare "add a test" is a nit whatever its label.

- **Agree:** make the smallest fix (deleting or narrowing beats adding helpers or options) and prove it.
- **Disagree:** answer with evidence (`file:line`, a test, command output).
- **Nit or out of scope:** decline in one line.

Re-run the checks. If the diff has grown by more than a third over the starting size, stop and ask the user before continuing.

## 5. Loop

Run another round only while a blocker or `should` is open, or behaviour code changed since the last round. Each round is a new reviewer task carrying the original brief, the previous findings with what you fixed or disputed, and the diff since the last round. Ask it to mark each old finding `resolved` or `still open: <reason>` and to review only the changed code.

The budget is 3 rounds, or 5 when the change touches security, data loss, sync between users, or concurrency. Reaching the budget is not approval.

## 6. Report

**Approved** means no open blocker or `should` on the current diff. **Stuck** means rounds ran out: summarise both sides in two lines each and let the user decide.

Report a table of rounds and verdicts per axis, the reviewer model, the diff size before and after, what changed, and the findings you declined with their reasons. If a PR is open, add one line to its body: `Reviewed with <model>: <N> rounds, approved.`
