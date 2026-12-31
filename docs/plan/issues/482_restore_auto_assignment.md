---
status: Complete
issue: 482
date: 2026-12-31
---

# Restore automatic PR assignment

Fetched [#482](https://github.com/denhamparry/website/issues/482) at 22:22 UTC
on 31 December 2026. No comments. The search page work in #481 and #460 provided
the failing example.

## Cause and approach

[Run 53017815736](https://github.com/denhamparry/website/actions/runs/53017815736)
reports that GitHub's default public repository policy blocked
`pull_request_target`. The jobs API returned zero jobs. Actions is enabled with
read access by default. The policies API returned 403 and the owner is a
personal account. No policy exception is needed.

Add an unprivileged `.github/workflows/pr-opened.yml` signal for new PRs. In
`.github/workflows/auto-assign-prs.yml`, use the
[workflow run event](https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows#workflow_run)
on the default branch so fork and Dependabot tokens need no write access. Treat
the run title as untrusted. Verify the open PR against the source repository,
branch and commit before assigning the owner and requesting review for other
authors. Never load PR code or artefacts. A conflicting PR may need manual
assignment if GitHub cannot start its opening workflow. A push before lookup
also requires manual assignment because the commit check fails and reruns do not
repeat the requested event. Revert both workflow changes together if necessary.

Add the jq option `slurpfile` to `.spelling.txt` for the spelling hook.

## Acceptance

| Requirement                         | When and prerequisite                                      | Evidence and result                                                                                                                                                                                     |
| ----------------------------------- | ---------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Identify cause                      | Pre-merge, run annotation                                  | Confirmed above. No other workflow uses this trigger.                                                                                                                                                   |
| Lint and check behaviour            | Pre-merge, actionlint and mocked API                       | Both files passed actionlint. Mocked GitHub CLI calls passed for owner and fork PRs. Wrong repository, branch, commit, closed PR and invalid title caused no writes. Missing assignment failed the job. |
| Successful run and owner assignment | After merge, repository owner opens or observes a fresh PR | Pending. Check both runs, assignee and review request for a non-owner author.                                                                                                                           |

The hosted Ubuntu runner supplies Bash, GitHub CLI and jq by convention. Confirm
these and token permissions in the live run. The website test suite builds Hugo
and exercises pages outside this workflow change.
