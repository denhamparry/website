---
status: Complete
issue: 504
date: 2027-01-01
---

# Update transitive semver

Fetched [#504](https://github.com/denhamparry/website/issues/504) at 18:07 UTC
on 1 January 2027 with no comments. The affected development dependencies
predate #503. Leave the glob change from #492 alone.

Change only this plan and `package-lock.json`. Run `npm update semver`, check
every consumer range and discard unrelated changes. Existing ranges allow the
patches without an override. Keep the patched cspell copy intact.

## Pre-merge checks

| Requirement                                           | Evidence                                                                    | Result                                                                       |
| ----------------------------------------------------- | --------------------------------------------------------------------------- | ---------------------------------------------------------------------------- |
| All copies at least 6.3.2 or 7.8.6 within their major | Check lock versions with jq and compare integrity with npm                  | One 6.3.2 and four 7.8.6 copies, all hashes match                            |
| Reproducible install                                  | Run npm ci and npm ls semver                                                | Both exited 0, all six consumers satisfied                                   |
| Remove GHSA-rfgr-cjwv-66j6                            | Run npm audit                                                               | Exit 1 before update, then exit 0 with no vulnerabilities                    |
| Preserve every test                                   | Run npm test with PaperMod, Hugo on port 1313 and Chromium                  | Exit 0, 10 build checks, 20 functional tests and no accessibility violations |
| CI                                                    | Website Tests runs all three stages on Node 22 with Hugo 0.173.2 and Chrome | Verify on the PR                                                             |
