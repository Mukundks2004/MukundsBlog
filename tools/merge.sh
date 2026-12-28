#!/usr/bin/env bash

# Don't fail silently
set -eu

die() {
  echo "$*" >&2
  exit 1
}

main() {
  root="$(cd "$(dirname "$0")/.." && pwd)"
  cd "$root"
  source tools/slugify.sh

  branch="$(git branch --show-current)"
  # On main, ask what kind of change this is. The branch is only created once confirmed
  new_branch=0
  type=""
  if [[ $branch == main ]]; then
    [[ -n $(git status --porcelain) ]] || die "Nothing to merge."
    [[ -z $(git log --oneline origin/main..HEAD) ]] || die "main has local commits. Move them to a branch first."
    read -r -p "You are on main. Is this an admin or edit change? " type
    [[ $type == @(admin|edit) ]] || die "Expected admin or edit."
    new_branch=1
  fi

  [[ $new_branch == 1 || $branch == */* ]] || die "Can only merge from main or an add/, edit/ or admin/ branch, not '$branch'."
  case ${type:-${branch%%/*}} in
  add) prefix="Add" ;;
  edit) prefix="Edit" ;;
  admin) prefix="Admin" ;;
  *) die "Can only merge from main or an add/, edit/ or admin/ branch, not '$branch'." ;;
  esac

  command -v gh >/dev/null || die "GitHub CLI (gh) is not installed. See docs/merging.md."
  gh auth status >/dev/null 2>&1 || die "Not logged in to GitHub. Run: gh auth login"

  git fetch -q origin main

  # There must be something that main doesn't have, committed or not
  changes="$(git status --short)"
  commits="$(git log --oneline origin/main..HEAD)"
  [[ -n $changes || -n $commits ]] || die "Nothing to merge."

  description="$*"

  # Posts that are on this branch but not on main
  posts="$({
    git diff --name-only --diff-filter=A origin/main -- _posts
    git ls-files --others --exclude-standard -- _posts
  } | sort -u)"

  # A new post names its own PR
  if [[ -z $description && $prefix == Add && -n $posts && $posts != *$'\n'* ]]; then
    description="$(tr -d '\r' <"$posts" | sed -n 's/^title: *//p' | head -n 1)"
    if [[ $description == \"*\" ]]; then
      description="${description:1:${#description}-2}"
      description="$(printf '%s' "$description" | sed 's/\\\(["\\]\)/\1/g')"
    elif [[ $description == \'*\' ]]; then
      description="${description:1:${#description}-2}"
    fi
  fi
  [[ -n $description ]] || read -r -p "PR description ($prefix: ...): " description
  [[ -n $description ]] || die "A description is required."
  title="$prefix: ${description#"$prefix: "}"

  if ((new_branch)); then
    slug="$(slugify "${description#"$prefix: "}")"
    [[ -n $slug ]] || die "The description needs some letters or numbers."
    branch="$type/$slug"
    ! git show-ref -q --verify "refs/heads/$branch" || die "Branch $branch already exists. Use a different description."
  fi

  echo
  echo "$title  ($branch -> main)"
  [[ -z $commits ]] || printf '\nCommits:\n%s\n' "$commits"
  [[ -z $changes ]] || printf '\nUncommitted changes, all of which will be included:\n%s\n' "$changes"

  # Catch leftovers from the template
  while IFS= read -r post; do
    if [[ -n $post ]] && tr -d '\r' <"$post" | grep -qE '^(Intro|## Topic|some text)$|common/placeholder\.jpg'; then
      printf '\nWARNING: %s still has template placeholders.\n' "$post"
    fi
  done <<<"$posts"

  echo
  read -r -p "Merge into main? [y/N] " answer
  [[ $answer == [yY] ]] || die "Cancelled. Nothing was changed."

  # The workflow only runs after a merge, so this is the check that stops a broken main
  echo "Building the site..."
  bash tools/test.sh || die "Build failed, so nothing was merged."

  ((!new_branch)) || git switch -q -c "$branch"
  git add -A
  git diff --cached --quiet || git commit -q -m "$title"
  git push -q -u origin "$branch"

  # Reuse the PR if a previous attempt got this far
  number="$(gh pr list --head "$branch" --base main --state open --json number --jq '.[0].number // empty')"
  if [[ -z $number ]]; then
    gh pr create --base main --head "$branch" --title "$title" --body ""
    number="$(gh pr list --head "$branch" --base main --state open --json number --jq '.[0].number // empty')"
    [[ -n $number ]] || die "Could not find the new PR. Run this again."
  fi

  # GitHub can take a few seconds to work out whether a new PR is mergeable
  merged=0
  for attempt in 1 2 3 4 5; do
    if gh pr merge "$number" --squash --subject "$title (#$number)" --body "" \
      --match-head-commit "$(git rev-parse HEAD)"; then
      merged=1
      break
    fi
    ((attempt == 5)) || sleep 3
  done
  ((merged)) || die "PR #$number is open but did not merge. Fix the problem above, then run this again."

  git switch -q main
  git pull -q --ff-only origin main
  git branch -q -D "$branch"
  git branch -q -d -r "origin/$branch" 2>/dev/null || true # GitHub deletes the remote branch itself

  echo "Merged: $title (#$number). The Deploy workflow will now publish it."
}

main "$@"
