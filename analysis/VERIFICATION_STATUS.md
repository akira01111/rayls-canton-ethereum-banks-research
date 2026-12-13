# Verification Status

**Last updated:** 2026-12-13 (content review)  
**Overall status:** Workflow 1 remains partially adjudicated at source/document level. Workflow 2 remains partially adjudicated and now includes a bounded researcher-captured Ethereum Mainnet SBC/event observation; deal-specific attribution, Pontes cash-leg settlement and legal finality remain open. Workflow 3 has a first-pass official-document adjudication; deployment-specific verification remains incomplete. Raw-file import for ONCHAIN-002–007 remains incomplete.

## Tracker

| Work item | Status | Record | Required before closure |
|---|---|---|---|
| Workflow 1 — wholesale payments and settlement | PARTIALLY ADJUDICATED | Five findings in FINDINGS_LOG.md | Legal finality, liquidity/default arrangements, underlying settlement records and like-for-like interbank activity. |
| Workflow 2 — tokenized assets and collateral | PARTIALLY ADJUDICATED (includes NRW.BANK Mainnet asset-contract observation) | Eight findings in FINDINGS_LOG.md | SG milestone separation/duplicate check, deal-specific getter values, transaction-specific Pontes cash record, matched lifecycle comparison and legal finality remain open. |
| Workflow 3 — confidential institutional transfers | PARTIALLY ADJUDICATED (DOCUMENTATION) | Six Workflow 3 findings in FINDINGS_LOG.md | Production Daml/deployment settings, auditor/regulator authority, Rayls operator/regulator boundary, CTS ACL/key custody and independent transaction/contract checks. |
| Source Register | POPULATED | 40 source IDs | SRC-CAN-010 URL recovered; Canton, Ethereum PoS and Rayls implementation/cryptography docs added; verify mutable/unpinned locators before publication. |
| Findings Log | POPULATED | 20 findings | Seven Workflow 3/cross-cutting documentation findings are included. Do not upgrade documented design claims to production behavior without deployment/transaction evidence. |
| Evidence Register | PARTIALLY MIRRORED | 24 records total: 20 research-related + 2 legacy RPC + 2 tooling tests. The 11-directory Workflow 1–2 transfer payload is imported as 10 complete directories plus partial ETH-JPMD metadata/stderr; six NRW.BANK ONCHAIN-002–007 records are indexed from local captures but their raw folders are not yet mirrored in this branch. | Import the six ONCHAIN raw folders with checksum verification; preserve the ETH-JPMD sensitivity hold and Tokenomics indexed-excerpt limitation. |
| Evidence reconciliation | CREATED | analysis/EVIDENCE_RECONCILIATION.md | Obtain full Tokenomics outcome and import raw captures. |
| Comparison Matrix | WORKFLOW 1–2 POPULATED; WORKFLOW 3 DOCUMENTATION PARTIAL | analysis/COMPARISON_MATRIX.md | Workflow 3 and selected aspects of dimensions 2, 3, 6, 9, 11 and 12 now cite findings. All 13 dimensions and deployment-level comparisons remain open. |
| Original independent on-chain observation | ESTABLISHED NARROWLY — NRW.BANK asset contract | FND-ETH-NRWBANK-ONCHAIN-001; ONCHAIN-002–007 terminal-recorded captures | Raw evidence import remains pending; specific bond attribution, Pontes/T2 cash-leg record and legal finality remain unverified. |

## Integrity results reported from Codespaces

On 12 Dec 2026, the following checks were performed against the submitted transfer materials:
- Four 9 Dec auxiliary evidence sets were imported into this branch: ETH-RPC-LEGACY-001, RAYLS-PUBLIC-RPC-LEGACY-001, SCRIPT-SMOKE-001 and SCRIPT-SMOKE-002.
- All four metadata JSON files parsed; all four stdout and stderr hashes matched the metadata; all four stderr files were empty.
- The submitted archive also contained eight original 11 Dec capture directories. Their eight metadata JSON files parsed and their stdout/stderr hashes matched.
- Three SG-specific raw files dated 12 Dec matched their recorded SHA-256 values.
- The recovery run subsequently validated/copied all eleven captures (11/11 PASS) locally. They are still not included in this PR branch.
- The original ICMA PDF hash matched the recorded value.

