#!/usr/bin/env bash
# Capture a command or existing output file as a traceable research artifact.
# Writes raw stdout/stderr + metadata, and appends PENDING REVIEW entries.
# This script does not classify evidence, commit, or push.

set -uo pipefail

usage() {
  cat <<'USAGE'
Usage:
  scripts/capture-evidence.sh \
    --id EVIDENCE-ID \
    --project canton|ethereum|rayls|cross-comparison \
    --title "Short evidence title" \
    --claim "What this output may help establish" \
    [--source-url "https://..."]... \
    -- COMMAND [ARG ...]

  scripts/capture-evidence.sh \
    --id EVIDENCE-ID \
    --project canton|ethereum|rayls|cross-comparison \
    --title "Short evidence title" \
    --claim "What this file may help establish" \
    [--source-url "https://..."]... \
    --from-file PATH

Examples:
  scripts/capture-evidence.sh \
    --id ETH-RPC-001 \
    --project ethereum \
    --title "Read chain ID from RPC" \
    --claim "Check which chain the configured RPC endpoint reports" \
    --source-url "https://ethereum.org/en/developers/docs/" \
    -- cast chain-id --rpc-url "$RPC_URL"

  scripts/capture-evidence.sh \
    --id CAN-DOC-001 \
    --project canton \
    --title "Save inspected documentation output" \
    --claim "Capture the output used to inspect the participant visibility model" \
    --from-file /tmp/canton-doc-extract.txt

Notes:
  - Run this from inside the research Git repository.
  - Command stdout/stderr are stored separately without interpretation.
  - Every new record starts as PENDING REVIEW; a successful exit is not proof.
  - Inspect artifacts for credentials and secrets before committing.
  - This script writes files locally only. It does not git add, commit, or push.
USAGE
}

EVIDENCE_ID=""
PROJECT=""
TITLE=""
CLAIM=""
SOURCE_URLS=()
INPUT_FILE=""
COMMAND=()

