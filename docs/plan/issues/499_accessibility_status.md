---
status: Complete
issue: 499
date: 2027-01-01
---

# Check each page before the accessibility audit

Fetched [#499](https://github.com/denhamparry/website/issues/499) at 17:13 UTC
on 1 January 2027 with no comments. The probe from #497 and #498 checks only the
homepage. An accessible error document can still pass the audit.

Change this plan and `tests/accessibility/test-accessibility.js`. Check the
final navigation response before running axe. Report missing or unexpected
responses through the existing failure counter and close each tab even on
failure. Preserve redirects and continue to the next page.

## Pre-merge checks

Local checks use the pinned PaperMod theme, npm dependencies and Chrome. CI
specifies Node 22 and Hugo 0.173.2. Run the stub separately from `bash test.sh`,
which starts and stops Hugo on port 1313.

| Requirement                | Evidence                                                         | Result                                                                                          |
| -------------------------- | ---------------------------------------------------------------- | ----------------------------------------------------------------------------------------------- |
| Reject broken talks pages  | Run the script with a healthy homepage and accessible error HTML | Base exited 0 on 500. Both 500 and 404 now exit 1 with page and status. Other pages still pass. |
| Audit all three pages      | Run the accessibility command under Hugo                         | Full suite exited 0 with all three pages audited and no violations.                             |
| Choose the expected status | Follow redirects with curl on Hugo 0.173.2                       | All three return 200 including /404.html. A missing URL returns 404.                            |

A search for `page.goto` in tests found one shared audit loop. Functional tests
check page content or navigation separately, including a real missing page.
Their expectations differ and remain unchanged.
