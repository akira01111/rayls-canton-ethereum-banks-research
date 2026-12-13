# Raw evidence import status

**Checked:** 13 December 2026
**Transfer archive:** `research-workspace-transfer-2026-12-12.tar.gz`
**Archive SHA-256:** `dcbfe87eefd5b636aec7c56a41c4e70cacceefed6d1bf4d47b7af0377bbf680e`
**Disposition:** Workflow 1–2 import committed to `research/structured-findings-2026-12-13` in commit `e41d64c3602394f7bca1854ea153c09cf4a062cd`; the separate NRW.BANK ONCHAIN-002–007 import is committed in commit `54820fe` (145 files across six folders).

## Result

The archive contains **11 evidence directories and 28 original evidence files**. All 28 files match the archive's `LOCAL_SHA256SUMS` manifest. The eight capture metadata files parse successfully; all eight evidence IDs match their directory names; all eight recorded stdout and stderr hashes match the actual bytes; all eight captures have exit code 0 and empty stderr. The three standalone SG artifacts also match their manifest hashes.

A preliminary credential-pattern review cleared **10 complete directories** for inclusion in the prepared import payload. `ETH-JPMD-001` is partial: its `metadata.json` and empty `stderr.txt` are included, but its original `stdout.txt` is withheld pending classification of two client-side key-like configuration fields. No value is reproduced or altered.

The payload therefore contains **27 of the 28 original evidence files**. The original `ETH-JPMD-001/stdout.txt` remains preserved unchanged in the source transfer archive and is not included in this payload.

## Directory disposition

| Date | Evidence ID | Payload disposition |
|---|---|---|
| 2026-12-11 | `CAN-DISH-ICMA-001` | Included unchanged: source.pdf, stdout, stderr, metadata |
| 2026-12-11 | `CAN-DISH-PR-001` | Included unchanged: stdout, stderr, metadata |
| 2026-12-11 | `CAN-USDCX-TERMS-001` | Included unchanged: stdout, stderr, metadata |
| 2026-12-11 | `CROSS-DTCC-TOKENIZATION-001` | Included unchanged: stdout, stderr, metadata |
| 2026-12-11 | `CROSS-ECB-PONTES-001` | Included unchanged: stdout, stderr, metadata |
| 2026-12-11 | `ETH-JPMD-001` | Partial: metadata and empty stderr included; original stdout withheld |
| 2026-12-11 | `ETH-NRWBANK-PONTES-001` | Included unchanged: stdout, stderr, metadata |
| 2026-12-11 | `ETH-USDC-TERMS-001` | Included unchanged: stdout, stderr, metadata |
| 2026-12-12 | `CAN-SG-CANTONNEWS-001` | Included unchanged: source.html |
| 2026-12-12 | `CAN-SG-CIP-0115-001` | Included unchanged: source.md |
| 2026-12-12 | `CAN-SG-INDEXED-PDF-001` | Included unchanged: observations.md |

## Sensitivity review summary

- `ETH-JPMD-001/stdout.txt` contains two client-side key-like field names: `searchApiKey` and `window.BOOMR_API_key`. This review did not establish whether the values are intended public browser configuration or restricted credentials. Keep the full original stdout out of Git until the source owner or a competent security review confirms its publication status.
- `CAN-USDCX-TERMS-001/stdout.txt` contains a `password` property in a front-end localization/form-label object. The surrounding text is a user-facing “Password” label and password-format guidance, not an actual credential value. The original file is retained unchanged.
- A generic URL credential detector produced a false positive in the DTCC HTML capture because of escaped JSON-LD text. Inspection did not identify a URL containing actual user-info credentials.
- The focused scan found no PEM private-key blocks, GitHub personal access token patterns, AWS access-key IDs, Google API-key shapes, OpenAI/Stripe/Slack token shapes, JWTs, bearer authorization strings, or HTTP basic-auth user-info in the other records.

This is a focused repository-sensitivity screen, not a formal penetration test, source-owner attestation, or exhaustive security audit. Do not interpret a clean pattern scan as proof that every possible secret is absent.

## Separate NRW.BANK ONCHAIN capture status — 13 December 2026

Six additional researcher-generated capture directories (`ETH-NRWBANK-ONCHAIN-002` through `ETH-NRWBANK-ONCHAIN-007`) were copied unchanged into the integration worktree and committed to this branch in commit `54820fe`. The commit contains 145 files: ONCHAIN-002 (6), ONCHAIN-003 (46), ONCHAIN-004 (26), ONCHAIN-005 (8), ONCHAIN-006 (8), and ONCHAIN-007 (51). All six per-folder `SHA256SUMS.txt` checks passed in the Codespaces integration worktree before commit. The remote Git tree was subsequently inspected and confirmed all 145 blobs across the six expected folders; a fresh-checkout checksum rerun is still recommended before publication. ONCHAIN-005 is a failed/partial `web3_sha3` attempt and must remain labelled as such.

## Integrity interpretation

SHA-256 matches establish byte integrity against the supplied manifest. They do not prove the truth of a source claim, execution of a transaction, or production deployment behavior. Raw records in the payload are copied byte-for-byte; no stdout/source file was rewritten, truncated, or redacted.

The Workflow 1–2 payload described above is already committed to `research/structured-findings-2026-12-13` in commit `e41d64c3602394f7bca1854ea153c09cf4a062cd`. The original `ETH-JPMD-001/stdout.txt` remains withheld. The separate ONCHAIN-002–007 folders are committed in `54820fe`; their manifests passed before commit and their presence was verified in the remote Git tree. Re-run the manifests from a fresh branch checkout before publication or independent re-performance.
