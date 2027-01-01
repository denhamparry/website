---
status: Complete
issue: 501
date: 2027-01-01
---

# Test automatic assignment on pull requests

Fetched [#501](https://github.com/denhamparry/website/issues/501) on 1 January
2027 at 12:01 UTC. No comments. The regression test added in #500 has no caller,
so a lookup regression like #490 can escape review.

Add an independent PR job to `.github/workflows/test.yml` with read access to
contents and no saved checkout credentials. Run the existing mock from the
repository root. Keep the privileged assignment and opening workflows unchanged.
Live assignment belongs to #482.

## Issue traceability

The author checks each item before merge.

| Requirement                   | Evidence                                                                              | Result                                 |
| ----------------------------- | ------------------------------------------------------------------------------------- | -------------------------------------- |
| Read-only PR check            | Inspect job and run `bash scripts/test-auto-assign.sh`                                | Passed all nine cases                  |
| Workflow or script alone      | Check both paths against PR filters and job condition                                 | Both covered, only pushes filter paths |
| Detect missing SHA comparison | Remove equality in a temporary copy and require stale SHA acceptance to fail the test | Failed as expected with exit 1         |
| Workflow syntax               | Run actionlint on test.yml                                                            | Passed                                 |

Hosted Ubuntu is expected to provide Bash with exported functions, jq, sed, diff
and core utilities. The PR job will verify that assumption. The mock replaces gh
and needs no token. Use disposable copies with exit cleanup to avoid altering
the assignment step. Hugo and browser tests need a theme and server and do not
cover this job.
