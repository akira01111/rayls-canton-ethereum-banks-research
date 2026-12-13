# Canton vs Ethereum for Banks — Where Does Rayls Fit?

Independent, evidence-led research comparing **Canton Network** and **Ethereum Mainnet** across institutional banking workflows, with **Rayls** assessed separately as a third architectural reference.

> **Research question:** Canton vs Ethereum for banks: which is better?

## Research objective

Banks evaluate financial-market infrastructure against a specific workflow, settlement asset, legal arrangement, governance model, privacy boundary, and operating perimeter. This project compares platforms by banking use case rather than declaring a universal winner.

## Research scope

### Primary comparison
- Canton Network.
- Ethereum Mainnet.

### Third architectural reference
Rayls is examined through distinct components: Rayls Sovereign, Rayls Private Network, Rayls Public Chain, Enygma Sovereign, and Enygma Public. Do not conflate these components. A private EVM or private Hyperledger Besu network is not Ethereum Mainnet. Enygma Public testnet evidence is not production-mainnet evidence.

### Three banking workflows
1. Wholesale interbank payments and settlement.
2. Tokenized assets and collateral lifecycle.
3. Confidential institutional payments and asset transfers.

## Research checkpoint — 13 December 2026

| Register | Current count / status |
|---|---|
| Source Register | **40 source IDs** |
| Adjudicated Findings | **20 findings**, with one detailed file per finding |
| Evidence Register | **24 records**: 20 research-related, 2 historical RPC snapshots, 2 tooling smoke tests |
| Workflow 1 | Partially adjudicated at source/document level |
| Workflow 2 | Partially adjudicated; includes NRW.BANK Mainnet contract observation, while Pontes cash-leg and legal-finality checks remain open |
| Workflow 3 | First-pass documentation adjudication; production and independent checks remain open |
| Independent banking-workflow transaction observation | Established narrowly for the report-identified NRW.BANK SBC and captured asset-transfer sequence on Ethereum Mainnet; Pontes cash settlement and legal finality remain unverified |

The Workflow 1–2 transfer archive contained 11 evidence directories. Its import is in this branch (commit `e41d64c`): 10 complete directories plus the partial ETH-JPMD directory containing metadata and empty stderr; the original JPMD stdout remains withheld pending sensitivity review. The six separate NRW.BANK ONCHAIN-002–007 raw folders are now committed in this branch (commit `54820fe`): 145 files across six folders. The committed folder counts are 6, 46, 26, 8, 8 and 51 files respectively; all six per-folder SHA-256 manifests passed in the Codespaces integration worktree before commit, and the remote Git tree confirms all 145 files are present. ONCHAIN-005 remains a failed/partial `web3_sha3` attempt, not a successful selector calculation. The 30 September and 21 October Tokenomics notices refer to the same CIP-0115 collateral milestone; whether the 2 November SG announcement describes that same underlying transaction remains unresolved. See [raw evidence import status](evidence/RAW_EVIDENCE_IMPORT_STATUS.md). A hash match proves byte integrity, not the truth of an institutional claim.

## Evidence and research method

1. Prefer primary protocol documentation, source code, contracts, explorers, governance records, and operator records.
2. Record exact locators, dates, versions, and environments.
3. Separate VERIFIED FACT, OFFICIAL CLAIM, INDEPENDENT OBSERVATION, INFERENCE, UNKNOWN / NOT VERIFIED, and CONTRADICTION.
4. Keep protocol behavior separate from application logic, deployment configuration, and legal arrangements.
5. Preserve original outputs; never edit raw evidence to improve a conclusion.
6. Do not infer legal finality, redemption rights, production adoption, or transaction completion from a product page or press release.
7. Keep the July/November Société Générale collateral disclosure question unresolved until a unique transaction is established.

## Start here

1. [Research Plan](research/RESEARCH_PLAN.md)
2. [Institutional Requirements Baseline](research/INSTITUTIONAL_REQUIREMENTS.md)
3. [Source Register](sources/SOURCE_REGISTER.md)
4. [Evidence Register](evidence/EVIDENCE_REGISTER.md)
5. [Adjudicated Findings — master index](analysis/FINDINGS_LOG.md)
6. [Per-platform findings](analysis/findings/README.md)
7. [Evidence Reconciliation](analysis/EVIDENCE_RECONCILIATION.md)
8. [Comparison Matrix](analysis/COMPARISON_MATRIX.md)
9. [Open Questions](analysis/OPEN_QUESTIONS.md)
10. [Verification Status](analysis/VERIFICATION_STATUS.md)
11. [Content Review — 13 Dec 2026](research/reviews/RESEARCH_REVIEW_2026-12-13.md)

## Repository map

| Location | Purpose |
|---|---|
| research/ | Research scope, requirements, decision history, and handover |
| sources/ | Source Register and source locators |
| evidence/ | Evidence Register, raw artifact references, and transfer status |
| analysis/findings/canton/ | Canton finding notes |
| analysis/findings/ethereum/ | Ethereum Mainnet finding notes |
| analysis/findings/rayls/ | Rayls component-specific finding notes |
| analysis/findings/cross-platform/ | External and shared infrastructure findings |
| analysis/ | Master Findings Log, Comparison Matrix, Open Questions, and verification records |
| experiments/ | Reproducible technical checks and experiment logs |
| drafts/ | Long-form article drafts |
| publication/ | Publication and discoverability records |
| scripts/ | Evidence capture and validation helpers |

## Publication intent

The primary output is a long-form Deep Answer using the exact research question as its title, a direct answer in the opening sentences, workflow-based comparison, original evidence, precise source links, and explicit limitations. Medium is the canonical article target; Binance Square is the adapted second platform. Publication URLs are recorded only after publication actually occurs.
