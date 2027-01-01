---
status: Complete
issue: 497
date: 2027-01-01
---

# Fail accessibility checks on HTTP errors

Fetched [#497](https://github.com/denhamparry/website/issues/497) at 10:47 UTC
on 1 January 2027 with no comments. The homepage probe silently succeeds when it
skips the audit. The earlier Lighthouse work in #494 and #496 is separate.

Change only this plan and `tests/accessibility/test-accessibility.js`. Drain the
probe response, report any status other than 200 and set exit code 1. Preserve
connection errors and the audit of the site's own 404 page. Inspect the npm and
CI callers for similar gaps. CI specifies Node 22, Hugo 0.173.2 and Chrome.

## Pre-merge checks

| Requirement            | Local evidence                                                         | Result                                                                |
| ---------------------- | ---------------------------------------------------------------------- | --------------------------------------------------------------------- |
| Reject 404 and 500     | Run the script against a stub on port 1313 before and after the change | 404, 500 and 302 went from exit 0 to exit 1 with the status on stderr |
| Keep the audit working | Run `bash test.sh` with PaperMod, Hugo and Chromium                    | Exit 0, all three pages audited with no violations                    |
