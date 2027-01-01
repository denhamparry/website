---
status: Complete
issue: 440
date: 2027-01-01
---

# Remove the test dependency overrides

[Issue 440](https://github.com/denhamparry/website/issues/440) fetched
2027-01-01 22:14 UTC. The
[migration proposal](https://github.com/denhamparry/website/issues/440#issuecomment-8292191533)
preserves the existing tests and changes the runner. The owner decides whether
equivalent coverage satisfies the Jest wording before merging.

## Approach and review

The six upstream package checks still show old glob ranges or a dependency on
test-exclude 7. Removing only the overrides at 6c736624 resolved minimatch 9.0.9
and 10.2.6. Replace those consumers instead of maintaining forks or polling.
Leave the historical #436 plan and #439 unchanged.

1. Edit package.json and package-lock.json with npm install. Switch both
   tests/functional files to node:test and standalone expect. Compare test
   bodies and check discovery, browser hooks and timeouts.
2. Provide Lychee in the local setup instructions and
   .github/workflows/test.yml. Check generated HTML locally including absolute
   site URLs, directory indexes and root links. Keep exclusions and the separate
   monthly external check. Update CLAUDE.md, tests/README.md, docs/plan.md and
   .spelling.txt.
3. Probe missing and valid files with the pinned CLI. Review CI installation,
   npm callers and the complete diff independently before aggregate tests. Use
   PaperMod, Hugo, Chrome and a temporary Hugo server on 1313 with cleanup.
   Existing test.sh runs the components, also run the exact npm commands. Revert
   the migration together if coverage regresses.

## Pre-merge acceptance

| Requirement                               | Owner and evidence                           | Result                                                                |
| ----------------------------------------- | -------------------------------------------- | --------------------------------------------------------------------- |
| No overrides or minimatch below 11.0.1    | Agent, jq and clean npm ci                   | No overrides or matching packages                                     |
| No invalid or overridden dependencies     | Agent, npm ls and lockfile                   | Full tree valid, filtered tree empty (exit 1)                         |
| Preserve 20 tests, Hugo and accessibility | Agent, npm test on local server and Actions  | Local 10 Hugo, 20 functional and 100 accessibility passed, CI pending |
| Generated links and exclusions            | Agent, npm run test:links and broken fixture | Local pass, missing file rejected (exit 2), CI pending                |
| Runner change                             | Owner, review proposed equivalence           | Pending                                                               |

Ubuntu Actions declares Node 22, Hugo and Chrome. Bash, curl, SHA256 utilities
and tar for the pinned Linux binary are inferred from the runner image until
confirmed in CI. Local checks alone cannot establish runner success.

Independent review prompted a separate advisory CI check for external URLs found
only in HTML. Lychee 0.25.0 listed the social links in a dry run. The checksum
and installation commands passed locally. The repository flake pins Lychee
0.18.1 without the required directory index option, so install the documented
release separately. Browser library setup required local Nix paths. No machine
paths are committed.
