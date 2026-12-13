# Verification Status

**Last updated:** 2026-12-13 (content review)  
**Overall status:** Workflow 1 remains partially adjudicated at source/document level. Workflow 2 remains partially adjudicated and includes a bounded researcher-captured Ethereum Mainnet SBC/event observation; deal-specific attribution, Pontes cash-leg settlement and legal finality remain open. Workflow 3 has first-pass official-document findings; production and independent deployment verification remain incomplete. The original Workflow 1–2 transfer payload and the separate NRW.BANK ONCHAIN-002–007 raw folders are now in this branch; the latter were committed in `54820fe` (145 files across six folders).

## Tracker

| Work item | Status | Record | Required before closure |
|---|---|---|---|
| Workflow 1 — wholesale payments and settlement | PARTIALLY ADJUDICATED | Five findings in FINDINGS_LOG.md | Legal finality, liquidity/default arrangements, underlying settlement records and like-for-like interbank activity. |
| Workflow 2 — tokenized assets and collateral | PARTIALLY ADJUDICATED (includes NRW.BANK Mainnet asset-contract observation) | Eight findings in FINDINGS_LOG.md | SG milestone separation/duplicate check, deal-specific getter values, transaction-specific Pontes cash record, matched lifecycle comparison and legal finality remain open. |
| Workflow 3 — confidential institutional transfers | PARTIALLY ADJUDICATED (DOCUMENTATION) | Six Workflow 3 findings in FINDINGS_LOG.md | Production Daml/deployment settings, auditor/regulator authority, Rayls operator/regulator boundary, CTS ACL/key custody and independent transaction/contract checks. |
| Source Register | POPULATED | 40 source IDs | SRC-CAN-010 URL recovered; Canton, Ethereum PoS and Rayls implementation/cryptography docs added; verify mutable/unpinned locators before publication. |
| Findings Log | POPULATED | 20 findings | Seven Workflow 3/cross-cutting documentation findings are included. Do not upgrade documented design claims to production behavior without deployment/transaction evidence. |
| Evidence Register | PARTIALLY MIRRORED | 24 records total: 20 research-related + 2 legacy RPC + 2 tooling tests. The 11-directory Workflow 1–2 payload is committed as 10 complete directories plus partial ETH-JPMD metadata/stderr (commit `e41d64c`); six NRW.BANK ONCHAIN-002–007 raw folders are committed in `54820fe` (145 files). All six per-folder SHA-256 manifests passed before commit and the remote tree confirms their presence. | Keep ETH-JPMD stdout withheld pending security classification and preserve the 9 Dec Tokenomics indexed-excerpt limitation; rerun the six ONCHAIN manifests from a fresh branch checkout before publication. |
| Evidence reconciliation | UPDATED | analysis/EVIDENCE_RECONCILIATION.md | Obtain a durable full copy of the 9 Dec Tokenomics message and verify transaction-level evidence behind the SG Forge USDCV/EURCV weight-1 request; retain July/November SG transaction identity as open. Re-run ONCHAIN-002–007 manifests from a fresh checkout before publication. |
| Comparison Matrix | WORKFLOW 1–2 POPULATED; WORKFLOW 3 DOCUMENTATION PARTIAL | analysis/COMPARISON_MATRIX.md | Workflow 3 and selected aspects of dimensions 2, 3, 6, 9, 11 and 12 now cite findings. All 13 dimensions and deployment-level comparisons remain open. |
| Original independent on-chain observation | ESTABLISHED NARROWLY — NRW.BANK asset contract | FND-ETH-NRWBANK-ONCHAIN-001; ONCHAIN-002–007 terminal-recorded captures | The remote tree contains all six raw folders (145 files); per-folder checksums passed in the integration worktree before commit. Specific bond attribution, Pontes/T2 cash-leg record and legal finality remain unverified. |

## Integrity results reported from Codespaces

