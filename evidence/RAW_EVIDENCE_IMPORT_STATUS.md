# Raw evidence import status

**Checked:** 13 December 2026  
**Transfer archive:** research-workspace-transfer-2026-12-12.tar.gz  
**Archive SHA-256:** dcbfe87eefd5b636aec7c56a41c4e70cacceefed6d1bf4d47b7af0377bbf680e  
**Disposition:** validation complete; import payload prepared; Git commit still pending.

## Result

The archive contains 11 evidence directories and 28 original evidence files. All 28 files match the archive's LOCAL_SHA256SUMS manifest. All eight capture metadata files parse; each evidence ID matches its directory; all eight metadata stdout/stderr hashes match the corresponding bytes; all eight captures have exit code 0 and empty stderr. The three standalone SG artifacts also match their manifest hashes.

A preliminary credential-pattern review cleared 10 complete directories for inclusion in the prepared payload. ETH-JPMD-001 is partial: metadata.json and empty stderr.txt are included, but the original stdout.txt is withheld pending classification of two client-side key-like configuration fields.

The payload contains 27 of the 28 original evidence files. The original ETH-JPMD-001 stdout remains unchanged in the supplied transfer archive and is not included in the payload.

## Directory disposition

| Date | Evidence ID | Payload disposition |
|---|---|---|
| 2026-12-11 | CAN-DISH-ICMA-001 | Included unchanged: source.pdf, stdout, stderr, metadata |
| 2026-12-11 | CAN-DISH-PR-001 | Included unchanged: stdout, stderr, metadata |
| 2026-12-11 | CAN-USDCX-TERMS-001 | Included unchanged: stdout, stderr, metadata |
| 2026-12-11 | CROSS-DTCC-TOKENIZATION-001 | Included unchanged: stdout, stderr, metadata |
| 2026-12-11 | CROSS-ECB-PONTES-001 | Included unchanged: stdout, stderr, metadata |
| 2026-12-11 | ETH-JPMD-001 | Partial: metadata and empty stderr included; original stdout withheld |
| 2026-12-11 | ETH-NRWBANK-PONTES-001 | Included unchanged: stdout, stderr, metadata |
| 2026-12-11 | ETH-USDC-TERMS-001 | Included unchanged: stdout, stderr, metadata |
| 2026-12-12 | CAN-SG-CANTONNEWS-001 | Included unchanged: source.html |
| 2026-12-12 | CAN-SG-CIP-0115-001 | Included unchanged: source.md |
| 2026-12-12 | CAN-SG-INDEXED-PDF-001 | Included unchanged: observations.md |

## Sensitivity review hold — ETH-JPMD-001

The captured ETH-JPMD-001/stdout.txt contains two client-side key-like field names: searchApiKey and window.BOOMR_API_key. This review has not established whether their values are intentionally public browser configuration or restricted credentials. Their values are not reproduced.

- Keep the original stdout bytes in the protected transfer archive; do not redact or overwrite the preserved original.
- Do not commit the raw stdout until the source owner or a competent security review classifies the fields.
- The presence of key-like field names does not by itself prove compromise or credential exposure.

## Other screening observations

- CAN-USDCX-TERMS-001 contains a front-end localization/form-label property for “Password” and password-format guidance, not an entered password or credential.
- A broad URL detector produced a false positive in the DTCC HTML capture due to escaped JSON-LD text; inspection did not identify actual URL user-info credentials.
- The focused scan found no PEM private-key blocks, GitHub personal access token patterns, AWS access-key IDs, Google API-key shapes, OpenAI/Stripe/Slack token shapes, JWTs, bearer authorization strings, or HTTP basic-auth user-info in the other records.

This is a focused pattern-based sensitivity screen, not a formal security audit. A clean scan does not prove every possible secret is absent.

## Integrity interpretation

SHA-256 matches establish byte integrity against the supplied manifest. They do not prove the truth of a source claim, transaction execution, or production deployment behavior. Raw evidence included in the payload is copied byte-for-byte; no original source file was rewritten, truncated, or redacted.

The import payload has been prepared and independently checksum-verified after extraction, but its raw files are not yet committed to this branch. See the import instructions and security review included in the payload.
