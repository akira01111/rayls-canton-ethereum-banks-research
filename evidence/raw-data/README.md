# Raw Evidence

This directory stores unmodified outputs captured by `scripts/capture-evidence.sh`.

## Layout

Each capture is stored as:

```text
raw-data/
└── YYYY-MM-DD/
    └── EVIDENCE-ID/
        ├── stdout.txt
        ├── stderr.txt
        └── metadata.json
```

- `stdout.txt`: command output or imported result file.
- `stderr.txt`: command errors and diagnostic output.
- `metadata.json`: command arguments, claim description, source URLs, UTC timestamps, exit status, working directory, and SHA-256 digest.

## Handling

Raw artifacts are preserved for traceability. Analysis and conclusions belong in `analysis/`, not in these files.

Before committing an artifact, inspect it for API tokens, private keys, seed phrases, credentials, personal data, and sensitive endpoint details. Do not store secrets in this repository. A raw artifact containing secrets must not be committed; remove the secret from the local copy and rerun the capture safely rather than editing evidence silently.
