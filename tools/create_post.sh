#!/usr/bin/env bash

# Don't fail silently
set -eu

root="$(cd "$(dirname "$0")/.." && pwd)"
template="$root/_drafts/YYYY-MM-DD-dash-separated-title.md"

title="$*"

# Get slug from title name by making lowercase, turning bad chars into '-'
slug="$(printf '%s' "$title" |
  tr '[:upper:]' '[:lower:]' |
  sed "s/['’]//g; s/[^[:alnum:]]\{1,\}/-/g; s/^-//; s/-$//")"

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

echo "Created $post"
