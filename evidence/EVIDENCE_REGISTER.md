# Evidence Register

**Checkpoint:** 12 December 2026. This index distinguishes artifacts from findings. A successful fetch or hash check does not establish that the underlying source claim is true.

## Handling rules

1. Preserve original captures without editing them.
2. Record method, environment, UTC date, source locator, exit status and SHA-256.
3. Inspect files for secrets and personal information before committing.
4. A file hash proves byte integrity only.
5. Historical local artifacts are not described as remotely archived unless their bytes exist in this repository branch.
6. Do not overwrite earlier captures. Use a new evidence ID for repeat checks.

## Evidence index

| Evidence ID | Subject | Artifact path reported by Codespaces checkpoint | SHA-256 as recorded | Remote status |
|---|---|---|---|---|
| CAN-DISH-ICMA-001 | ICMA DLT and repo, Annex IV | evidence/raw-data/2026-12-11/CAN-DISH-ICMA-001/source.pdf | PDF: 657211ddcafd50e9032ac5272bdbdb1c + eed465713f1975230ca64b6209e74909. Capture stdout: 1672cc77f6df143029081b18419806b2 + e75c9bf0d342afd6388702242ca4778d | Codespaces reported hash match. Original bytes are not in the remote base branch; migration remains open. |
| CAN-DISH-PR-001 | Canton / Digital Asset DiSH press release | evidence/raw-data/2026-12-11/CAN-DISH-PR-001/stdout.txt | 8271f404a913ff4c3061c0c43ef84a03 + e4264aab6c9b98fa62e78241597c838e | Local hash match reported; bytes not yet mirrored remotely. |
| ETH-JPMD-001 | J.P. Morgan JPMD announcement | evidence/raw-data/2026-12-11/ETH-JPMD-001/stdout.txt | 91c7897a4a8bfb4d0a16e15dcef6092c + 0b48f026761de00f44579ace8d71563e | Local hash match reported; bytes not yet mirrored remotely. |
| ETH-USDC-TERMS-001 | Circle USDC Terms | evidence/raw-data/2026-12-11/ETH-USDC-TERMS-001/stdout.txt | 8d4b0e9c26913728974c47098a29521d + 303f0966d72fa60e03a0883bdc12caab | Local hash match reported; bytes not yet mirrored remotely. |
| CAN-USDCX-TERMS-001 | Circle xReserve Developer Terms | evidence/raw-data/2026-12-11/CAN-USDCX-TERMS-001/stdout.txt | 51714a3600ba5d98e1fb5dba023519bf + 88bd9272a8c8adcbf0ab4c62dd91e27a | Local hash match reported; bytes not yet mirrored remotely. |
| ETH-NRWBANK-PONTES-001 | NRW.BANK / DZ BANK transaction announcement | evidence/raw-data/2026-12-11/ETH-NRWBANK-PONTES-001/stdout.txt | 4adb6c9c2582aa278ee371658221327d + 14085b82020ca03746c27508cc035c99 | Local hash match reported; bytes not yet mirrored remotely. |
| CROSS-ECB-PONTES-001 | ECB Pontes announcement | evidence/raw-data/2026-12-11/CROSS-ECB-PONTES-001/stdout.txt | 1db04eb592ebb2a373fa6479173db7c9 + ccccc5d1e9801269152d96745062ea08 | Local hash match reported; bytes not yet mirrored remotely. |
| CROSS-DTCC-TOKENIZATION-001 | DTCC Tokenization Service documentation | evidence/raw-data/2026-12-11/CROSS-DTCC-TOKENIZATION-001/stdout.txt | 187113b820df7a5badafcb4ba60ceb90 + 620bc38a026943502c28d0c7833d47d4 | Local hash match reported; bytes not yet mirrored remotely. |
| CAN-SG-CIP-0115-001 | Approved Canton Improvement Proposal | evidence/raw-data/2026-12-12/CAN-SG-CIP-0115-001/source.md | 50148356950e5d94f0e532f197b6ce2b + 5d2afd62af545056be910948e9200436 | Local hash match reported; bytes not yet mirrored remotely. |
| CAN-SG-CANTONNEWS-001 | Secondary report on SG collateral milestone | evidence/raw-data/2026-12-12/CAN-SG-CANTONNEWS-001/source.html | 4719874d99eae9b336a1e5650467050a + 7fed4f3b0c82c150cab7e257be758eff | Local hash match reported; bytes not yet mirrored. Exact source URL must be restored. |
| CAN-SG-INDEXED-PDF-001 | Observation note from indexed official SG PDF text | evidence/raw-data/2026-12-12/CAN-SG-INDEXED-PDF-001/observations.md | fb6b6baffe0cdee11159e6bfd1c48783 + 1207346cf9140527c82e1006e0d0c428 | Local hash match reported; bytes not yet mirrored. This is not the original SG PDF or a verbatim full transcript. |
| CAN-SG-TOKENOMICS-OUTCOME-001 | 9 Dec 2026 Tokenomics Outcomes indexed excerpt | evidence/raw-data/2026-12-12/CAN-SG-TOKENOMICS-OUTCOME-001/observations.md | Recompute from the committed observation file | Observation note is included in this repair branch. It is not the full mailing-list message or transaction artifact. |

## Integrity note

At the 12 December local checkpoint, the user reported all eight 11 December stdout files matched their expected SHA-256 values; all eight metadata JSON files parsed; all eight stderr files were empty; and the original ICMA PDF hash matched. Three SG-specific files dated 12 December also had recorded SHA-256 values. These checks describe the local working copy at that time, not the remote repository. They verify integrity, not truth of the source claims.

The historical evidence files above were not present in the remote base tree when this repair branch was created. Their hashes are transcribed from the project handover and have not been recomputed from the actual raw bytes in this environment. Import exact original files from Codespaces and rerun hash checks before treating them as remotely archived.

## Evidence entry template

- **Evidence ID:**
- **Related finding / question:**
- **Source ID(s):**
- **Source URL / locator:**
- **Method and environment:**
- **Observed result:**
- **Classification:**
- **Limitations:**
- **Artifact path:**
- **SHA-256:**
- **Checked by / date (UTC):**
