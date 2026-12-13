# Evidence Register

**Checkpoint:** 13 December 2026. This index separates source captures, legacy RPC snapshots and capture-tool tests. The four 9 Dec RPC/tooling artifact sets below are committed in the parent PR branch and retained in this review branch. The supplied archive's eight Workflow 1–2 captures and three SG evidence artifacts were hash-checked; a 27-file payload contains 10 complete directories and a partial ETH-JPMD record (metadata and empty stderr only). Original JPMD stdout remains withheld pending sensitivity classification. Six NRW.BANK ONCHAIN capture records (002–007) and their raw request/response artifacts are now committed in this branch in commit `54820fe` (145 files total across the six folders; remote tree verified). The six per-folder SHA-256 manifests passed in the Codespaces integration worktree before commit. The capture summaries are not substitutes for archived raw requests/responses. See RAW_EVIDENCE_IMPORT_STATUS.md.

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
| ETH-RPC-LEGACY-001 | `evidence/raw-data/2026-12-09/ETH-RPC-LEGACY-001/stdout.txt`, `stderr.txt`, `metadata.json` | stdout `e1147695e18221f9a48e23a9dd8d1b4b711ec884c19fd08a7a1ef16c5d702522`; stderr `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`; metadata `c30fd56e198d792a7b3d141fb5f45a3d19322e7bfe43791b5a2ef07409e21890` | **Mirrored in this branch; PENDING REVIEW.** Snapshot checked 2026-12-09, not current network state. RPC URL redacted; no source URL captured. |
| RAYLS-PUBLIC-RPC-LEGACY-001 | `evidence/raw-data/2026-12-09/RAYLS-PUBLIC-RPC-LEGACY-001/stdout.txt`, `stderr.txt`, `metadata.json` | stdout `7cb738a4e1c8ccb511a73a223329a3ea9712cfa0ab37a4612da01bc904f4548a`; stderr `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`; metadata `820400f18f3a0489ace8914e27d75fecb63ca7d14164f24ebe1f9eadcfb74ab9` | **Mirrored in this branch; PENDING REVIEW.** Mainnet/Testnet snapshots checked 2026-12-09, not current network state. RPC URLs redacted; no source URLs captured. |
| SCRIPT-SMOKE-001 | `evidence/raw-data/2026-12-09/SCRIPT-SMOKE-001/stdout.txt`, `stderr.txt`, `metadata.json` | stdout `369702703a58eb71ca9f019d5e795228aad95f92f549e73a0bccb6d8e282bccf`; stderr `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`; metadata `c05cbc6a49b28fd69ade106e87b7e5d3352ede0c66c41013bf6f746ce97253d2` | **Mirrored in this branch; tooling test only.** Confirms captured printf output/metadata, not blockchain behavior. |
| SCRIPT-SMOKE-002 | `evidence/raw-data/2026-12-09/SCRIPT-SMOKE-002/stdout.txt`, `stderr.txt`, `metadata.json` | stdout `9a5dab89a40da8f953fa1751fabf7821b2de9e8a054470f30bdefbc934bd1b0c`; stderr `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`; metadata `91e11d540ddb7e7e52cad8acf0828212eb764edad00823abcbc5a09ab11ee53c` | **Mirrored in this branch; tooling test only.** Command prints text; it does not test link resolution. |
| CAN-DISH-ICMA-001 | `evidence/raw-data/2026-12-11/CAN-DISH-ICMA-001/source.pdf`, `stdout.txt`, `stderr.txt`, `metadata.json` | PDF `657211ddcafd50e9032ac5272bdbdb1ceed465713f1975230ca64b6209e74909`; stdout `1672cc77f6df143029081b18419806b2e75c9bf0d342afd6388702242ca4778d` | Included unchanged in the reviewed import payload; SHA-256 matched the supplied manifest. Supports FND-CAN-DISH-002, scoped to ICMA report contents. |
| CAN-DISH-PR-001 | `evidence/raw-data/2026-12-11/CAN-DISH-PR-001/stdout.txt`, `stderr.txt`, `metadata.json` | `8271f404a913ff4c3061c0c43ef84a03e4264aab6c9b98fa62e78241597c838e` | Included unchanged in the reviewed import payload; SHA-256 matched the supplied manifest. Supports FND-CAN-DISH-001 as official announcement only. |
| ETH-JPMD-001 | evidence/raw-data/2026-12-11/ETH-JPMD-001/metadata.json, stderr.txt (original stdout remains in transfer archive) | Original stdout SHA-256: 91c7897a4a8bfb4d0a16e15dcef6092c0b48f026761de00f44579ace8d71563e | **Partial payload; stdout held.** Metadata and empty stderr are included in the reviewed payload. The original raw stdout contains two client-side key-like configuration fields (`searchApiKey` and `window.BOOMR_API_key`); public-versus-restricted status remains unclassified. Keep the original stdout out of Git until cleared. |
| ETH-USDC-TERMS-001 | `evidence/raw-data/2026-12-11/ETH-USDC-TERMS-001/stdout.txt`, `stderr.txt`, `metadata.json` | `8d4b0e9c26913728974c47098a29521d303f0966d72fa60e03a0883bdc12caab` | Included unchanged in the reviewed import payload; SHA-256 matched the supplied manifest. Supports FND-ETH-USDC-001, limited to outside-EEA terms. |
| CAN-USDCX-TERMS-001 | `evidence/raw-data/2026-12-11/CAN-USDCX-TERMS-001/stdout.txt`, `stderr.txt`, `metadata.json` | `51714a3600ba5d98e1fb5dba023519bf88bd9272a8c8adcbf0ab4c62dd91e27a` | Included unchanged in the reviewed import payload; SHA-256 matched the supplied manifest. Supports FND-CAN-USDCX-001 as general xReserve terms; Canton-specific holder rights remain unverified. |
| ETH-NRWBANK-PONTES-001 | `evidence/raw-data/2026-12-11/ETH-NRWBANK-PONTES-001/stdout.txt`, `stderr.txt`, `metadata.json` | `4adb6c9c2582aa278ee371658221327d14085b82020ca03746c27508cc035c99` | Included unchanged in the reviewed import payload; SHA-256 matched the supplied manifest. Supports FND-ETH-NRWBANK-001 as official announcement, not independent settlement proof. |
| CROSS-ECB-PONTES-001 | `evidence/raw-data/2026-12-11/CROSS-ECB-PONTES-001/stdout.txt`, `stderr.txt`, `metadata.json` | `1db04eb592ebb2a373fa6479173db7c9ccccc5d1e9801269152d96745062ea08` | Included unchanged in the reviewed import payload; SHA-256 matched the supplied manifest. Supports FND-CROSS-ECB-PONTES-001 as official system description. |
| CROSS-DTCC-TOKENIZATION-001 | `evidence/raw-data/2026-12-11/CROSS-DTCC-TOKENIZATION-001/stdout.txt`, `stderr.txt`, `metadata.json` | `187113b820df7a5badafcb4ba60ceb90620bc38a026943502c28d0c7833d47d4` | Included unchanged in the reviewed import payload; SHA-256 matched the supplied manifest. Supports FND-CROSS-DTCC-TOKENIZATION-001 as product documentation only. |
| CAN-SG-CIP-0115-001 | `evidence/raw-data/2026-12-12/CAN-SG-CIP-0115-001/source.md` | `50148356950e5d94f0e532f197b6ce2b5d2afd62af545056be910948e9200436` | Included unchanged in the reviewed import payload; SHA-256 matched the supplied manifest. Supports FND-CAN-SG-CIP-0115-001 on proposal criteria only. |
| CAN-SG-CANTONNEWS-001 | `evidence/raw-data/2026-12-12/CAN-SG-CANTONNEWS-001/source.html` | `4719874d99eae9b336a1e5650467050a7fed4f3b0c82c150cab7e257be758eff` | Included unchanged in the reviewed import payload; secondary source only, not a transaction identifier. Exact URL is recorded in SRC-CAN-010. |
| CAN-SG-INDEXED-PDF-001 | `evidence/raw-data/2026-12-12/CAN-SG-INDEXED-PDF-001/observations.md` | `fb6b6baffe0cdee11159e6bfd1c487831207346cf9140527c82e1006e0d0c428` | Included unchanged in the reviewed import payload; SHA-256 matched the supplied manifest. Observation note of indexed SG PDF text, not the original PDF or independent transaction proof. |
| W3-PRIMARY-DOCS-001 | evidence/raw-data/2026-12-12/W3-PRIMARY-DOCS-001/observations.md | cac5f0132a59868c4529eeba2c6a891db2cbcd07 | **Present in the research branch; documentation-review note only.** Supports seven Workflow 3/cross-cutting findings at official-documentation scope; not a raw page archive, deployment audit, or independent test. |
| CROSS-ECB-PONTES-ROADMAP-001 | evidence/raw-data/2026-12-13/CROSS-ECB-PONTES-ROADMAP-001/observations.md | Curated observation note; raw PDF hash not stored in this record. | **Present in this review branch; official ECB presentation review only.** Supports the distinction between initial Pontes settlement-finality arrangements and the planned mid-2027 Eurosystem DLT finality enhancement. No individual settlement record or screenshot. |
| CAN-SG-TOKENOMICS-OUTCOME-001 | `evidence/raw-data/2026-12-12/CAN-SG-TOKENOMICS-OUTCOME-001/observations.md` | Recompute from the observation file in this branch | Indexed Tokenomics Outcomes excerpt; supports an official notice finding only, not an independently inspected transaction. |

