---
status: Complete
issue: 489
date: 2026-12-31
---

# Refresh Hugo in CI

Fetched [#489](https://github.com/denhamparry/website/issues/489) at 23:18 UTC
on 31 December 2026 with no comments. PR #487 addressed #483 by selecting the
language API by version in `layouts/partials/language.html`. Remove the obsolete
warning and update both pins in `.github/workflows/test.yml` to 0.173.2. Keeping
the old pin would require a new reason.

## Pre-merge checks

The main risk is a template regression with the newer build. Use the pinned
PaperMod submodule and Node 22 or later. The Hugo tests need no server.

| Requirement                                   | Evidence                                          | Result                              |
| --------------------------------------------- | ------------------------------------------------- | ----------------------------------- |
| Remove the warning and keep both jobs aligned | Inspect test and Lighthouse setup                 | Warning removed, both at 0.173.2    |
| Preserve Netlify 0.82.1                       | Compare `netlify.toml` with main                  | Unchanged                           |
| Build with Hugo 0.173.2                       | `npm run test:hugo` and `hugo --gc --minify`      | 10 tests passed and build succeeded |
| Avoid new workflow errors                     | Run `actionlint` on the workflow before and after | No errors in either version         |
