#!/usr/bin/env bash
set -euo pipefail

ROOT="$(git rev-parse --show-toplevel)"
cd "$ROOT"

DIRS=(
  "evidence/raw-data/2026-12-09"
  "evidence/raw-data/2026-12-11"
  "evidence/raw-data/2026-12-12"
)

for dir in "${DIRS[@]}"; do
  if [[ ! -d "$dir" ]]; then
    echo "Missing expected evidence directory: $dir" >&2
    exit 1
  fi
done

OUT="$ROOT/evidence-transfer-2026-12-12.tar.gz"
MANIFEST="$ROOT/evidence-transfer-2026-12-12.SHA256SUMS"

# Hash every original evidence file before packaging. The manifest is kept
# outside evidence/raw-data so this script never edits or rewrites raw captures.
: > "$MANIFEST"
while IFS= read -r -d '' file; do
  sha256sum "$file" >> "$MANIFEST"
done < <(find "${DIRS[@]}" -type f -print0 | sort -z)

FILE_COUNT="$(find "${DIRS[@]}" -type f | wc -l | tr -d ' ')"
if [[ "$FILE_COUNT" -eq 0 ]]; then
  echo "No evidence files found; refusing to create an empty package." >&2
  exit 1
fi

tar -czf "$OUT" -C "$ROOT" "${DIRS[@]}" "$(basename "$MANIFEST")"

echo "Evidence files packaged: $FILE_COUNT"
echo "Archive: $OUT"
du -h "$OUT"
echo "Archive SHA-256:"
sha256sum "$OUT"
echo
echo "The archive and manifest are untracked helper outputs. Do not git add or commit them."
echo "Inspect for credentials/secrets before uploading the archive to the research review."
