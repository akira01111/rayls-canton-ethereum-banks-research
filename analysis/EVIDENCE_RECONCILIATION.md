# Evidence Reconciliation — Workflows 1 and 2

**Checkpoint:** 13 December 2026  
**Purpose:** Link historic capture records to adjudicated findings without rewriting generated intake history or overstating verification.

## Summary

- Eight primary Workflow 1–2 source captures were recorded on 11 December 2026.
- Two legacy RPC snapshots and two capture-helper smoke tests were captured on 9 December 2026. These are indexed separately and do not support the adjudicated bank-workflow findings.
- Three SG-specific evidence records were recorded on 12 December 2026.
- One additional Tokenomics Outcomes notice excerpt was reviewed during this repair on 12 December 2026. The 30 September and 21 October official Tokenomics notices are now separately indexed as SRC-CAN-014 and SRC-CAN-015; both refer to the same CIP-0115 Milestone #1 and its Canton Coin allocation review, not two collateral transactions.
- The Evidence Register now indexes 24 records in total: 20 research-related records (including the Workflow 3 documentation-review note and the ECB Pontes roadmap note) plus two legacy RPC snapshots and two tooling smoke tests. The original crosswalk below covers the 12 Workflow 1–2 records; Workflow 3 is recorded separately below.
- The four 9 Dec auxiliary evidence sets (two legacy RPC snapshots and two tooling smoke tests) have been imported into this branch. Their metadata parsed, all stdout/stderr SHA-256 values matched, and all four stderr files were empty.
- The reviewed 27-file import payload contains 10 complete Workflow 1–2 evidence directories and a partial ETH-JPMD-001 directory (metadata and empty stderr only). All original archive hashes were recalculated and matched; ETH-JPMD stdout remains held pending sensitivity classification.
- A hash match verifies artifact integrity only, not the truth of the underlying institutional claim.

## Evidence-to-finding crosswalk

| Evidence ID | Source / observation | Finding(s) | Disposition |
|---|---|---|---|
| CAN-DISH-PR-001 | Canton / Digital Asset official announcement | FND-CAN-DISH-001 | Supports announcement of cross-border intraday repo using tokenized Gilts and DiSH Cash. Not independent transaction or legal-finality evidence. |
| CAN-DISH-ICMA-001 | ICMA June 2026 report, Annex IV p.58 | FND-CAN-DISH-002 | Supports report's description of commercial-bank deposits, trust structure and prefunding. Does not prove live balances or legal enforceability. |
| ETH-JPMD-001 | J.P. Morgan announcement, 19 Oct 2026 | FND-ETH-JPMD-001 | Supports official JPMD-on-Ethereum announcement. Contract, transfer and deposit terms not independently inspected. |
| CAN-USDCX-TERMS-001 | Circle xReserve Developer Terms | FND-CAN-USDCX-001 | Establishes published Circle xReserve/partner terms. Canton-specific USDCx holder rights remain unverified. |
| ETH-USDC-TERMS-001 | Circle USDC Terms, last updated 15 Oct 2026 | FND-ETH-USDC-001 | Establishes outside-EEA Type A/Type B redemption terms. EEA excluded. |
| ETH-NRWBANK-PONTES-001 | NRW.BANK / DZ BANK announcement and transaction report | FND-ETH-NRWBANK-001 | Official announcement of Ethereum asset leg and Pontes central-bank-money cash leg. No transaction hash or Pontes record independently inspected. |
| CROSS-ECB-PONTES-001 | ECB Pontes press release, 21 Sep 2026 | FND-CROSS-ECB-PONTES-001 | Official Pontes description. Does not verify an individual settlement. |
| CROSS-DTCC-TOKENIZATION-001 | DTCC Tokenization Service page | FND-CROSS-DTCC-TOKENIZATION-001 | Official product description of backing, rights and controls; not evidence of volume or adoption. |
| CAN-SG-CIP-0115-001 | Approved CIP-0115 proposal text | FND-CAN-SG-CIP-0115-001 | Verifies proposal criteria only. Deliverables 1, 3 and 5 are separate; proposal text is not completion proof. |
| CAN-SG-CANTONNEWS-001 | CantonNews secondary report | FND-CAN-SG-COLLATERAL-DUPLICATE-001 | Context for an earlier July milestone. Exact URL must be restored; duplicate status stays UNKNOWN. |
| CAN-SG-INDEXED-PDF-001 | Observation note from indexed SG PDF text, pages 1–2 | FND-CAN-SG-COLLATERAL-001; FND-CAN-SG-COLLATERAL-DUPLICATE-001 | Supports what the official indexed text stated. It is not the original PDF and does not independently prove the transaction. |
| CAN-SG-TOKENOMICS-OUTCOME-001 | Indexed official Tokenomics Outcomes material, 9 Dec 2026 | FND-CAN-SG-CIP-0115-002 | The excerpt records CIP-0115 approval language and a weight-1 release request for SG Forge USDCV/EURCV deployment. The expanded official message index additionally exposes two Canton MainNet partyIDs labelled with 71%/29% rates plus lock/reward partyIDs. This is evidence of what the official indexed notice lists, not a transaction observation: no transaction hash, notional or transfer proof is exposed, and the >=USD 10m Deliverable 5 criterion remains unverified. |

