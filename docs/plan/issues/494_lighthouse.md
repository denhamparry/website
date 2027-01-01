---
status: Complete
issue: 494
date: 2027-01-01
---

# Check Hugo before Lighthouse

Fetched [#494](https://github.com/denhamparry/website/issues/494) at 10:07 UTC
on 1 January 2027 with no comments. Run 53046776531 in #493 masked a missing
theme. Keep the Hugo 0.173.2 pin from #489 and the existing content filter.

In `.github/workflows/test.yml`, fetch PaperMod, separate installation from the
audit, bound startup and check both URLs before invoking Lighthouse. Follow the
talks redirect and stop the background process on exit. Keep audit failures
visible and advisory. Only this plan and the workflow change. The other server
starts after a blocking build in the test job.

## Pre-merge validation

Use the workflow's Ubuntu Bash environment as the target. Checkout, Hugo and
Node are specified there. Assume curl is installed and exercise its options
locally. Run the extracted step with real Hugo and a recording Lighthouse
stand-in. A workflow-only change skips the live audit.

| Requirement            | Evidence                                                                       | Result                                           |
| ---------------------- | ------------------------------------------------------------------------------ | ------------------------------------------------ |
| Fetch the pinned theme | Inspect checkout and submodule                                                 | submodules enabled, pin verified                 |
| Reject a failed build  | Run without PaperMod and check the audit never starts                          | Original exited 0, revised exited 1 before audit |
| Serve both pages       | Verify final HTTP 200 responses with PaperMod before an advisory audit failure | Both returned 200, audit warning, exit 0         |
| Validate the workflow  | Run actionlint and the Hugo build tests with Node 22 or later                  | No lint errors, all 10 tests passed              |
