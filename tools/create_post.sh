#!/usr/bin/env bash

set -eu

root="$(cd "$(dirname "$0")/.." && pwd)"
template="$root/_drafts/YYYY-MM-DD-dash-separated-title.md"

title="$*"

slug="$(printf '%s' "$title" |
  tr '[:upper:]' '[:lower:]' |
  sed "s/['’]//g; s/[^[:alnum:]]\{1,\}/-/g; s/^-//; s/-$//")"

if [[ -z $slug ]]; then
  echo "Usage: bash tools/create_post.sh \"My Blog Post\"" >&2
  exit 1
fi

if [[ ! -f $template ]]; then
  echo "Template not found: $template" >&2
  exit 1
fi

now="$(date '+%Y-%m-%d %H:%M:%S %z')"
post="$root/_posts/${now%% *}-$slug.md"

if [[ -e $post ]]; then
  echo "Post already exists: $post" >&2
  exit 1
fi

escaped="$(printf '%s' "$title" | sed 's/\\/\\\\/g; s/"/\\"/g')"

TITLE_LINE="title: \"$escaped\"" DATE_LINE="date: $now" awk '
  !t && /^title:/ { print ENVIRON["TITLE_LINE"]; t = 1; next }
  !d && /^date:/ { print ENVIRON["DATE_LINE"]; d = 1; next }
  { print }
' "$template" >"$post"

echo "Created $post"
