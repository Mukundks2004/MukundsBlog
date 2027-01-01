#!/usr/bin/env bash
# Upload files for a post to R2, under posts/{YYYY}/{MM}/{slug}/

# Don't fail silently
set -eu

bucket="blog-images"
usage='Usage: bash tools/upload_asset.sh {--force} {slug or title} {file} {file2}'

# Set 'force' variable if flag is set
force=0
if [[ ${1:-} == "--force" ]]; then
  force=1
  shift
fi

if [[ -n ${UPLOAD_FILE:-} ]]; then
  set -- "$@" "$UPLOAD_FILE"
fi

# Fail if usage is incorrect
if (($# < 2)); then
  echo "$usage" >&2
  exit 1
fi

# Extract slug variable, root of dir, and env file path
post="$1"
shift
root="$(cd "$(dirname "$0")/.." && pwd)"
source "$root/tools/slugify.sh"
slug="$(slugify "$post")"
env_file="$root/.r2.env"
base_url="$(ruby -ryaml -e 'puts YAML.safe_load_file(ARGV[0], aliases: true).fetch("cdn")' "$root/_config.yml")"
base_url="${base_url%/}"
if [[ ! $base_url =~ ^https?://[^/]+ ]]; then
  echo "Set cdn to the public asset URL in $root/_config.yml." >&2
  exit 1
fi

if [[ ! -f $env_file ]]; then
  echo "Missing $env_file. Copy .r2.env.example to .r2.env and fill it in." >&2
  exit 1
fi

# This line strips the carriage return, so the credential in windows is only the visible text
source <(tr -d '\r' <"$env_file")

# Ensure all vars are set
for var in R2_ACCOUNT_ID R2_ACCESS_KEY_ID R2_SECRET_ACCESS_KEY; do
  if [[ -z ${!var:-} ]]; then
    echo "$var is not set in $env_file" >&2
    exit 1
  fi
done

endpoint="https://$R2_ACCOUNT_ID.r2.cloudflarestorage.com"

matches="$(find "$root/_posts" -type f -name "????-??-??-$slug.md")"

# Error if slug not found (search goes by slug)
if [[ -z $slug || -z $matches ]]; then
  echo "No post found for: $post (looked for slug: $slug)" >&2
  exit 1
fi

# Error if slug finds multiple posts
if (($(printf '%s\n' "$matches" | wc -l) > 1)); then
  echo "More than one post has the slug $slug:" >&2
  echo "$matches" >&2
  exit 1
fi

name="${matches##*/}"
prefix="posts/${name:0:4}/${name:5:2}/$slug"

# Windows' "Copy as path" wraps paths in quotes, so remove these if they exist
files=()
for file in "$@"; do
  if [[ $file == \"*\" || $file == \'*\' ]]; then
    file="${file:1:${#file}-2}"
  fi
  files+=("$file")
done
set -- "${files[@]}"

# Make sure files exist and error otherwise
for file in "$@"; do
  if [[ ! -f $file ]]; then
    echo "File not found: $file" >&2
    exit 1
  fi
done

for file in "$@"; do
  # Figures out what to name file (e.g. it gets rid of brackets)
  target="$(to_ascii "$(basename "$file")" | LC_ALL=C sed 's/[^A-Za-z0-9._-]\{1,\}/-/g')"
  key="$prefix/$target"
  url="$base_url/$key"

  # Bucket records each type, so it tells a browser to display them, play them, etc. when served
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

  # If this file is already in the bucket then skip it
  status="$(curl -s -o /dev/null -I -w '%{http_code}' "$url?check=$RANDOM$RANDOM" || true)"
  if ((!force)) && [[ $status == 200 ]]; then
    echo "Already uploaded, skipping (use --force to replace): /$key" >&2
    continue
  fi

  # This does the upload
  # The keys are passed on stdin so they don't show up in the process list.
  printf 'user = "%s:%s"\n' "$R2_ACCESS_KEY_ID" "$R2_SECRET_ACCESS_KEY" |
    curl --config - --silent --show-error --fail-with-body \
      --aws-sigv4 "aws:amz:auto:s3" \
      --header "x-amz-content-sha256: UNSIGNED-PAYLOAD" \
      --header "Content-Type: $type" \
      --upload-file "$file" \
      "$endpoint/$bucket/$key"
  echo "/$key"
done
