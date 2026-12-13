# Raw evidence sensitivity review — 13 December 2026

**Repository:** `akira01111/rayls-canton-ethereum-banks-research`
**Target branch:** `research/structured-findings-2026-12-13`
**Input archive SHA-256:** `dcbfe87eefd5b636aec7c56a41c4e70cacceefed6d1bf4d47b7af0377bbf680e`
**Scope:** 11 Workflow 1–2 evidence directories (28 original evidence files)
**Review type:** integrity and focused credential-pattern screening; not a formal security audit.

## 1. Integrity checks

- Transfer archive SHA-256 matched the handover record.
- All 28 original evidence files matched `LOCAL_SHA256SUMS` (28/28).
- All eight `metadata.json` files parsed; each `evidence_id` matched its directory name.
- All eight metadata `stdout_sha256` and `stderr_sha256` values matched the actual bytes (16/16).
- All eight capture exit codes were 0; all eight stderr files were empty.
- The three standalone SG files matched their manifest hashes (3/3).
- `CAN-DISH-ICMA-001/source.pdf` was retained unchanged in the payload; SHA-256: `657211ddcafd50e9032ac5272bdbdb1ceed465713f1975230ca64b6209e74909`.

## 2. Sensitivity findings

### ETH-JPMD-001 — HOLD

The original `stdout.txt` includes two client-side key-like fields named `searchApiKey` and `window.BOOMR_API_key`. This review did not establish whether they are intentionally public browser configuration or restricted credentials. Their values are not reproduced here.

**Disposition:** exclude the entire original `stdout.txt` from the import payload. Preserve the original bytes in the supplied transfer archive, unchanged. The payload carries only the record's `metadata.json` and empty `stderr.txt`; the registered original stdout SHA-256 remains `91c7897a4a8bfb4d0a16e15dcef6092c0b48f026761de00f44579ace8d71563e`. Do not publish the stdout until classification is obtained from the source owner or a competent security review.

This is a precautionary hold. The presence of these field names does not itself prove compromise or that the values are secret.

### CAN-USDCX-TERMS-001 — CLEARED FOR THIS SCREEN

A keyword scan matched a `password` property. Context shows a front-end localization/form-label object with the user-facing label “Password” and minimum-password requirements. It is not an entered password or credential. The source file is included byte-for-byte; the apparent match is a false positive.

### CROSS-DTCC-TOKENIZATION-001 — CLEARED FOR THIS SCREEN

A broad URL parser pattern matched escaped JSON-LD fragments around `SearchAction` and breadcrumb `@id` values. Inspecting the matched context showed parser-boundary false positives, not a URL with username/password user-info. The source file is included byte-for-byte.

### Other records — NO HIGH-CONFIDENCE PATTERN FOUND

The focused scan found no PEM private-key blocks, GitHub personal access token patterns, AWS access-key IDs, Google API-key shapes, OpenAI/Stripe/Slack token shapes, JWTs, bearer authorization strings, or HTTP basic-auth user-info in the other captured records.

## 3. Import disposition

- **10 complete directories:** included unchanged in the prepared import payload.
- **1 partial directory (`ETH-JPMD-001`):** metadata and empty stderr included; stdout withheld.
- **27/28 original evidence files:** present in the payload.
- **0 raw evidence files:** edited, truncated, or redacted.
- **0 findings:** upgraded based on this integrity/security review.

## 4. Limits

The scan is pattern-based and contextual. It cannot prove the absence of every credential, secret, personal-data field, or proprietary configuration. It does not validate the source claims or demonstrate that the source websites intended the captured configuration to be public. The JPMD hold remains open.
