---
status: Complete
issue: 461
date: 2026-12-31
---

# Review the Talks page

Fetched [#461](https://github.com/denhamparry/website/issues/461) on 31 December
2026 at 19:22 UTC. The
[worker comment](https://github.com/denhamparry/website/issues/461#issuecomment-8263383178)
records assignment only. The last review was on 14 November.

## Plan and scope

Check historical dates and link destinations before updating `content/talks.md`
and this plan. Keep past talks even when their event pages disappear. A
successful HTTP response can hide a redirect to an unrelated page. Preserve
rate-limited archive links unless there is evidence they are stale.

## Pre-merge checks

| Requirement        | Evidence                                                                                                                                                |
| ------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Accuracy and links | All 102 entries are in date order. The cover and slides exist. Of 83 distinct external URLs, 80 returned HTTP 200 and three archive links returned 429. |
| Review marker      | Verified 2026-12-31 in the front matter.                                                                                                                |
| Build and render   | `npm run test:hugo` passed all nine checks with Node 24, Hugo 0.172.4 and the pinned theme. All 102 talks rendered.                                     |
| Issue closure      | Include `Closes #461` in the PR and verify the link before review.                                                                                      |

## Review findings

The Guadalajara archive lists the session and recording. The Brussels schedule
places the talk on 4 February and was linked twice. The Detroit and Los Angeles
links led to later conferences, so both now point to reports for the correct
years. Three online episodes redirected to the same product page. A rendered
page check rejected those links in the original build and passed after removal.
