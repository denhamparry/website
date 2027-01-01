#!/usr/bin/env bash
# Run the assignment step from the repository root without contacting GitHub.
set -euo pipefail
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export GITHUB_REPOSITORY=denhamparry/website GITHUB_EVENT_PATH="$tmp/event" tmp
export RUN_TITLE='fix(deps): bump js-yaml from 3.15.2 to 3.15.3'
sed -n '/^        run: |$/,$ { /^        run: |$/d; s/^          //p; }' \
  .github/workflows/auto-assign-prs.yml > "$tmp/step"

gh() {
  local repo="repos/$GITHUB_REPOSITORY"
  if [[ $* == "api --method GET $repo/pulls -f state=open -f head=$owner:$branch -f per_page=2" ]]; then
    cat "$tmp/results"
    return
  fi
  echo "$*" >> "$tmp/writes"
  echo '{"assignees":[{"login":"denhamparry"}]}'
}
export -f gh

check() {
  local author=$1 filter=$2 expected=$3 result=reject
  export owner=$4 branch=$5
  jq -n --arg title "$RUN_TITLE" --arg owner "$owner" --arg branch "$branch" '
    {workflow_run: {display_title: $title, pull_requests: [],
      head_repository: {id: 42, owner: {login: $owner}},
      head_branch: $branch, head_sha: "abc"}}' > "$GITHUB_EVENT_PATH"
  jq -n --arg author "$author" --arg branch "$branch" '
    [{number: 491, state: "open", user: {login: $author},
      head: {repo: {id: 42}, ref: $branch, sha: "abc"}}]' |
    jq "$filter" > "$tmp/results"

  : > "$tmp/writes"
  if bash "$tmp/step" > /dev/null; then result=accept; fi
  echo "$author $filter => $result"
  [[ $result == "$expected" ]]
  {
    if [[ $expected == accept ]]; then
      echo "api repos/$GITHUB_REPOSITORY/issues/491/assignees -f assignees[]=denhamparry"
      if [[ $author != denhamparry ]]; then
        echo "api repos/$GITHUB_REPOSITORY/pulls/491/requested_reviewers -f reviewers[]=denhamparry --silent"
      fi
    fi
  } > "$tmp/expected"
  diff -u "$tmp/expected" "$tmp/writes"
}

check denhamparry . accept denhamparry feature
check contributor . accept contributor 'feature/a&b'
check 'dependabot[bot]' . accept denhamparry dependabot/npm/js-yaml
for filter in '[]' '. + [(.[] | .number = 492)]' '.[0].state = "closed"' \
  '.[0].head.repo.id = 99' '.[0].head.ref = "other"' '.[0].head.sha = "old"'; do
  check contributor "$filter" reject contributor feature
done
