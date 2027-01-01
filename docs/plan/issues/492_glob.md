---
status: Complete
issue: 492
date: 2027-01-01
---

# Raise the glob override

Fetched [#492](https://github.com/denhamparry/website/issues/492) at 16:39 UTC
on 1 January 2027 with no comments. Dependabot run 53049478837 identified
15.0.14 as the minimum fix. The override blocks it independently of #490. Keep
override removal in #440.

Change only this plan, `package.json` and `package-lock.json`. Raise the range,
run `npm install` and check for unrelated changes. All five consumers request
older major versions. Report any incompatibility on the issue and preserve every
test.

## Pre-merge checks

| Requirement                    | Evidence                                                                            | Result                                                  |
| ------------------------------ | ----------------------------------------------------------------------------------- | ------------------------------------------------------- |
| Override and all locked copies | Search both manifests for glob and check versions with jq                           | 14.0.9 failed. Now ^15.0.14 with only 15.0.21 locked    |
| Clean install                  | Run npm ci and inspect npm ls glob                                                  | Exit 0, all five consumers share one copy               |
| Jest and site tests            | Run npm test with PaperMod, Hugo on port 1313 and Chromium, then stop the server    | Exit 0, 20 tests passed and no accessibility violations |
| Link crawler                   | Run npm run test:links against public                                               | Exit 0, 12 links scanned                                |
| CI                             | GitHub Actions runs the three npm test stages with Node 22, Hugo 0.173.2 and Chrome | Verify on the PR                                        |