## Auxiliary RPC and tooling records — do not promote as protocol findings

| Evidence ID | Preserved observation | Current disposition |
|---|---|---|
| ETH-RPC-LEGACY-001 | Ethereum Mainnet JSON-RPC snapshot dated 9 Dec 2026; reported chain ID `0x1`, block `0x195c2d8`, and latest-block transaction count `0x11a`. Endpoint redacted. | PENDING REVIEW. Historical observation only. The saved output's "without authentication" statement is not established because the original endpoint is redacted and may have contained credentials. |
| RAYLS-PUBLIC-RPC-LEGACY-001 | Rayls Public Mainnet/Testnet snapshot dated 9 Dec 2026; reported chain IDs, block heights and client versions preserved in raw JSON. Endpoints redacted. | PENDING REVIEW. Historical observation only; does not establish current network state or full JSON-RPC compatibility. |
| SCRIPT-SMOKE-001 | `printf` output captured with metadata and empty stderr. | Tooling smoke test only; no protocol evidence. |
| SCRIPT-SMOKE-002 | `printf` output captured with metadata and empty stderr. | Tooling smoke test only. Despite the original metadata title, the command does not test link generation or link resolution. |

## Separate SG milestones — do not conflate

CIP-0115 defines three relevant deliverables:

1. **Deliverable 1 — collateral acceptance:** at least one production Canton Mainnet collateral transaction of at least USD 10m.
2. **Deliverable 3 — repo as agent and principal:** separate qualifying production U.S. Treasury repo transactions, each at least USD 10m.
3. **Deliverable 5 — EURCV / USDCV:** at least one qualifying production Canton Mainnet transaction of at least USD 10m using either EURCV or USDCV.

The 2 November SG press release reports a USD 10m collateral-acceptance transaction. It does not say an agency or principal repo was completed. The 9 December Tokenomics indexed excerpt shows CIP-0115 milestone approval language and a weight-1 release request for SG Forge's USDCV/EURCV deployment. This is consistent with Deliverable 5's +1 weight, but the indexed excerpt does not expose the underlying transaction evidence. Do not use it as proof of the repo or collateral deliverables.

## NRW.BANK Ethereum Mainnet capture reconciliation — 13 December 2026

The following six ONCHAIN records were generated in the research Codespaces workspace and are now committed with their raw artifacts to `research/structured-findings-2026-12-13` in commit `54820fe`. The six folders contain 145 files in total; the remote Git tree was checked and all six folders were present. Each per-folder SHA-256 manifest passed in the integration worktree before commit. The derived note remains a curated summary and does not replace the preserved raw request/response artifacts.

| Evidence ID | Captured observation | Current disposition |
|---|---|---|
| ETH-NRWBANK-ONCHAIN-002 | `eth_getLogs` against SBC and decryption contract over blocks `0x1935982`–`0x19359e5`; HTTP 200; 20 logs. | Raw folder committed in `54820fe` (6 files); per-folder SHA-256 manifest passed before commit. |
| ETH-NRWBANK-ONCHAIN-003 | 20 logs decoded; seven distinct transaction receipts inspected; two ERC-20 Transfer events; transfer-ID-linked event sequence. | Raw folder committed in `54820fe` (46 files); per-folder SHA-256 manifest passed before commit. Derived report SHA-256 `6c0ce2a31476ac4d9373f6afd8b08e225360691c27d1e9541aa290adcce39143`. |
| ETH-NRWBANK-ONCHAIN-004 | At block `0x19359a5`, reported `chainId=0x1`; code present at SBC, decryption contract and token; two inception records share a 608-byte application payload (SHA-256 `dd7ca309bb083bc1cdd76f596ee3abd20a942be23fbed3dca5acff43ba60753d`). | Raw folder committed in `54820fe` (26 files); per-folder SHA-256 manifest passed before commit. |
| ETH-NRWBANK-ONCHAIN-005 | `web3_sha3` selector calculation failed with dRPC free-plan method restriction (error code 35). | Raw failure/provenance folder committed in `54820fe` (8 files); per-folder SHA-256 manifest passed before commit. Failed/partial capture only; no successful selector derivation. |
| ETH-NRWBANK-ONCHAIN-006 | `stateXmlTemplate()` call using known selector `0xf44f902c` returned 1,290 bytes at block `0x19359a5`; template SHA-256 `ed3b57871dbe4e9176eaea4d3fc297b6ee3f4a017848fc9563d5ee251e774d46`. | Raw folder committed in `54820fe` (8 files); per-folder SHA-256 manifest passed before commit. |
| ETH-NRWBANK-ONCHAIN-007 | Two `web3://` contents retrieved through dRPC; XML/XSLT Keccak values matched template references. PublicNode returned HTTP 403. | Raw folder committed in `54820fe` (51 files); per-folder SHA-256 manifest passed before commit. XML SHA-256 `277cec65c2c53ded756728b31df9d1c676bc3ced68b8f44feaac1e24ce32773c`; XSLT SHA-256 `66999fb7693e9fbbdcb3e5de3e64d6b16f805252a8fb01a071f604e481e68`. |

