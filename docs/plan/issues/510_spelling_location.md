---
status: Complete
issue: 510
date: 2027-01-01
---

# Correct the spelling test location

[#510](https://github.com/denhamparry/website/issues/510) follows #508, which
removed the last spelling scripts from `scripts/`. The test category heading in
`tests/README.md` still points there.

Name `cspell.json` in the heading instead. It sits in the repository root and
configures `npm run test:spell`. No other text needs to change.

## Files modified

- `tests/README.md`
- `docs/plan/issues/510_spelling_location.md`

## Required acceptance verification

All rows are pre-merge and owned by the PR author.

| Requirement            | Evidence                                                    | Result            |
| ---------------------- | ----------------------------------------------------------- | ----------------- |
| Old location removed   | `rg -n 'Spelling Tests \(.scripts/' tests/README.md`        | No matches        |
| Named path is relevant | `cspell.json` exists and defines the `.spelling.txt` source | Exists, confirmed |
| Spelling               | `npm run test:spell` after `npm ci`                         | Exit 0, no issues |
