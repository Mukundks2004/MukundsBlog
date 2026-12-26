#!/usr/bin/env bash
# Upload files for a post to R2, under posts/{YYYY}/{MM}/{slug}/

set -eu

bucket="blog-images"
base_url="https://img.mukunds.blog"
usage='Usage: bash tools/upload_asset.sh [--force] <post-slug> <file>...'

force=0
if [[ ${1:-} == "--force" ]]; then
  force=1
  shift
fi

if (($# < 2)); then
  echo "$usage" >&2
  exit 1
fi

slug="$1"
shift
root="$(cd "$(dirname "$0")/.." && pwd)"
env_file="$root/.r2.env"

if [[ ! -f $env_file ]]; then
  echo "Missing $env_file. Copy .r2.env.example to .r2.env and fill it in." >&2
  exit 1
fi

# Stripping carriage returns lets the file be edited with Windows line endings.
source <(tr -d '\r' <"$env_file")

for var in R2_ACCOUNT_ID R2_ACCESS_KEY_ID R2_SECRET_ACCESS_KEY; do
  if [[ -z ${!var:-} ]]; then
    echo "$var is not set in $env_file" >&2
    exit 1
  fi
done

endpoint="https://$R2_ACCOUNT_ID.r2.cloudflarestorage.com"

# The post's filename gives the year and month.
matches="$(find "$root/_posts" -type f -name "????-??-??-$slug.md")"

if [[ -z $matches ]]; then
  echo "No post found with slug: $slug" >&2
  exit 1
fi

if (($(printf '%s\n' "$matches" | wc -l) > 1)); then
  echo "More than one post has the slug $slug:" >&2
  echo "$matches" >&2
  exit 1
fi

name="${matches##*/}"
prefix="posts/${name:0:4}/${name:5:2}/$slug"

# Check every file before uploading any of them.
for file in "$@"; do
  if [[ ! -f $file ]]; then
    echo "File not found: $file" >&2
    exit 1
  fi
done

for file in "$@"; do
  # Spaces and other awkward characters would need escaping in the URL.
  target="$(basename "$file" | sed 's/[^A-Za-z0-9._-]\{1,\}/-/g')"
  key="$prefix/$target"
  url="$base_url/$key"

  # The type tells browsers whether to show, play or download the file.
  case "$(printf '%s' "${target##*.}" | tr '[:upper:]' '[:lower:]')" in
    jpg | jpeg) type="image/jpeg" ;;
    png) type="image/png" ;;
    gif) type="image/gif" ;;
    webp) type="image/webp" ;;
    avif) type="image/avif" ;;
    svg) type="image/svg+xml" ;;
    mp4) type="video/mp4" ;;
    webm) type="video/webm" ;;
    mp3) type="audio/mpeg" ;;
    wav) type="audio/wav" ;;
    pdf) type="application/pdf" ;;
    txt) type="text/plain; charset=utf-8" ;;
    json) type="application/json" ;;
    zip) type="application/zip" ;;
    swf) type="application/x-shockwave-flash" ;;
    *) type="application/octet-stream" ;;
  esac

  # The query string stops Cloudflare caching a "Not Found" for the real URL.
  status="$(curl -s -o /dev/null -I -w '%{http_code}' "$url?check=$RANDOM$RANDOM" || true)"
  if ((!force)) && [[ $status == 200 ]]; then
    echo "Already uploaded, skipping (use --force to replace): $url" >&2
    continue
  fi

  # The keys are passed on stdin so they don't show up in the process list.
  printf 'user = "%s:%s"\n' "$R2_ACCESS_KEY_ID" "$R2_SECRET_ACCESS_KEY" |
    curl --config - --silent --show-error --fail-with-body \
      --aws-sigv4 "aws:amz:auto:s3" \
      --header "x-amz-content-sha256: UNSIGNED-PAYLOAD" \
      --header "Content-Type: $type" \
      --upload-file "$file" \
      "$endpoint/$bucket/$key"
  echo "$url"
done
