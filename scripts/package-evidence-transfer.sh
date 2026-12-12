#!/usr/bin/env bash
set -euo pipefail

ROOT="$(git rev-parse --show-toplevel)"
cd "$ROOT"

OUT="$ROOT/research-workspace-transfer-2026-12-12.tar.gz"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

# Capture tracked edits against HEAD, including staged and unstaged changes.
git diff --binary HEAD > "$WORK/local-worktree.patch"
git status --short --branch > "$WORK/git-status.txt"
git branch --show-current > "$WORK/current-branch.txt"
git rev-parse HEAD > "$WORK/current-head.txt"
git diff --stat HEAD > "$WORK/git-diff-stat.txt"
if git diff --check HEAD > "$WORK/git-diff-check.txt" 2>&1; then
  echo "PASS" > "$WORK/git-diff-check-status.txt"
else
  echo "CHECK OUTPUT REQUIRES REVIEW" > "$WORK/git-diff-check-status.txt"
fi

# Collect every non-ignored untracked file without changing the working tree.
git ls-files --others --exclude-standard -z > "$WORK/untracked-all.zlist"
: > "$WORK/untracked-files.zlist"
FILE_COUNT=0
while IFS= read -r -d '' file; do
  case "$file" in
    "$(basename "$OUT")") continue ;;
  esac
  printf '%s\0' "$file" >> "$WORK/untracked-files.zlist"
  FILE_COUNT=$((FILE_COUNT + 1))
done < "$WORK/untracked-all.zlist"

# Build a SHA-256 manifest for the untracked files and the tracked diff.
: > "$WORK/LOCAL_SHA256SUMS"
while IFS= read -r -d '' file; do
  sha256sum -- "$file" >> "$WORK/LOCAL_SHA256SUMS"
done < "$WORK/untracked-files.zlist"
sha256sum "$WORK/local-worktree.patch" | sed "s#  $WORK/#  #" >> "$WORK/LOCAL_SHA256SUMS"

# Include original local files byte-for-byte; no file in the working tree is edited.
tar -czf "$OUT" \
  --null -T "$WORK/untracked-files.zlist" \
  -C "$WORK" \
  local-worktree.patch \
  git-status.txt \
  current-branch.txt \
  current-head.txt \
  git-diff-stat.txt \
  git-diff-check.txt \
  git-diff-check-status.txt \
  LOCAL_SHA256SUMS

echo "Untracked files included: $FILE_COUNT"
echo "Archive: $OUT"
du -h "$OUT"
echo "Archive SHA-256:"
sha256sum "$OUT"
echo
echo "This script does not stage, commit, push, stash, switch branches, reset or merge."
echo "The archive is an untracked helper output. Inspect it for credentials/secrets before uploading; do not commit it."
