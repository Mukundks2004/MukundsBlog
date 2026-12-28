#!/usr/bin/env bash

# Don't fail silently
set -eu

# Everything lives in main() so bash reads the whole file before switching branches changes it
main() {

root="$(cd "$(dirname "$0")/.." && pwd)"
template="$root/_drafts/YYYY-MM-DD-dash-separated-title.md"

title="$*"

source "$root/tools/slugify.sh"
slug="$(slugify "$title")"

# If empty string then print usage
if [[ -z $slug ]]; then
  echo "Usage: bash tools/create_post.sh \"My Blog Post\"" >&2
  exit 1
fi

# Script requires template, errors otherwise
if [[ ! -f $template ]]; then
  echo "Template not found: $template" >&2
  exit 1
fi

now="$(date '+%Y-%m-%d %H:%M:%S %z')"
today="${now%% *}"
dir="$root/_posts/${today:0:4}/${today:5:2}"
post="$dir/$today-$slug.md"

# If slug exists today, error
if [[ -e $post ]]; then
  echo "Post already exists: $post" >&2
  exit 1
fi

# Start the post on its own branch, off the latest main
cd "$root"
branch="add/$slug"
current="$(git branch --show-current)"

if git show-ref -q --verify "refs/heads/$branch"; then
  echo "Branch already exists. To carry on with it: git switch $branch" >&2
  exit 1
fi

# Changes made on main can come along, but changes on another branch belong to that branch
if [[ $current != main && -n $(git status --porcelain) ]]; then
  echo "You have unshipped changes on $current. Ship or commit them first." >&2
  exit 1
fi

git fetch -q origin main || echo "Could not fetch, so branching from the last known main." >&2
git switch -q -c "$branch" --no-track origin/main

# Escape quotes and slashes to make it safe
escaped="$(printf '%s' "$title" | sed 's/\\/\\\\/g; s/"/\\"/g')"

# Create dir with parents if it does not exist
mkdir -p "$dir"

# Replace title and date and copy into a new file
TITLE_LINE="title: \"$escaped\"" DATE_LINE="date: $now" awk '
  !t && /^title:/ { print ENVIRON["TITLE_LINE"]; t = 1; next }
  !d && /^date:/ { print ENVIRON["DATE_LINE"]; d = 1; next }
  { print }
' "$template" >"$post"

echo "Created $post on branch $branch"
}

main "$@"
