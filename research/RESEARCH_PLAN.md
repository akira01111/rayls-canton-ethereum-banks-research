# Research Plan — Canton vs Ethereum for Banks

**Exact research question:** Canton vs Ethereum for banks: which is better?  
**Checkpoint:** 12 December 2026  
**Primary output:** Evidence-led long-form Deep Answer  
**Primary publication target:** Medium; Binance Square as adapted second platform after final review.

## 1. Objective and scope

Compare Canton Network and Ethereum Mainnet against institutional banking workflows. Assess Rayls as a third architectural reference, keeping individual components separate. The final answer must be conditional on the bank's workflow, legal/operational constraints, cash/settlement asset, privacy requirements and control model. Do not declare a universal winner.

### Primary platforms
- Canton Network.
- Ethereum Mainnet.

### Third architectural reference — Rayls
Keep Rayls Sovereign, Rayls Private Network, Rayls Public Chain, Enygma Sovereign and Enygma Public distinct. A private Hyperledger Besu network or private EVM is not Ethereum Mainnet. Enygma Public testnet observations must not be represented as production behavior.

## 2. Three institutional workflows

### Workflow 1 — Wholesale interbank payments and settlement
Assess legal finality, settlement asset, liquidity/credit, default and insolvency treatment, participants and permissions, interoperability and operational resilience.

### Workflow 2 — Tokenized assets and collateral lifecycle
Assess legal nature and ownership, issuance and lifecycle controls, custody/control, collateral eligibility/encumbrance, transfer/substitution/release, atomic DvP, cash-leg interoperability and finality.

### Workflow 3 — Confidential institutional payments and asset transfers
Assess sender/recipient/amount/token/metadata visibility by actor, counterparty and operator confidentiality, auditor/regulator access, legal authority, key possession, read-only vs control, internal roles, key management and audit trail.

## 3. Thirteen technical dimensions

1. Network and participation model.
2. Transaction and state visibility.
3. Privacy and confidentiality boundary.
4. Identity and permissioning.
5. Governance and operational control.
6. Auditor / regulator access.
7. Smart-contract model and developer tooling.
8. Interoperability and cross-network coordination.
9. Settlement asset, liquidity and finality assumptions.
10. Deployment and infrastructure responsibilities.
11. Security, resilience and third-party dependencies.
12. Production maturity and available evidence.
13. Limitations and unresolved questions.

Every populated matrix cell must cite source and finding/evidence IDs. Mark unsupported claims UNKNOWN / NOT VERIFIED. Distinguish protocol, application, operator deployment and legal arrangement.

## 4. Evidence classifications

- VERIFIED FACT — document or artifact contents directly inspected within a stated scope.
- OFFICIAL CLAIM — official statement not independently verified.
- INDEPENDENT OBSERVATION — direct, reproducible inspection or test.
- INFERENCE — reasoned interpretation whose premises are identified.
- UNKNOWN / NOT VERIFIED — absent, inaccessible or insufficient evidence.
- CONTRADICTION — credible sources conflict; preserve both sides.

A proposal milestone, press release or successful command is not independent transaction evidence.

## 5. Current status at 12 December 2026

- Workflow 1: source/document-level findings entered; legal finality, liquidity/default and matched settlement evidence remain open.
- Workflow 2: source/document-level findings entered; SG collateral, repo and EURCV/USDCV milestones separated. A 9 Dec Tokenomics outcome excerpt adds an official milestone-approval signal, but the underlying transaction detail is not available in the indexed excerpt.
- Workflow 3: not yet adjudicated.
- Source Register: 31 IDs.
- Findings Log: 12 findings.
- Evidence Register: 16 records (12 research-related + 2 legacy RPC + 2 tooling tests). The four 9 Dec auxiliary evidence sets are now mirrored; the eight Workflow 1–2 source captures and three SG raw artifacts remain in the reviewed transfer archive but are not in this commit.
- Comparison Matrix: Workflow 1 and 2 rows populated for Canton and Ethereum Mainnet. Rayls remains unadjudicated. All 13 technical-dimension rows remain TBD.

## 6. Immediate work sequence

1. Import the eight Workflow 1–2 source-capture directories and three SG evidence artifacts from the reviewed transfer archive in a separately reviewed change; their hashes were checked during transfer review.
2. Restore exact CantonNews URL and archive the full Tokenomics outcome notice.
3. Resolve whether the July and November SG disclosures refer to one or two collateral transactions.
4. Search for completion evidence for SG agency/principal repo deliverables separately from the stablecoin milestone.
5. Begin Workflow 3 with Canton, Ethereum Mainnet and clearly scoped Rayls components.
6. Complete the 13 technical dimensions from evidence.
7. Adjudicate workflow fit, dependencies and counterarguments.
8. Draft and fact-check the long-form article; verify bounty deadline/submission requirements at that time.
9. Record actual publication links only after publication.

## 7. Editorial rules

- Exact title is the research question.
- First two sentences answer it directly.
- Compare named alternatives.
- Provide original self-checked evidence, not only marketing statements.
- Link material facts and all numbers to precise sources.
- Distinguish Ethereum Mainnet from private EVM and L2s.
- Do not conflate Enygma Sovereign and Enygma Public or call all Rayls technology post-quantum.
- Avoid unsupported statements about anonymity, untraceability, yield/APY, token price or adoption.
- Medium is the canonical long-form platform; Binance Square is an adapted second version. X is distribution, not primary evidence.
