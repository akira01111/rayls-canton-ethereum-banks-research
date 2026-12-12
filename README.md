# Canton vs Ethereum for Banks — Where Does Rayls Fit?

Independent, evidence-led research comparing Canton Network and Ethereum Mainnet across institutional banking workflows, with Rayls assessed as a separate third architectural reference.

> **Research question:** Canton vs Ethereum for banks: which is better?

## Research objective

Banks do not choose a blockchain in isolation. They choose an architecture, settlement asset, legal arrangement, governance model and operational perimeter for a specific workflow. This project therefore avoids declaring a universal winner and compares evidence by use case.

## Scope

### Primary platforms
- Canton Network.
- Ethereum Mainnet.

### Third architectural reference
Rayls is assessed separately through Rayls Sovereign, Rayls Private Network, Rayls Public Chain, Enygma Sovereign and Enygma Public. Do not conflate these components. A private EVM or private Hyperledger Besu network is not Ethereum Mainnet. Enygma Public testnet evidence is not mainnet production evidence.

### Banking workflows
1. Wholesale interbank payments and settlement.
2. Tokenized assets and collateral lifecycle.
3. Confidential institutional payments and asset transfers.

## Current research checkpoint — 12 December 2026

- **Source Register:** 31 source IDs.
- **Findings Log:** 12 adjudicated findings across Workflows 1 and 2.
- **Evidence Register:** 16 records — 12 research-related records, 2 legacy RPC snapshots and 2 capture-tool smoke tests. The four 9 Dec RPC/tooling evidence sets are now mirrored in this branch. Eight 11 Dec Workflow 1–2 source captures and three SG raw artifacts remain in the submitted transfer archive and are not part of this commit; the Tokenomics observation note remains an indexed-excerpt note.
- **Evidence Reconciliation:** Crosswalk links the eight original captures, three SG captures and the later Tokenomics Outcomes excerpt to findings.
- **Comparison Matrix:** Workflow 1 and 2 Canton/Ethereum evidence summaries are populated. Workflow 3 and all 13 technical-dimension rows remain open. Rayls findings remain unadjudicated.
- **Open Questions:** SG milestone duplication, stablecoin milestone proof, repo deliverables, legal settlement finality, and Workflow 3 privacy/control questions remain open.
- **No winner selected.** Findings are not a scorecard.

A 9 Dec 2026 Tokenomics Outcomes notice excerpt records approval language and a weight-1 request relating to SG Forge's USDCV/EURCV deployment under CIP-0115. This is recorded as an official notice excerpt, not independent transaction verification; the underlying transaction hash/value was not available in the indexed excerpt.

## Evidence principles

1. Prefer primary protocol documentation, source code, contracts, explorers, governance and operator records.
2. Record exact locators and retrieval/check dates.
3. Distinguish verified document contents, official claims, independent observations, inference, unknowns and contradictions.
4. Keep protocol behavior separate from application features, deployment configuration and legal agreements.
5. A hash proves byte integrity, not factual truth.
6. Do not infer legal finality, redemption rights, production adoption or transaction completion from a product page or press release.
7. Do not double-count SG's July and November collateral disclosures until a unique transaction is established.

## Repository map

| Location | Purpose |
|---|---|
| research/ | Scope, requirements baseline, decision history and handover |
| sources/ | Source Register |
| evidence/ | Evidence Register and raw artifacts |
| analysis/ | Findings, reconciliation, matrix, open questions and verification status |
| experiments/ | Reproducible checks and experiment log |
| drafts/ | Long-form article work |
| publication/ | Publication and discoverability records |
| scripts/ | Evidence capture and validation helpers |

## Exporting local raw evidence for review

The original capture files and uncommitted edits remain in the Codespaces working tree. Run `scripts/package-evidence-transfer.sh` from the repository root to export the tracked diff, Git status, all non-ignored untracked files (including raw evidence), and a SHA-256 manifest into `research-workspace-transfer-2026-12-12.tar.gz`. It does not stage, commit, push, stash, switch branches, reset or merge. Inspect the archive for credentials/secrets before sharing it; do not add the transfer archive to Git.

## Start here

1. Read research/RESEARCH_PLAN.md.
2. Review research/INSTITUTIONAL_REQUIREMENTS.md.
3. Use sources/SOURCE_REGISTER.md and evidence/EVIDENCE_REGISTER.md.
4. Read analysis/FINDINGS_LOG.md and analysis/EVIDENCE_RECONCILIATION.md before using any conclusion.
5. Check analysis/OPEN_QUESTIONS.md and analysis/VERIFICATION_STATUS.md before claiming that a workflow is complete.

## Current limitations

The remote branch initially contained empty source/evidence/findings placeholders. This repair adds a source register, adjudicated findings and reconciliation from the 12 Dec project handover. The remaining eight 11 Dec Workflow 1–2 captures and three SG raw artifacts are available in the reviewed transfer archive but have not been imported to this branch. SRC-CAN-010's exact CantonNews URL has been recovered and recorded; the related duplicate-transaction question remains open. The SG press release PDF was read through indexed text; the original PDF bytes were not archived in the earlier capture. The Tokenomics Outcomes page was not directly accessible in the current review; its finding is limited to the indexed excerpt.

## Publication intent

The primary deliverable is a long-form Deep Answer with the exact research question as its title, a direct answer in its opening sentences, a compact workflow table, original evidence, precise source links and explicit limitations. Medium is the canonical article target; Binance Square is the adapted second platform. Record publication URLs only after publication actually happens.