while (($#)); do
  case "$1" in
    --id)          (($# >= 2)) || { usage >&2; exit 2; }; EVIDENCE_ID="$2"; shift 2 ;;
    --project)     (($# >= 2)) || { usage >&2; exit 2; }; PROJECT="$2"; shift 2 ;;
    --title)       (($# >= 2)) || { usage >&2; exit 2; }; TITLE="$2"; shift 2 ;;
    --claim)       (($# >= 2)) || { usage >&2; exit 2; }; CLAIM="$2"; shift 2 ;;
    --source-url)  (($# >= 2)) || { usage >&2; exit 2; }; SOURCE_URLS+=("$2"); shift 2 ;;
    --from-file)   (($# >= 2)) || { usage >&2; exit 2; }; INPUT_FILE="$2"; shift 2 ;;
    --)
      shift
      COMMAND=("$@")
      break
      ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown option: $1" >&2; usage >&2; exit 2 ;;
  esac
done

if [[ -z "$EVIDENCE_ID" || -z "$PROJECT" || -z "$TITLE" || -z "$CLAIM" ]]; then
  echo "Error: --id, --project, --title, and --claim are required." >&2
  usage >&2
  exit 2
fi

if [[ ! "$EVIDENCE_ID" =~ ^[A-Za-z0-9][A-Za-z0-9._-]*$ ]]; then
  echo "Error: evidence ID may contain only letters, numbers, dot, underscore, and hyphen." >&2
  exit 2
fi

if [[ -n "$INPUT_FILE" && ${#COMMAND[@]} -gt 0 ]]; then
  echo "Error: use either --from-file or a command after --, not both." >&2
  exit 2
fi

if [[ -z "$INPUT_FILE" && ${#COMMAND[@]} -eq 0 ]]; then
  echo "Error: provide a command after -- or use --from-file." >&2
  usage >&2
  exit 2
fi

if ! command -v python3 >/dev/null 2>&1; then
  echo "Error: python3 is required to write safe JSON and Markdown records." >&2
  exit 2
fi

ROOT="$(git rev-parse --show-toplevel 2>/dev/null)" || {
  echo "Error: run this script from inside the research Git repository." >&2
  exit 2
}
cd "$ROOT"

DATE_UTC="$(date -u +%F)"
START_UTC="$(date -u +%Y-%m-%dT%H:%M:%SZ)"
START_EPOCH="$(date -u +%s)"
REL_DIR="evidence/raw-data/${DATE_UTC}/${EVIDENCE_ID}"
OUT_DIR="${ROOT}/${REL_DIR}"

if [[ -e "$OUT_DIR" ]]; then
  echo "Error: ${REL_DIR} already exists. Use a new evidence ID; do not overwrite prior evidence." >&2
  exit 2
fi

mkdir -p "$OUT_DIR"
STDOUT_FILE="${OUT_DIR}/stdout.txt"
STDERR_FILE="${OUT_DIR}/stderr.txt"
META_FILE="${OUT_DIR}/metadata.json"

EXIT_CODE=0
CAPTURE_MODE="command"

if [[ -n "$INPUT_FILE" ]]; then
  if [[ ! -f "$INPUT_FILE" ]]; then
    echo "Error: input file not found: $INPUT_FILE" >&2
    rmdir "$OUT_DIR" 2>/dev/null || true
    exit 2
  fi
  cp -- "$INPUT_FILE" "$STDOUT_FILE"
  : > "$STDERR_FILE"
  CAPTURE_MODE="imported-file"
  COMMAND=("import-file" "$INPUT_FILE")
  EXIT_CODE=0
else
  set +e
  "${COMMAND[@]}" >"$STDOUT_FILE" 2>"$STDERR_FILE"
  EXIT_CODE=$?
  set -e
fi

END_EPOCH="$(date -u +%s)"
END_UTC="$(date -u +%Y-%m-%dT%H:%M:%SZ)"
DURATION_SECONDS=$((END_EPOCH - START_EPOCH))

if command -v sha256sum >/dev/null 2>&1; then
  STDOUT_SHA256="$(sha256sum "$STDOUT_FILE" | awk '{print $1}')"
  STDERR_SHA256="$(sha256sum "$STDERR_FILE" | awk '{print $1}')"
elif command -v shasum >/dev/null 2>&1; then
  STDOUT_SHA256="$(shasum -a 256 "$STDOUT_FILE" | awk '{print $1}')"
  STDERR_SHA256="$(shasum -a 256 "$STDERR_FILE" | awk '{print $1}')"
else
  STDOUT_SHA256="unavailable"
  STDERR_SHA256="unavailable"
fi

export EVIDENCE_ID PROJECT TITLE CLAIM CAPTURE_MODE EXIT_CODE START_UTC END_UTC
export DURATION_SECONDS STDOUT_SHA256 STDERR_SHA256 REL_DIR ROOT
SOURCE_URLS_TEXT=""
for url in "${SOURCE_URLS[@]-}"; do
  SOURCE_URLS_TEXT+="$url"$'\n'
done
export SOURCE_URLS_TEXT

python3 - "$META_FILE" "${COMMAND[@]}" <<'PY'
import json
import os
import pathlib
import sys

meta_path = pathlib.Path(sys.argv[1])
command = sys.argv[2:]
root = pathlib.Path(os.environ["ROOT"])
out_dir = root / os.environ["REL_DIR"]

sources_text = os.environ.get("SOURCE_URLS_TEXT", "")
sources = [line for line in sources_text.splitlines() if line.strip()]

def safe_command_args(args):
    safe = []
    redact_next = False
    endpoint_flags = {"--rpc-url", "--url", "--endpoint", "--api-url", "--websocket-url"}
    secret_flags = {"--api-key", "--apikey", "--token", "--password", "--secret",
                    "--private-key", "--authorization", "--auth", "--bearer", "--project-id"}
    for arg in args:
        low = arg.lower()
        if redact_next:
            # Keep the endpoint host for context, but never store path/query credentials.
            if "://" in arg:
                from urllib.parse import urlsplit
                try:
                    parsed = urlsplit(arg)
                    host = parsed.hostname or ""
                    if parsed.port:
                        host += f":{parsed.port}"
                    safe.append(f"{parsed.scheme}://{host}/[PATH-REDACTED]" if host else "[REDACTED]")
                except ValueError:
                    safe.append("[REDACTED]")
            else:
                safe.append("[REDACTED]")
            redact_next = False
            continue
        if low in endpoint_flags or low in secret_flags:
            safe.append(arg)
            redact_next = True
            continue
        matched = next((flag for flag in endpoint_flags | secret_flags if low.startswith(flag + "=")), None)
        if matched:
            safe.append(matched + "=[REDACTED]")
            continue
        # Redact URL path, query, and user info if a URL is passed positionally.
        if "://" in arg:
            from urllib.parse import urlsplit
            try:
                parsed = urlsplit(arg)
                host = parsed.hostname or ""
                if parsed.port:
                    host += f":{parsed.port}"
                safe.append(f"{parsed.scheme}://{host}/[PATH-REDACTED]" if host else "[REDACTED URL]")
            except ValueError:
                safe.append("[REDACTED URL]")
            continue
        safe.append(arg)
    return safe

safe_command = safe_command_args(command)

data = {
    "evidence_id": os.environ["EVIDENCE_ID"],
    "project": os.environ["PROJECT"],
    "title": os.environ["TITLE"],
    "claim_to_review": os.environ["CLAIM"],
    "review_status": "PENDING REVIEW",
    "capture_mode": os.environ["CAPTURE_MODE"],
    "command_argv": safe_command,
    "source_urls": sources,
    "started_at_utc": os.environ["START_UTC"],
    "ended_at_utc": os.environ["END_UTC"],
    "duration_seconds": int(os.environ["DURATION_SECONDS"]),
    "exit_code": int(os.environ["EXIT_CODE"]),
    "working_directory": str(root),
    "stdout_file": str(out_dir / "stdout.txt"),
    "stderr_file": str(out_dir / "stderr.txt"),
    "stdout_sha256": os.environ["STDOUT_SHA256"],
    "stderr_sha256": os.environ["STDERR_SHA256"],
    "stdout_bytes": (out_dir / "stdout.txt").stat().st_size,
    "stderr_bytes": (out_dir / "stderr.txt").stat().st_size,
}
meta_path.write_text(json.dumps(data, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
PY

python3 - "$ROOT" "$REL_DIR" "$META_FILE" <<'PY'
import json
import pathlib
import sys

root = pathlib.Path(sys.argv[1])
rel_dir = sys.argv[2]
meta_path = pathlib.Path(sys.argv[3])
data = json.loads(meta_path.read_text(encoding="utf-8"))

def clean(value):
    return str(value).replace("|", "\\|").replace("\r", " ").replace("\n", " ").strip()

def source_bullets(items):
    if not items:
        return "- No source URL supplied."
    return "\n".join(f"- {clean(url)}" for url in items)

evidence_id = clean(data["evidence_id"])
project = clean(data["project"])
title = clean(data["title"])
claim = clean(data["claim_to_review"])
date = clean(data["started_at_utc"])
status = "PENDING REVIEW"
raw_rel_dir = rel_dir.removeprefix("evidence/")
artifact = f"{raw_rel_dir}/stdout.txt"
stderr = f"{raw_rel_dir}/stderr.txt"
metadata = f"{raw_rel_dir}/metadata.json"
pending_artifact = f"../{rel_dir}/stdout.txt"
pending_metadata = f"../{rel_dir}/metadata.json"
command = " ".join(data["command_argv"]) or "(not recorded)"

register = root / "evidence" / "EVIDENCE_REGISTER.md"
register_entry = f"""

### {evidence_id} — {title}

- **Project:** {project}
- **Claim to review:** {claim}
- **Status:** {status}
- **Captured (UTC):** {date}
- **Exit code:** {data['exit_code']}
- **Command:** `{clean(command)}`
- **Source URL(s):**
{source_bullets(data['source_urls'])}
- **Artifacts:** [stdout.txt]({artifact}), [stderr.txt]({stderr}), [metadata.json]({metadata})
- **SHA-256 (stdout):** `{data['stdout_sha256']}`
- **SHA-256 (stderr):** `{data['stderr_sha256']}`

> Automated capture only. This record is not a verified finding. Inspect the artifacts and assess what they actually establish.
"""

pending = root / "analysis" / "PENDING_FINDINGS.md"
pending_entry = f"""

### {evidence_id} — {title}

- **Project:** {project}
- **Proposed claim (unverified):** {claim}
- **Review status:** {status}
- **Captured (UTC):** {date}
- **Evidence:** [stdout.txt]({pending_artifact}) · [metadata.json]({pending_metadata})
- **Source URL(s):**
{source_bullets(data['source_urls'])}

Review the raw output before interpreting or promoting this item. Command exit code: {data['exit_code']}.
"""

def insert_before_end_marker(path, marker, entry, placeholder):
    text = path.read_text(encoding="utf-8")
    if marker not in text:
        raise SystemExit(f"Required insertion marker missing from {path}")
    text = text.replace(placeholder, "", 1)
    text = text.replace(marker, entry + "\n" + marker, 1)
    path.write_text(text, encoding="utf-8")

insert_before_end_marker(
    register,
    "<!-- AUTO-EVIDENCE-REGISTER:END -->",
    register_entry,
    "_No captured evidence yet.\n",
)
insert_before_end_marker(
    pending,
    "<!-- AUTO-PENDING-FINDINGS:END -->",
    pending_entry,
    "_No pending findings yet.\n",
)
PY

echo "Evidence captured: ${EVIDENCE_ID}"
echo "Artifacts: ${REL_DIR}/"
echo "Status: PENDING REVIEW"
echo "Command exit code: ${EXIT_CODE}"
echo "No Git commit or push was performed."

exit "$EXIT_CODE"