The DZ BANK report identifies the Smart Bond Contract at `0x266F10C81500A5412160fDf9959F9c7D93268E94`. The recorded RPC capture reports `chainId=0x1` and code at that address at historical block `0x19359a5`, matching the report-identified contract address. The log/receipt capture records a linked asset-transfer event sequence. This supports Mainnet identity of the report-identified SBC and observed activity at that contract; it does **not** independently tie the particular transfer ID to the reported bond's dynamic ISIN or notional.

`TransferKeyReleased(success=true)` and `TokenClaimed` are on-chain application events, not a Pontes/T2 RTGS settlement record. The payment-side raw amount (`1000000000`) and asset-side token amount (`100`) are different raw domains and must not be equated or expressed in EUR without a documented unit mapping. No individual Pontes payment ID, Correlation ID, `Completed` status or settlement timestamp was obtained.

## Open reconciliation tasks

- Obtain source-owner or competent security-review classification for the two client-side key-like fields in ETH-JPMD-001/stdout.txt. Keep the original stdout out of Git until publication is confirmed safe.
- The exact CantonNews URL has now been recovered and recorded in SRC-CAN-010. Preserve its secondary-source status.
- Obtain a direct, durable copy of the 9 December Tokenomics outcome page or preserve its full message and metadata; the current record is an indexed-excerpt observation.
- Determine whether July and November SG collateral disclosures refer to the same transaction; otherwise retain UNKNOWN.
- Independently inspect transaction, contract or settlement artifacts before upgrading official claims.



## Workflow 3 — Confidential institutional payments and asset transfers

### Evidence-to-finding crosswalk

| Evidence ID | Source / observation | Finding(s) | Disposition |
|---|---|---|---|
| W3-PRIMARY-DOCS-001 | Curated review of official Canton, Ethereum, and Rayls primary documentation | FND-CAN-W3-PRIVACY-001; FND-CAN-W3-AUDIT-001; FND-ETH-W3-TRANSPARENCY-001; FND-RAY-W3-SOV-001; FND-RAY-W3-PUB-001; FND-RAY-W3-CRYPTO-001; FND-ETH-POS-FINALITY-001 | VERIFIED FACT about cited official documentation only. Not a raw page archive, production deployment audit, source-code audit, regulator-access test, or independent transaction test. SHA-256 of observations.md: cac5f0132a59868c4529eeba2c6a891db2cbcd07. |

These seven notes are linked in [FINDINGS_LOG.md](FINDINGS_LOG.md) and stored under [analysis/findings/](findings/README.md). No production Daml configuration, deployed regulator access, Rayls CTS ACL/key custody, or independent confidential-transfer transaction was tested in this evidence note. See [Q-W3-001](OPEN_QUESTIONS.md), [Q-RAY-001](OPEN_QUESTIONS.md), and [Q-RAY-002](OPEN_QUESTIONS.md).

## Disposition rule

Do not edit auto-generated PENDING REVIEW records to make them appear resolved. Record adjudication here and in FINDINGS_LOG.md. Keep the raw files unchanged and create a new evidence ID for any repeat capture.


## Cross-platform — Pontes finality roadmap evidence

| Evidence ID | Source / observation | Finding(s) | Disposition |
|---|---|---|---|
| CROSS-ECB-PONTES-ROADMAP-001 | Curated review of the ECB presentation “Pontes in motion”, dated 8 Dec 2026 | FND-CROSS-ECB-PONTES-001 | VERIFIED FACT about the contents of the official presentation only. It records initial Pontes finality in T2 RTGS and identifies finality in Eurosystem DLT as a planned mid-2027 enhancement. It is not an individual settlement record or proof that the planned enhancement has been delivered. PDF text was reviewed; screenshot and original-PDF archival were unavailable. |
