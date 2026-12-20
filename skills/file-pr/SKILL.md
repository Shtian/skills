---
name: file-pr
description: Open a pull request whose body leads with the problem and tells the user how to test it. Use when asked to make, open or create a PR.
---

# File PR

## 1. Check the branch

If a PR already exists for this branch (`gh pr view`), update it instead of opening another. Review `git diff origin/<default>...HEAD` and confirm it matches the goal and nothing else. Push the branch.

## 2. Title

Follow the title style of the repo's recently merged PRs (`gh pr list --state merged --limit 10`). Say why the change matters, the way a user would notice it.

## 3. Body

Write the body with the `pr` skill. Start with `Closes #<n>` when the work comes from an issue. Its Evidence section also carries:

- **Proof:** the checks you ran with their results, and how you proved the behaviour. When no permanent test was kept, write `Tests kept: none` next to the proof.
- **How to test:** steps the user can follow in the running product to see the change, from a known starting state to what they should see. Use the repo's own test harness when it has one (a simulator, seed data, a preview URL).
- **Review:** review findings left unfixed, each with its one-line reason.

Check the title and body for secrets and private details.

## 4. Open it

Open a real PR, ready for review. In T3 Code, use `pull_request_create`, which links it to the thread; elsewhere `gh pr create --body-file <file>`. If GraphQL is rate-limited, use REST: `gh api repos/<owner>/<repo>/pulls -f title=... -f head=... -f base=... -F body=@<file>`.

Report the PR link.
