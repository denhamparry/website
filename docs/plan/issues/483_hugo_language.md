---
status: Complete
issue: 483
date: 2026-12-31
---

# Keep Hugo language templates compatible

Fetched [#483](https://github.com/denhamparry/website/issues/483) at 22:11 UTC
on 31 December 2026. The
[worker comment](https://github.com/denhamparry/website/issues/483#issuecomment-8266654133)
covers assignment. The search page review in #481 and #460 provides context
only.

## Scope and risk

Hugo 0.173.2 exits 1 on both removed language methods. A search of local and
PaperMod layouts found two RSS templates and one base template. The local RSS
template already takes precedence. Add a local
[base template](../../../layouts/_default/baseof.html) and share a version check
in `layouts/partials/language.html` with `layouts/_default/rss.xml`. Compare
numeric version components because 0.82 sorts after 0.158 as text. Review the
override when updating PaperMod. Keep both build pins and the submodule
unchanged. Extend `tests/hugo/test-hugo-build.js` to check output.

## Pre-merge checks

With PaperMod initialised, run local builds in separate output directories. The
Node build test invokes Hugo directly and needs no server.

| Requirement         | Evidence                                            | Result                                                         |
| ------------------- | --------------------------------------------------- | -------------------------------------------------------------- |
| Removed methods     | Node 24 and Hugo 0.173.2, `npm run test:hugo`       | 10 checks passed                                               |
| Netlify and CI pins | `hugo --gc --minify` on 0.82.1 and 0.172.4          | Both passed without warnings                                   |
| Feed and direction  | Parse RSS and inspect HTML against pinned baselines | Identical feeds and `dir=auto` on home, search and talks pages |
