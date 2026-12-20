#!/bin/bash
# Publish the current PDFs WITHOUT keeping old versions in history.
#
# Usage:
#   ./update.sh                     publish the files you changed/added in this folder
#   ./update.sh path/to/new.pdf ... publish the given files (copied here first)
#
# The script first syncs this folder with GitHub (so an out-of-date copy on
# another machine never overwrites newer files), keeping the files being
# published, then replaces the single commit and force-pushes it.
{ # braces: bash reads the whole script before running (the reset may rewrite this file)
set -e
here="$(cd "$(dirname "$0")" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

# 1. Set aside the files to publish.
if [ $# -gt 0 ]; then
  for f in "$@"; do cp "$(realpath "$f")" "$tmp/"; done
  cd "$here"
else
  cd "$here"
  git status --porcelain -z --untracked-files=all | while IFS= read -r -d '' entry; do
    [ "${entry:0:2}" = " D" ] || [ "${entry:0:2}" = "D " ] && continue
    path="${entry:3}"
    mkdir -p "$tmp/$(dirname "$path")" && cp "$path" "$tmp/$path"
  done
fi

# 2. Sync with GitHub, then put the files back.
git fetch -q origin
git reset -q --hard origin/main
cp -r "$tmp/." "$here/"

# 3. Publish, if anything changed.
git add -A
if git diff --cached --quiet; then
  echo "Nothing changed; folder is now in sync with GitHub."
  exit 0
fi
git commit --amend -q -m "current lecture PDFs ($(date +%F))"
git push --force -q origin main
git reflog expire --expire=now --all && git gc -q --prune=now
echo "Published."
exit
}
