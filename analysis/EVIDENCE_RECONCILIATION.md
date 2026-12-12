# Evidence Reconciliation — Workflows 1 and 2

**Checkpoint:** 12 December 2026  
**Purpose:** Link historic capture records to adjudicated findings without rewriting generated intake history or overstating verification.

## Summary

- Eight primary Workflow 1–2 source captures were recorded on 11 December 2026.
- Two legacy RPC snapshots and two capture-helper smoke tests were captured on 9 December 2026. These are indexed separately and do not support the adjudicated bank-workflow findings.
- Three SG-specific evidence records were recorded on 12 December 2026.
- One additional Tokenomics Outcomes notice excerpt was reviewed during this repair on 12 December 2026.
- The Evidence Register therefore indexes 16 records in total: 12 research-related records plus two legacy RPC snapshots and two tooling smoke tests; the reconciliation crosswalk intentionally contains only the 12 records relevant to current findings.
- The user reported matching hashes for the original eight captures and three SG artifacts. The hash values are transcribed from the handover and have not been recalculated from the raw files here.
- Original raw bytes are not present in the remote base branch. The local-to-remote artifact migration remains open.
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
| CAN-SG-TOKENOMICS-OUTCOME-001 | Indexed Tokenomics Outcomes excerpt, 9 Dec 2026 | FND-CAN-SG-CIP-0115-002 | Records approval language and weight-1 release request related to SG Forge USDCV/EURCV deployment. Direct page inaccessible; excerpt contains no transaction hash/value. Not evidence of collateral or repo completion. |

## Separate SG milestones — do not conflate

CIP-0115 defines three relevant deliverables:

1. **Deliverable 1 — collateral acceptance:** at least one production Canton Mainnet collateral transaction of at least USD 10m.
2. **Deliverable 3 — repo as agent and principal:** separate qualifying production U.S. Treasury repo transactions, each at least USD 10m.
3. **Deliverable 5 — EURCV / USDCV:** at least one qualifying production Canton Mainnet transaction of at least USD 10m using either EURCV or USDCV.

The 2 November SG press release reports a USD 10m collateral-acceptance transaction. It does not say an agency or principal repo was completed. The 9 December Tokenomics indexed excerpt shows CIP-0115 milestone approval language and a weight-1 release request for SG Forge's USDCV/EURCV deployment. This is consistent with Deliverable 5's +1 weight, but the indexed excerpt does not expose the underlying transaction evidence. Do not use it as proof of the repo or collateral deliverables.

## Open reconciliation tasks

- Import exact original capture directories from Codespaces and rerun hash verification after transfer.
- The exact CantonNews URL has now been recovered and recorded in SRC-CAN-010. Preserve its secondary-source status.
- Obtain a direct, durable copy of the 9 December Tokenomics outcome page or preserve its full message and metadata; the current record is an indexed-excerpt observation.
- Determine whether July and November SG collateral disclosures refer to the same transaction; otherwise retain UNKNOWN.
- Independently inspect transaction, contract or settlement artifacts before upgrading official claims.

## Disposition rule

Do not edit auto-generated PENDING REVIEW records to make them appear resolved. Record adjudication here and in FINDINGS_LOG.md. Keep the raw files unchanged and create a new evidence ID for any repeat capture.