| ETH-NRWBANK-ONCHAIN-002 | `evidence/raw-data/2026-12-13/ETH-NRWBANK-ONCHAIN-002/` (6 committed files, including request, response, metadata and `SHA256SUMS.txt`) | Per-folder SHA-256 manifest passed before commit; remote folder verified in `54820fe` | Historical `eth_getLogs` call against SBC/decryption addresses for blocks `0x1935982`–`0x19359e5`; HTTP 200; 20 logs. |
| ETH-NRWBANK-ONCHAIN-003 | `evidence/raw-data/2026-12-13/ETH-NRWBANK-ONCHAIN-003/` (46 committed files, including decoded-event report and receipt records) | Per-folder SHA-256 manifest passed before commit; remote folder verified in `54820fe`. Derived report SHA-256 `6c0ce2a31476ac4d9373f6afd8b08e225360691c27d1e9541aa290adcce39143` | Decoded 20 logs and seven receipts; identified two ERC-20 Transfer events and a transfer-ID-linked event sequence. Derived output, not cash-settlement evidence. |
| ETH-NRWBANK-ONCHAIN-004 | `evidence/raw-data/2026-12-13/ETH-NRWBANK-ONCHAIN-004/` (26 committed files, including RPC records and summary) | Per-folder SHA-256 manifest passed before commit; remote folder verified in `54820fe` | Historical block `0x19359a5`; RPC reported `chainId=0x1`; SBC/decryption/token code present; asset/payment inception records share a 608-byte application-payload hash. |
| ETH-NRWBANK-ONCHAIN-005 | `evidence/raw-data/2026-12-13/ETH-NRWBANK-ONCHAIN-005/` (8 committed files, including `capture-status.json` and RPC records) | Per-folder SHA-256 manifest passed before commit; remote folder verified in `54820fe`. Failed/partial capture only. | `web3_sha3` selector derivation failed because the dRPC free plan did not expose the method. Retain as failed/partial provenance; do not count as a successful RPC result. |
| ETH-NRWBANK-ONCHAIN-006 | `evidence/raw-data/2026-12-13/ETH-NRWBANK-ONCHAIN-006/` (8 committed files, including RPC records and derived XML) | Per-folder SHA-256 manifest passed before commit; remote folder verified in `54820fe`. Template SHA-256 `ed3b57871dbe4e9176eaea4d3fc297b6ee3f4a017848fc9563d5ee251e774d46` | At historical block `0x19359a5`, SBC call returned a 1,290-byte template with two `web3://` content references and product registry/factory/provider/definition getter bindings. |
| ETH-NRWBANK-ONCHAIN-007 | `evidence/raw-data/2026-12-13/ETH-NRWBANK-ONCHAIN-007/` (51 committed files, including XML/XSLT content and provider request/response records) | Per-folder SHA-256 manifest passed before commit; remote folder verified in `54820fe`. XML SHA-256 `277cec65c2c53ded756728b31df9d1c676bc3ced68b8f44feaac1e24ce32773c`; XSLT SHA-256 `66999fb7693e9fbbdcb3e5de3e64d6b16f805252a8fb01a071f604e481e68` | dRPC returned both referenced contents and their Keccak-256 values matched the on-chain template integrity references; PublicNode requests returned HTTP 403. |

