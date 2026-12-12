# Evidence Register

**Checkpoint:** 12 December 2026. This index separates source captures, historic RPC snapshots and capture-tool tests. Original evidence files listed as local are not claimed to be present in this remote branch.

## Handling rules
- Preserve original captures; do not edit them to improve readability.
- Record method, environment, UTC timestamp, exit status, source locator and SHA-256.
- Inspect for secrets, credentials, keys and personal data before committing.
- A matching hash proves file integrity, not factual truth.
- Keep generated PENDING REVIEW records intact. Adjudication belongs in FINDINGS_LOG.md.
- Create a new evidence ID for any repeat capture.

## Evidence index

| Evidence ID | Artifacts in the local Codespaces checkpoint | Recorded SHA-256 (stdout or source file) | Status / purpose |
|---|---|---|---|
| ETH-RPC-LEGACY-001 | `evidence/raw-data/2026-12-09/ETH-RPC-LEGACY-001/stdout.txt`, `stderr.txt`, `metadata.json` | stdout `e1147695e18221f9a48e23a9dd8d1b4b711ec884c19fd08a7a1ef16c5d702522`; stderr empty-file hash `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` | Legacy RPC snapshot; PENDING REVIEW. Historical values, not current network state. |
| RAYLS-PUBLIC-RPC-LEGACY-001 | `evidence/raw-data/2026-12-09/RAYLS-PUBLIC-RPC-LEGACY-001/stdout.txt`, `stderr.txt`, `metadata.json` | stdout `7cb738a4e1c8ccb511a73a223329a3ea9712cfa0ab37a4612da01bc904f4548a`; stderr empty-file hash as above | Legacy Rayls Public Mainnet/Testnet snapshots; PENDING REVIEW. Historical values only. |
| SCRIPT-SMOKE-001 | `evidence/raw-data/2026-12-09/SCRIPT-SMOKE-001/stdout.txt`, `stderr.txt`, `metadata.json` | Exact hashes to recompute after transfer | Capture-helper smoke test; tooling validation only, not protocol evidence. |
| SCRIPT-SMOKE-002 | `evidence/raw-data/2026-12-09/SCRIPT-SMOKE-002/stdout.txt`, `stderr.txt`, `metadata.json` | Exact hashes to recompute after transfer | Capture-helper smoke test; tooling validation only, not protocol evidence. |
| CAN-DISH-ICMA-001 | `evidence/raw-data/2026-12-11/CAN-DISH-ICMA-001/source.pdf`, `stdout.txt`, `stderr.txt`, `metadata.json` | PDF `657211ddcafd50e9032ac5272bdbdb1ceed465713f1975230ca64b6209e74909`; stdout `1672cc77f6df143029081b18419806b2e75c9bf0d342afd6388702242ca4778d` | Local hash match reported. Supports FND-CAN-DISH-002, scoped to ICMA report contents. |
| CAN-DISH-PR-001 | `evidence/raw-data/2026-12-11/CAN-DISH-PR-001/stdout.txt`, `stderr.txt`, `metadata.json` | `8271f404a913ff4c3061c0c43ef84a03e4264aab6c9b98fa62e78241597c838e` | Local hash match reported. Supports FND-CAN-DISH-001 as official announcement only. |
| ETH-JPMD-001 | `evidence/raw-data/2026-12-11/ETH-JPMD-001/stdout.txt`, `stderr.txt`, `metadata.json` | `91c7897a4a8bfb4d0a16e15dcef6092c0b48f026761de00f44579ace8d71563e` | Local hash match reported. Supports FND-ETH-JPMD-001 as issuer announcement only. |
| ETH-USDC-TERMS-001 | `evidence/raw-data/2026-12-11/ETH-USDC-TERMS-001/stdout.txt`, `stderr.txt`, `metadata.json` | `8d4b0e9c26913728974c47098a29521d303f0966d72fa60e03a0883bdc12caab` | Local hash match reported. Supports FND-ETH-USDC-001, limited to outside-EEA terms. |
| CAN-USDCX-TERMS-001 | `evidence/raw-data/2026-12-11/CAN-USDCX-TERMS-001/stdout.txt`, `stderr.txt`, `metadata.json` | `51714a3600ba5d98e1fb5dba023519bf88bd9272a8c8adcbf0ab4c62dd91e27a` | Local hash match reported. Supports FND-CAN-USDCX-001 as general xReserve terms; Canton-specific holder rights remain unverified. |
| ETH-NRWBANK-PONTES-001 | `evidence/raw-data/2026-12-11/ETH-NRWBANK-PONTES-001/stdout.txt`, `stderr.txt`, `metadata.json` | `4adb6c9c2582aa278ee371658221327d14085b82020ca03746c27508cc035c99` | Local hash match reported. Supports FND-ETH-NRWBANK-001 as official announcement, not independent settlement proof. |
| CROSS-ECB-PONTES-001 | `evidence/raw-data/2026-12-11/CROSS-ECB-PONTES-001/stdout.txt`, `stderr.txt`, `metadata.json` | `1db04eb592ebb2a373fa6479173db7c9ccccc5d1e9801269152d96745062ea08` | Local hash match reported. Supports FND-CROSS-ECB-PONTES-001 as official system description. |
| CROSS-DTCC-TOKENIZATION-001 | `evidence/raw-data/2026-12-11/CROSS-DTCC-TOKENIZATION-001/stdout.txt`, `stderr.txt`, `metadata.json` | `187113b820df7a5badafcb4ba60ceb90620bc38a026943502c28d0c7833d47d4` | Local hash match reported. Supports FND-CROSS-DTCC-TOKENIZATION-001 as product documentation only. |
| CAN-SG-CIP-0115-001 | `evidence/raw-data/2026-12-12/CAN-SG-CIP-0115-001/source.md` | `50148356950e5d94f0e532f197b6ce2b5d2afd62af545056be910948e9200436` | Local hash match reported. Supports FND-CAN-SG-CIP-0115-001 on proposal criteria only. |
| CAN-SG-CANTONNEWS-001 | `evidence/raw-data/2026-12-12/CAN-SG-CANTONNEWS-001/source.html` | `4719874d99eae9b336a1e5650467050a7fed4f3b0c82c150cab7e257be758eff` | Local hash match reported. Context for duplicate question; exact URL must be restored before citation. |
| CAN-SG-INDEXED-PDF-001 | `evidence/raw-data/2026-12-12/CAN-SG-INDEXED-PDF-001/observations.md` | `fb6b6baffe0cdee11159e6bfd1c487831207346cf9140527c82e1006e0d0c428` | Local hash match reported. Observation note of indexed SG PDF text, not the original PDF or independent transaction proof. |
| CAN-SG-TOKENOMICS-OUTCOME-001 | `evidence/raw-data/2026-12-12/CAN-SG-TOKENOMICS-OUTCOME-001/observations.md` | Recompute from the observation file in this branch | Indexed Tokenomics Outcomes excerpt; supports an official notice finding only, not an independently inspected transaction. |

## Integrity and transfer status

The Codespaces checkpoint reported:
- Eight Workflow 1–2 source-capture stdout hashes matched metadata.
- Eight metadata JSON files parsed and eight stderr files were empty.
- The original ICMA PDF hash matched.
- Three SG-specific files dated 12 Dec had the hashes shown above.
- Two legacy RPC captures and two capture-helper smoke-test records existed in the 9 Dec capture set.

The historical raw bytes were not available to this repair environment. Their paths and hashes above are transcribed from the local Evidence Register / terminal output and have not been recomputed here. Import exact files from Codespaces and recompute the hashes after transfer. The smoke tests validate capture tooling only. The Tokenomics excerpt note was created directly in this repair branch, but the full original mailing-list message was not archived.

## Evidence entry template

- **Evidence ID:**
- **Related finding / question:**
- **Source ID(s):**
- **Source URL / technical locator:**
- **Method and environment:**
- **Observed result:**
- **Classification:**
- **Limitations:**
- **Artifact path:**
- **SHA-256:**
- **Checked by / date (UTC):**
