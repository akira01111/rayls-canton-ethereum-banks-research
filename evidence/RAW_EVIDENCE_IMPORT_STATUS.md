# Raw evidence import status

**Checked:** 13 December 2026  
**Transfer archive:** research-workspace-transfer-2026-12-12.tar.gz  
**Archive SHA-256:** dcbfe87eefd5b636aec7c56a41c4e70cacceefed6d1bf4d47b7af0377bbf680e

## Status

The supplied transfer archive was extracted and reviewed. The 11 Workflow 1–2 capture directories listed below were present. The archive manifest checks passed for the listed files; eight metadata JSON files parsed, all 16 stdout/stderr hashes recorded in those metadata files matched, and the three separate SG source artifacts matched their recorded checksums.

**Important:** The 11 raw evidence directories are still outside this Git branch. This file records their recovery and integrity-check status; it does not claim that the original raw files have been committed here. The archive includes large HTML captures and a 1.78 MB ICMA PDF, so no raw artifact has been rewritten, truncated, or silently replaced to fit this documentation update.

## Validated transfer-archive directories

| Date | Evidence ID | Artifact set | Current Git branch status |
|---|---|---|---|
| 2026-12-11 | CAN-DISH-ICMA-001 | source.pdf, stdout, stderr, metadata | In transfer archive; not imported into branch |
| 2026-12-11 | CAN-DISH-PR-001 | stdout, stderr, metadata | In transfer archive; not imported into branch |
| 2026-12-11 | CAN-USDCX-TERMS-001 | stdout, stderr, metadata | In transfer archive; not imported into branch |
| 2026-12-11 | CROSS-DTCC-TOKENIZATION-001 | stdout, stderr, metadata | In transfer archive; not imported into branch |
| 2026-12-11 | CROSS-ECB-PONTES-001 | stdout, stderr, metadata | In transfer archive; not imported into branch |
| 2026-12-11 | ETH-JPMD-001 | stdout, stderr, metadata | In transfer archive; not imported into branch |
| 2026-12-11 | ETH-NRWBANK-PONTES-001 | stdout, stderr, metadata | In transfer archive; not imported into branch |
| 2026-12-11 | ETH-USDC-TERMS-001 | stdout, stderr, metadata | In transfer archive; not imported into branch |
| 2026-12-12 | CAN-SG-CANTONNEWS-001 | source.html | In transfer archive; not imported into branch |
| 2026-12-12 | CAN-SG-CIP-0115-001 | source.md | In transfer archive; not imported into branch |
| 2026-12-12 | CAN-SG-INDEXED-PDF-001 | observations.md | In transfer archive; not imported into branch |

## Related evidence already in the branch

- W3-PRIMARY-DOCS-001 — curated Workflow 3 documentation-review note at evidence/raw-data/2026-12-12/W3-PRIMARY-DOCS-001/observations.md. SHA-256: cac5f0132a59868c4529eeba2c6a891db2cbcd07.
- The four 9 December auxiliary records (two historical RPC snapshots and two tooling smoke tests) remain separately indexed. They are not institutional-workflow findings.

## Integrity interpretation

A matching SHA-256 establishes that checked bytes match the recorded digest. It does not prove that a source statement is true, that a transaction occurred, or that a production deployment behaves as described.

Do not use a transfer-archive path as though it were a GitHub repository path. Import the original bytes in a separately validated change when raw-artifact transport is available.


## Sensitivity review hold — ETH-JPMD-001

The captured `ETH-JPMD-001/stdout.txt` contains two client-side key-like configuration fields named `searchApiKey` and `window.BOOMR_API_key`. The review has **not** established whether these values are intentionally public website configuration or restricted credentials. Their values are deliberately not reproduced in this repository.

- Keep the original bytes in the protected transfer archive; do not redact or overwrite the preserved original.
- Do not commit the raw `stdout.txt` until the fields are classified by the source owner or a security review establishes that publication is safe.
- The existence of a key-like field does not by itself prove compromise or credential exposure.
- Other evidence records must still be reviewed for personal data, credentials, or sensitive configuration before import.

## ECB Pontes roadmap note

`CROSS-ECB-PONTES-ROADMAP-001` is a curated text-review note for the ECB presentation dated 8 Dec 2026. It is in the review branch, but the original PDF bytes are not archived and the attempted PDF page screenshot could not be retrieved. The note verifies presentation contents only.
