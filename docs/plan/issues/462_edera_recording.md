---
status: Complete
issue: 462
date: 2026-12-31
---

# Check the Edera recording

Fetched [#462](https://github.com/denhamparry/website/issues/462) on 31 December
2026 at 22:09 UTC. The
[worker report](https://github.com/denhamparry/website/issues/462#issuecomment-8264226723)
suggested a temporary failure. Check the recording independently before editing
`content/talks.md` and this plan. Keep the talk and use the canonical URL only
if YouTube confirms the same video. A successful request alone can hide an
unavailable recording.

## Pre-merge evidence

- [Run 46545419715](https://github.com/denhamparry/website/actions/runs/46545419715)
  reported one HTTP/2 error at line 263. Both URLs now return HTTP 200 over
  HTTP/2 and identify the playable Project Spotlight recording for Edera. The
  failure was temporary. No archive or removal is needed.
- Use the canonical watch URL without the sharing parameter. A check for that
  URL failed on the original source and passed on the updated source and
  rendered page. No other YouTube live links remain in the content.
- The sandbox blocked a shell invocation. With shell access, all nine
  `npm run test:hugo` checks passed with Hugo 0.172.4 and the pinned theme.
  Lychee 0.24.2 passed all 87 links with the monthly workflow arguments.
- Use the PR closing reference for #462. The owner controls merge and queue
  labels.