The four imported records remain PENDING REVIEW (the two RPC snapshots) or tooling-only (the two smoke tests). The RPC observations are dated 9 Dec and must not be presented as current network state. The claim that Ethereum JSON-RPC responded "without authentication" remains unverified because the endpoint is redacted. SCRIPT-SMOKE-002's command prints text and does not test link resolution.

## Important method limitations

- A hash match proves file integrity, not factual truth.
- A command exit code of 0 does not prove the interpretation.
- The SG press release was inspected as indexed PDF text because the prior direct download returned HTTP 404; the original PDF is not archived in the local checkpoint.
- The 9 Dec Tokenomics outcome page was not directly accessible in this review; its finding uses an indexed excerpt and is explicitly limited. The 30 Sep and 21 Oct Tokenomics outcomes are separately indexed as official source records; both refer to the same CIP-0115 collateral-acceptance milestone, while the relation to the 2 Nov SG press release remains UNKNOWN.
- Ethereum privacy roadmap pages are roadmap material, not proof of currently deployed Mainnet privacy.
- Rayls architecture documentation does not prove deployment-specific CTS isolation or access-control configuration.

## Closure rule

Mark a check COMPLETE only after its source, method, environment, scope, output, limitations and reproducibility have been reviewed. Link the resulting finding. Keep unresolved items explicitly open.


## 13 December 2026 — structural migration checkpoint

- Source Register: 38 source IDs.
- Findings Log: 20 findings, each with a separate detail file under analysis/findings/.
- Evidence Register: 24 records (20 research-related, two historical RPC snapshots, two tooling smoke tests), including W3-PRIMARY-DOCS-001, CROSS-ECB-PONTES-ROADMAP-001 and six NRW.BANK ONCHAIN records.
- Workflow 1 and 2 remain partially adjudicated at source/document level; legal finality, liquidity/default arrangements, underlying settlement records, and matched comparisons remain open.
- Workflow 3 remains partially adjudicated at documentation level. Production configuration and independent tests remain open.
- Independent banking-workflow on-chain observation: established narrowly for the report-identified NRW.BANK SBC / captured asset-transfer sequence on Ethereum Mainnet; specific deal attribution, Pontes cash settlement and legal-finality proof remain open.
- Raw evidence transfer: 11 Workflow 1–2 directories passed recorded transfer-archive integrity checks, but raw bytes remain outside this Git branch. See evidence/RAW_EVIDENCE_IMPORT_STATUS.md.

The per-platform files are a navigation and traceability change. They do not promote findings, close open questions, or claim new production verification.


## 13 December 2026 — content review corrections

- Reviewed all 20 detailed finding records against the master Findings Log, Evidence Register, Source Register and the evidence notes.
- Rewrote the seven Workflow 3/cross-cutting records to include the actual observations recorded in W3-PRIMARY-DOCS-001 and question-specific research prompts.
- Added SRC-CAN-013 to the Canton audit finding because the AppDev privacy comparison supports the observer/metadata boundary.
- Tightened SG collateral and NRW.BANK network-identity language; neither finding now claims independently verified Mainnet execution.
- Added the ECB 8 Dec 2026 Pontes roadmap source and evidence note. The finding now distinguishes current T2 RTGS finality from planned mid-2027 finality in Eurosystem DLT.
- Added Q-ETH-NRW-001 and Q-CROSS-PONTES-001. Both remain open.
- Identified key-like client-side configuration fields in the ETH-JPMD raw page capture. That stdout file is withheld from repository import until its sensitivity is classified. No field values are reproduced.
- **Source Register:** 38 source IDs.
- **Evidence Register:** 24 records (20 research-related, two historical RPC snapshots, two tooling smoke tests), including six NRW.BANK ONCHAIN capture records whose raw folders remain local-only.
- **Independent bank-workflow transaction observation:** NOT YET ESTABLISHED.
- **Raw evidence:** 11 directories remain in the transfer archive; ETH-JPMD stdout is on hold pending security review. No raw evidence bytes were altered or imported in this correction.

This is a content and source-traceability review. It does not close open questions, verify production deployments, or make the repository PR-ready by itself.
