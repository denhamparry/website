---
status: Complete
issue: 485
date: 2026-12-31
---

# Fix the Conform commit policy

Fetched [#485](https://github.com/denhamparry/website/issues/485) at 22:17 UTC
on 31 December 2026. The
[worker comment](https://github.com/denhamparry/website/issues/485#issuecomment-8266763680)
records assignment only. Review of #484 for #461 exposed a local hook failure.

Remove the boolean from `.conform.yaml` and add this plan. A search for `gpg:`
across tracked YAML found just this setting. Leave the hook pin in
`.pre-commit-config.yaml` and the CI workflow unchanged. Omitting the key avoids
relying on both versions accepting the same mapping.

## Issue traceability

All checks are pre-merge. Run the pinned commit-msg hook on regular message
files, then run pre-commit on the staged files. The website test suite does not
exercise commit policy.

| Requirement      | Owner and evidence                                                       | Result                                                       |
| ---------------- | ------------------------------------------------------------------------ | ------------------------------------------------------------ |
| Valid message    | Local hook v0.1.0-alpha.30 with a fix commit                             | Base exited 1 on decode, corrected policy passed             |
| Invalid message  | Local hook with only the type changed                                    | Exited 1 for invalid type                                    |
| Optional signing | Hook source and branch rules                                             | Missing key skips signature checks, no rule requires signing |
| CI policy checks | GitHub Actions on Ubuntu with full history and the pinned Conform action | Inspect the PR log after publication                         |

The first retest used the base policy because pre-commit hid the unstaged edit.
Staging the policy before both probes resolved this setup issue. Independent
review found no blockers. The local Hugo 0.172.4 build passed with the pinned
theme and two existing deprecation warnings.