On 12 Dec 2026, the following checks were performed against the submitted transfer materials:
- Four 9 Dec auxiliary evidence sets were imported into this branch: ETH-RPC-LEGACY-001, RAYLS-PUBLIC-RPC-LEGACY-001, SCRIPT-SMOKE-001 and SCRIPT-SMOKE-002.
- All four metadata JSON files parsed; all four stdout and stderr hashes matched the metadata; all four stderr files were empty.
- The submitted archive also contained eight original 11 Dec capture directories. Their eight metadata JSON files parsed and their stdout/stderr hashes matched.
- Three SG-specific raw files dated 12 Dec matched their recorded SHA-256 values.
- The 11-directory transfer payload was committed to the research branch in commit `e41d64c`: 10 complete directories plus a partial ETH-JPMD record (metadata and empty stderr only). The original ETH-JPMD stdout remains withheld. This is distinct from the six later NRW.BANK ONCHAIN-002–007 raw folders, which were subsequently committed in `54820fe` (145 files).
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

- Source Register: 40 source IDs.
- Findings Log: 20 findings, each with a separate detail file under analysis/findings/.
- Evidence Register: 24 records (20 research-related, two historical RPC snapshots, two tooling smoke tests), including W3-PRIMARY-DOCS-001, CROSS-ECB-PONTES-ROADMAP-001 and six NRW.BANK ONCHAIN records.
- Workflow 1 and 2 remain partially adjudicated at source/document level; legal finality, liquidity/default arrangements, underlying settlement records, and matched comparisons remain open.
- Workflow 3 remains partially adjudicated at documentation level. Production configuration and independent tests remain open.
- Independent banking-workflow on-chain observation: established narrowly for the report-identified NRW.BANK SBC / captured asset-transfer sequence on Ethereum Mainnet; specific deal attribution, Pontes cash settlement and legal-finality proof remain open.
- Raw evidence transfer: 10 complete Workflow 1–2 directories and the partial ETH-JPMD record are committed in this branch (commit `e41d64c`); the original JPMD stdout remains withheld. Six additional ONCHAIN-002–007 raw folders are committed in `54820fe`; see evidence/RAW_EVIDENCE_IMPORT_STATUS.md.

The per-platform files are a navigation and traceability change. They do not promote findings, close open questions, or claim new production verification.


## 13 December 2026 — content review corrections

- Reviewed all 20 detailed finding records against the master Findings Log, Evidence Register, Source Register and the evidence notes.
- Rewrote the seven Workflow 3/cross-cutting records to include the actual observations recorded in W3-PRIMARY-DOCS-001 and question-specific research prompts.
- Added SRC-CAN-013 to the Canton audit finding because the AppDev privacy comparison supports the observer/metadata boundary.
- Tightened SG collateral and NRW.BANK network-identity language; neither finding now claims independently verified Mainnet execution.
- Added the ECB 8 Dec 2026 Pontes roadmap source and evidence note. The finding now distinguishes current T2 RTGS finality from planned mid-2027 finality in Eurosystem DLT.
- Added Q-ETH-NRW-001 and Q-CROSS-PONTES-001. Both remain open.
- Identified key-like client-side configuration fields in the ETH-JPMD raw page capture. That stdout file is withheld from repository import until its sensitivity is classified. No field values are reproduced.
- **Source Register:** 40 source IDs.
- **Evidence Register:** 24 records (20 research-related, two historical RPC snapshots, two tooling smoke tests), including six NRW.BANK ONCHAIN capture records whose raw folders are now committed in `54820fe`.
- **Independent bank-workflow transaction observation:** ESTABLISHED NARROWLY — the DZ BANK report-listed SBC is matched to a code-bearing Ethereum Mainnet address and a captured asset-transfer event sequence; this does not establish successful DvP, Pontes cash settlement or legal finality.
- **Raw evidence:** the Workflow 1–2 import is committed as 10 complete directories plus partial ETH-JPMD metadata/stderr; ETH-JPMD stdout remains on hold pending security review. The separate ONCHAIN-002–007 raw files are committed in `54820fe` (145 files).

This is a content and source-traceability review. It does not close open questions, verify production deployments, or make the repository PR-ready by itself.
