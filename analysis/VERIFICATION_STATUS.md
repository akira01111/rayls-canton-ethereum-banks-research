# Verification Status

**Last updated:** 2026-12-13 (content review)  
**Overall status:** Workflows 1 and 2 remain partially adjudicated at source/document level. Workflow 3 has a first-pass official-document adjudication; deployment-specific verification and independent transaction checks remain incomplete. Evidence-byte migration remains incomplete.

## Tracker

| Work item | Status | Record | Required before closure |
|---|---|---|---|
| Workflow 1 — wholesale payments and settlement | PARTIALLY ADJUDICATED | Five findings in FINDINGS_LOG.md | Legal finality, liquidity/default arrangements, underlying settlement records and like-for-like interbank activity. |
| Workflow 2 — tokenized assets and collateral | PARTIALLY ADJUDICATED | Seven findings in FINDINGS_LOG.md | Separate SG collateral/repo/stablecoin milestones, source recovery, duplicate check and transaction evidence. |
| Workflow 3 — confidential institutional transfers | PARTIALLY ADJUDICATED (DOCUMENTATION) | Six Workflow 3 findings in FINDINGS_LOG.md | Production Daml/deployment settings, auditor/regulator authority, Rayls operator/regulator boundary, CTS ACL/key custody and independent transaction/contract checks. |
| Source Register | POPULATED | 38 source IDs | SRC-CAN-010 URL recovered; Canton, Ethereum PoS and Rayls implementation/cryptography docs added; verify mutable/unpinned locators before publication. |
| Findings Log | POPULATED | 19 findings | Seven Workflow 3/cross-cutting documentation findings added. Do not upgrade documented design claims to production behavior without deployment/transaction evidence. |
| Evidence Register | PARTIALLY MIRRORED | 18 records total: 14 research-related + 2 legacy RPC + 2 tooling tests. Four 9 Dec RPC/tooling sets and the Workflow 3 documentation-review note and ECB Pontes roadmap note are in this branch; eight 11 Dec captures and three SG raw artifacts passed local recovery checks but remain outside this PR branch. | Import the remaining eleven raw evidence sets in a separately reviewed change; preserve the Tokenomics indexed-excerpt limitation and documentation-note scope. |
| Evidence reconciliation | CREATED | analysis/EVIDENCE_RECONCILIATION.md | Obtain full Tokenomics outcome and import raw captures. |
| Comparison Matrix | WORKFLOW 1–2 POPULATED; WORKFLOW 3 DOCUMENTATION PARTIAL | analysis/COMPARISON_MATRIX.md | Workflow 3 and selected aspects of dimensions 2, 3, 6, 9, 11 and 12 now cite findings. All 13 dimensions and deployment-level comparisons remain open. |
| Original independent on-chain observation | NOT YET ESTABLISHED | No independent transaction finding | Inspect and record a reproducible transaction, contract or RPC check linked to the bank workflow. |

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
- The 9 Dec Tokenomics outcome page was not directly accessible in this review; the new finding uses an indexed excerpt and is explicitly limited.
- Ethereum privacy roadmap pages are roadmap material, not proof of currently deployed Mainnet privacy.
- Rayls architecture documentation does not prove deployment-specific CTS isolation or access-control configuration.

## Closure rule

Mark a check COMPLETE only after its source, method, environment, scope, output, limitations and reproducibility have been reviewed. Link the resulting finding. Keep unresolved items explicitly open.


## 13 December 2026 — structural migration checkpoint

- Source Register: 38 source IDs.
- Findings Log: 19 findings, each with a separate detail file under analysis/findings/.
- Evidence Register: 18 records (14 research-related, two historical RPC snapshots, two tooling smoke tests), including W3-PRIMARY-DOCS-001 and CROSS-ECB-PONTES-ROADMAP-001.
- Workflow 1 and 2 remain partially adjudicated at source/document level; legal finality, liquidity/default arrangements, underlying settlement records, and matched comparisons remain open.
- Workflow 3 remains partially adjudicated at documentation level. Production configuration and independent tests remain open.
- Independent banking-workflow on-chain observation: NOT YET ESTABLISHED.
- Raw evidence transfer: 11 Workflow 1–2 directories passed recorded transfer-archive integrity checks, but raw bytes remain outside this Git branch. See evidence/RAW_EVIDENCE_IMPORT_STATUS.md.

The per-platform files are a navigation and traceability change. They do not promote findings, close open questions, or claim new production verification.


## 13 December 2026 — content review corrections

- Reviewed all 19 detailed finding records against the master Findings Log, Evidence Register, Source Register and the evidence notes.
- Rewrote the seven Workflow 3/cross-cutting records to include the actual observations recorded in W3-PRIMARY-DOCS-001 and question-specific research prompts.
- Added SRC-CAN-013 to the Canton audit finding because the AppDev privacy comparison supports the observer/metadata boundary.
- Tightened SG collateral and NRW.BANK network-identity language; neither finding now claims independently verified Mainnet execution.
- Added the ECB 8 Dec 2026 Pontes roadmap source and evidence note. The finding now distinguishes current T2 RTGS finality from planned mid-2027 finality in Eurosystem DLT.
- Added Q-ETH-NRW-001 and Q-CROSS-PONTES-001. Both remain open.
- Identified key-like client-side configuration fields in the ETH-JPMD raw page capture. That stdout file is withheld from repository import until its sensitivity is classified. No field values are reproduced.
- **Source Register:** 38 source IDs.
- **Evidence Register:** 18 records (14 research-related, two historical RPC snapshots, two tooling smoke tests).
- **Independent bank-workflow transaction observation:** NOT YET ESTABLISHED.
- **Raw evidence:** 11 directories remain in the transfer archive; ETH-JPMD stdout is on hold pending security review. No raw evidence bytes were altered or imported in this correction.

This is a content and source-traceability review. It does not close open questions, verify production deployments, or make the repository PR-ready by itself.
