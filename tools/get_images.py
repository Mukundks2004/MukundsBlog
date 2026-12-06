#!/usr/bin/env python3
"""
Downloads every remote image referenced by the repo's markdown files.

Detects:
  - Markdown images:  ![alt](https://...)
  - HTML images:      <img src="https://...">
  - Front matter:     image: https://...   /   image:\\n  path: https://...

Only http(s) URLs are downloaded; local paths are left alone.

  2024-12-14-a-strange-painting.md  ->  <out-dir>/a-strange-painting/<file>

Examples:
  python tools/get_images.py --dry-run
  python tools/get_images.py
  python tools/get_images.py --rewrite
  python tools/get_images.py --out-dir C:\\Users\\mks\\Documents\\ImageMigration2026\\Out --bucket https://img.mukunds.blog/
"""

import argparse
import os
import re
import sys
import urllib.error
import urllib.parse
import urllib.request
from pathlib import Path

EXCLUDED_DIRS = {"_site", ".git", "node_modules", "vendor"}
USER_AGENT = "Mozilla/5.0 (MukundsBlog image migration)"

EXT_BY_TYPE = {
    "image/png": ".png", "image/jpeg": ".jpg", "image/gif": ".gif", "image/webp": ".webp",
    "image/avif": ".avif", "image/svg+xml": ".svg", "image/bmp": ".bmp", "image/x-icon": ".ico",
}

PATTERNS = [
    re.compile(r"!\[[^\]]*\]\(\s*<?(?P<u>https?://[^)\s>]+)"),                      # ![alt](url "title")
    re.compile(r"<img\b[^>]*?\bsrc\s*=\s*[\"'](?P<u>https?://[^\"']+)"),            # <img src="url">
    re.compile(r"^\s*(?:path|image)\s*:\s*[\"']?(?P<u>https?://[^\s\"']+)", re.M),  # front matter
]


def find_markdown(repo: Path):
    for root, dirs, files in os.walk(repo):
        dirs[:] = [d for d in dirs if d not in EXCLUDED_DIRS]
        for f in files:
            if f.lower().endswith(".md"):
                yield Path(root) / f


def extract_urls(text: str):
    seen = []
    for p in PATTERNS:
        for m in p.finditer(text):
            u = m.group("u")
            if u not in seen:
                seen.append(u)
    return seen


def file_name_from_url(url: str) -> str:
    name = urllib.parse.unquote(os.path.basename(urllib.parse.urlparse(url).path))
    if not name or name == "images":
        name = "image"
    return re.sub(r"[^\w.\-]", "_", name)


def download(url: str, dest: Path) -> str:
    """Download url to dest; return the Content-Type. Removes dest if not an image."""
    safe = urllib.parse.quote(url, safe=":/?&=%#@+,;~!*'()$[]")
    req = urllib.request.Request(safe, headers={"User-Agent": USER_AGENT})
    with urllib.request.urlopen(req, timeout=60) as resp:
        ctype = (resp.headers.get("Content-Type") or "").split(";")[0].strip().lower()
        if not ctype.startswith("image/"):
            raise ValueError(f"not an image (Content-Type: {ctype})")
        data = resp.read()
    dest.write_bytes(data)
    return ctype


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--rewrite", action="store_true",
                    help="Rewrite markdown so references point at the local copy (/<out-dir>/<folder>/<file>).")
    ap.add_argument("--dry-run", action="store_true", help="Print what would happen; download and write nothing.")
    ap.add_argument("--out-dir", default="assets/img",
                    help="Folder that receives the per-post folders (absolute, or relative to the repo). "
                         "Upload its CONTENTS to the root of the R2 bucket.")
    ap.add_argument("--bucket",
                    help="Optional public base URL of the R2 bucket (e.g. https://assets.example.com). "
                         "References are rewritten to <bucket-url>/<post-folder>/<file> (implies --rewrite).")
    args = ap.parse_args()

    for stream in (sys.stdout, sys.stderr):
        stream.reconfigure(encoding="utf-8", errors="replace")

    repo = Path(__file__).resolve().parent.parent
    out_root = Path(args.out_dir)
    if not out_root.is_absolute():
        out_root = repo / out_root
    out_root = out_root.resolve()

    rewrite = args.rewrite
    url_base = None
    if args.bucket:
        b = args.bucket
        if re.match(r"^https?://", b):
            url_base = b.rstrip("/")
        elif "." in b:
            url_base = "https://" + b.rstrip("/")
        else:
            url_base = f"https://{b}.r2.dev"
            print(f"WARNING: '{b}' looks like a bare bucket name; assuming {url_base}. R2 public URLs are usually "
                  "https://pub-<hash>.r2.dev or a custom domain - pass the full URL if so.", file=sys.stderr)
        rewrite = True
    elif rewrite:
        try:
            url_base = "/" + out_root.relative_to(repo).as_posix().strip("/")
        except ValueError:
            sys.exit("--rewrite without --bucket needs --out-dir inside the repo.")

    downloaded = skipped = failed = 0

    for md in sorted(find_markdown(repo)):
        text = md.read_text(encoding="utf-8")
        urls = extract_urls(text)
        if not urls:
            continue

        folder_name = re.sub(r"^\d{4}-\d{2}-\d{2}-", "", md.stem)
        folder = out_root / folder_name
        rel = md.relative_to(repo)
        print(f"\n{rel} -> {folder} ({len(urls)} image(s))")

        mapping = {}
        used = set()

        for url in urls:
            try:
                name = file_name_from_url(url)
                base, ext = os.path.splitext(name)
                i = 1
                while name.lower() in used:
                    name = f"{base}-{i}{ext}"
                    i += 1
                dest = folder / name

                if args.dry_run:
                    print(f"  [dry] {url} -> {name}")
                    used.add(name.lower())
                    mapping[url] = f"{url_base}/{folder_name}/{name}"
                    continue

                folder.mkdir(parents=True, exist_ok=True)

                if dest.exists() and dest.stat().st_size > 0:
                    print(f"  [skip] {name} exists")
                    skipped += 1
                else:
                    ctype = download(url, dest)
                    if not ext and ctype in EXT_BY_TYPE:
                        new_name = name + EXT_BY_TYPE[ctype]
                        os.replace(dest, folder / new_name)
                        name = new_name
                    print(f"  [ok]   {name}")
                    downloaded += 1
                used.add(name.lower())
                mapping[url] = f"{url_base}/{folder_name}/{name}"
            except Exception as e:  # noqa: BLE001 - report and continue
                print(f"WARNING:   FAILED {url} : {e}", file=sys.stderr)
                failed += 1

        if rewrite and not args.dry_run and mapping:
            new = text
            for u in sorted(mapping, key=len, reverse=True):
                new = new.replace(u, mapping[u])
            if new != text:
                md.write_text(new, encoding="utf-8", newline="")
                print(f"  rewrote references in {rel}")

    print(f"\nDone. Downloaded: {downloaded}  Skipped(existing): {skipped}  Failed: {failed}")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
