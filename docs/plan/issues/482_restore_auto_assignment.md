---
status: Complete
issue: 482
date: 2027-01-01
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

## Remaining failure after #490

Checked again on 1 January 2027 at 11:24 UTC. The
[diagnosis](https://github.com/denhamparry/website/issues/482#issuecomment-8267143625)
records that #491 started successfully but the requested event contained the
ordinary PR title. The finished run name cannot establish what the event held.

Keep the unprivileged opening signal and remove its unused run name from
`.github/workflows/pr-opened.yml`. In `.github/workflows/auto-assign-prs.yml`,
query open PRs by source owner and branch. Two results suffice to detect
ambiguity. Verify the sole result against the event before writing. Keep the
requested trigger, path guard and existing permissions. Never check out PR code,
read artefacts or rely on the run title or linked PR array.

## Issue traceability

| Requirement                                                                     | Verification and owner                                                               | Result                                           |
| ------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------ | ------------------------------------------------ |
| Startup cause                                                                   | Pre-merge, author, run annotation above                                              | Confirmed in #490                                |
| Both workflows and lookup                                                       | Pre-merge, author, actionlint and diff review                                        | Passed both files and independent review         |
| Owner, fork and Dependabot, reject missing, ambiguous, closed or mismatched PRs | Pre-merge, author, Bash and jq with mocked GitHub CLI in scripts/test-auto-assign.sh | Original rejected owner, all nine cases now pass |
| Assignment and review for other authors                                         | Post-merge, repository owner, inspect a fresh PR and both workflow runs on main      | Pending                                          |

Hosted Ubuntu is expected to supply Bash, jq and GitHub CLI with GET query
fields. Confirm these and token permissions in the live run. Keep #482 open. A
changed commit or multiple targets for one branch require manual assignment.
Revert the lookup change if necessary. Hugo page tests do not exercise these
workflows.