## Integrity and transfer status

Current count: **24 entries** — 20 research-related records, two historical RPC snapshots and two tooling smoke tests. CROSS-ECB-PONTES-ROADMAP-001 is a curated review note, not a raw PDF archive.


Current count: **24 entries** — 20 research-related records, two historical RPC snapshots, and two tooling smoke tests. The Workflow 3 documentation-review note is registered as W3-PRIMARY-DOCS-001.

The four auxiliary evidence sets dated 9 Dec 2026 are now mirrored in this branch:
- `ETH-RPC-LEGACY-001`
- `RAYLS-PUBLIC-RPC-LEGACY-001`
- `SCRIPT-SMOKE-001`
- `SCRIPT-SMOKE-002`

Their four metadata JSON files parsed successfully. The SHA-256 values recorded in each metadata file match the corresponding stdout and stderr bytes; all four stderr files are empty. These are historical RPC observations and tooling tests, not current network checks or institutional workflow evidence. The Ethereum output's observation about "without authentication" is not established from the redacted endpoint; retain it as unverified and do not repeat it as a finding.

The reviewed import payload contains 10 complete directories and a partial ETH-JPMD-001 directory. ETH-JPMD metadata and empty stderr are included; the original stdout remains in the transfer archive and is not included. The payload SHA-256 manifest is evidence/RAW_EVIDENCE_SHA256SUMS_2026-12-13.txt. The Tokenomics Outcomes item in this branch remains an observation note from an indexed excerpt, not the full mailing-list message.

A matching SHA-256 proves byte integrity only; it does not prove the truth of the underlying institutional statement. No finding has been promoted from the four auxiliary evidence records.

The six NRW.BANK ONCHAIN-002–007 raw capture folders are committed in this branch in `54820fe` (145 files total); the remote Git tree confirms all six folders and their file counts. Their per-folder SHA-256 manifests passed in the Codespaces integration worktree before commit. The derived adjudication note remains a curated interpretation; consult the committed request/response files for the underlying capture records. Before publication or independent re-performance, re-run the six manifests from a fresh checkout of this branch.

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
