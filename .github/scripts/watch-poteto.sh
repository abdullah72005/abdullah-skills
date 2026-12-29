#!/usr/bin/env bash
# Open one issue per skill when Lauren Tan (@poteto) publishes it on GitHub.
set -euo pipefail
names=${NAMES:-"design-principles project-goals empirical-research"}
title=${TITLE:-"poteto published"}

repos="cursor/plugins $(gh api 'users/poteto/repos?per_page=100&sort=pushed' -q '.[] | select(.fork | not) | .full_name')"
paths=$(for repo in $repos; do
  # An empty repo has no tree. Anything else that fails must fail the run.
  tree=$(gh api "repos/$repo/git/trees/HEAD?recursive=1" -q '.truncated, .tree[].path' 2>&1) || {
    [[ $tree == *"Git Repository is empty"* ]] && continue
    echo "cannot read $repo: $tree" >&2
    exit 1
  }
  [[ $(head -n1 <<<"$tree") == false ]] || { echo "tree of $repo is truncated" >&2; exit 1; }
  tail -n +2 <<<"$tree" | sed "s|^|$repo |"
done)

for name in $names; do
  found=$(grep -E "(^| |/)$name(/SKILL)?\.md$" <<<"$paths" || true)
  [[ -n $found ]] || { echo "not yet: $name"; continue; }
  links=$(while read -r repo path; do echo "- https://github.com/$repo/blob/HEAD/$path"; done <<<"$found")
  echo "found: $name"
  echo "$links"
  [[ ${DRY_RUN:-} ]] && continue
  seen=$(gh issue list --repo "$GITHUB_REPOSITORY" --state all --limit 100 --json title -q '.[].title')
  grep -qxF "$title $name" <<<"$seen" ||
    gh issue create --repo "$GITHUB_REPOSITORY" --title "$title $name" --body "$links"
done
