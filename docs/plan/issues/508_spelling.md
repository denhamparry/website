---
status: Complete
issue: 508
date: 2027-01-01
---

# Document the cspell workflow

Fetched [#508](https://github.com/denhamparry/website/issues/508) at 22:39 UTC
on 1 January 2027 with no comments. The command list from #507 is correct, but
troubleshooting still leads to a missing npm script (exit 1). Keep the test
suite from #440 unchanged.

Update `tests/README.md` and `CLAUDE.md` to match the npm script and PR
workflow. Remove the unused scripts and their temporary file exclusions from
`.gitignore` and `cspell.json`. The tracked `.misspell-ignore` is empty. Only
the old wrapper reads it. External callers would need to switch to npm.

## Pre-merge checks

| Requirement      | Evidence                                                                      | Result                                            |
| ---------------- | ----------------------------------------------------------------------------- | ------------------------------------------------- |
| Current guidance | Search both guides for the old tool and check the dictionary path             | No old references, dictionary matches cspell.json |
| Valid commands   | Compare every README npm script with package.json                             | All six scripts exist, shell syntax passed        |
| Safe removal     | Search for callers of scripts/test-misspell.sh and scripts/extract-content.js | Both removed, no remaining callers                |
| Spelling         | Install locked dependencies and run `npm run test:spell`                      | Exit 0, no issues                                 |
