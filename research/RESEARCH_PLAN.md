# Research Plan — Canton vs Ethereum for Banks

**Exact research question:** Canton vs Ethereum for banks: which is better?  
**Checkpoint:** 13 December 2026  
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

## 5. Current status at 13 December 2026

- Workflow 1: partially adjudicated at source/document level; legal finality, liquidity/default arrangements, transaction-level evidence, and matched interbank comparison remain open.
- Workflow 2: partially adjudicated at source/document level with an additional independent observation of the report-identified NRW.BANK SBC and captured asset-transfer sequence on Ethereum Mainnet; the Pontes cash leg, dynamic bond identifiers and legal finality remain unverified. SG collateral, repo and stablecoin milestones remain separate.
- Workflow 3: first-pass official-document adjudication recorded; production Daml settings, regulator access, Rayls CTS key custody/ACLs, and independent transaction checks remain open.
- Source Register: 40 source IDs.
- Findings Log: 20 adjudicated findings, each with a separate platform/component-specific detail file.
- Evidence Register: 24 records (20 research-related + 2 historical RPC + 2 tooling tests), including W3-PRIMARY-DOCS-001 and six NRW.BANK ONCHAIN capture records (002–007).
- Workflow 1–2 raw evidence: 10 complete directories and a partial ETH-JPMD directory are included from the reviewed 11-directory transfer archive; original ETH-JPMD stdout remains withheld.
- NRW.BANK ONCHAIN-002–007: six raw capture folders are committed in branch `research/structured-findings-2026-12-13` at `54820fe` (145 files total). All six per-folder SHA-256 manifests passed before commit; the remote Git tree confirms all six folders and 145 blobs. Re-run the manifests from a fresh branch checkout before publication. ONCHAIN-005 remains failed/partial provenance.
- Comparison Matrix: Workflow 1–2 and Workflow 3 documentation findings recorded; 13 dimensions remain partially open.
- Rayls remains the third architectural reference; its components are distinct.
- Independent bank-workflow on-chain observation: established narrowly for the NRW.BANK SBC address / captured asset-transfer sequence on Ethereum Mainnet; no individual Pontes cash-settlement record or legal-finality proof.

## 6. Immediate work sequence

1. **COMPLETE — raw evidence import:** six NRW.BANK ONCHAIN-002–007 folders were committed unchanged to the research branch in `54820fe` (145 files); all six per-folder SHA-256 manifests passed before commit and remote tree presence was verified. Re-run the manifests from a fresh branch checkout before publication. Preserve ONCHAIN-005 as failed/partial provenance.
2. Keep the original ETH-JPMD stdout excluded until the two client-side key-like configuration fields are classified by the source owner or a competent security review.
3. Obtain the full 9 Dec Tokenomics outcome message; the current evidence remains an indexed excerpt.
4. Resolve whether the 2 Nov SG collateral announcement is the same underlying transaction as CIP-0115 Milestone #1; do not double-count without a transaction ID or explicit confirmation.
5. Search for completion evidence for SG agency/principal repo deliverables separately from the stablecoin milestone.
6. Continue only evidence-led closure of the open Workflow 1–3 questions and remaining TBD dimensions; do not repeat successful RPC calls or infer production behavior.
7. Complete the final claim/source pass and bounty listing verification before submission. The long-form article draft is intentionally kept outside this repository per the current project instruction.
8. Record actual publication links only after explicit approval and actual publication.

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


## 8. Finding record and evidence-handling standard

Every adjudicated finding is stored as one Markdown file under analysis/findings/, grouped by platform. Rayls records are further separated into Private Network / Enygma Sovereign, Enygma Public, and cryptographic scope. Cross-platform infrastructure findings have their own folder.

Each finding records the research question, claim, scope, Source IDs, Evidence IDs, observation, finding/classification, interpretation, limitations, confidence, reproduction guidance, banking implication, and related open questions. analysis/FINDINGS_LOG.md remains the master index. Use analysis/findings/TEMPLATE.md for new records.

Never edit raw evidence to fit a conclusion; a hash proves byte integrity, not factual truth. Official announcements remain OFFICIAL CLAIMS unless underlying behavior is independently established.


## 9. Content review corrections — 13 December 2026

The 20 existing finding records were reviewed against their source/evidence indices. The seven Workflow 3/cross-cutting notes now state their direct observations. Canton audit access includes both relevant Canton privacy/AppDev source IDs. SG's collateral announcement is not treated as proof of Mainnet execution. The NRW.BANK/DZ BANK Ethereum transaction remains an issuer-reported public Ethereum example pending chain-level identification. Pontes' current T2 RTGS finality is distinguished from the mid-2027 Eurosystem DLT finality roadmap. See `research/reviews/RESEARCH_REVIEW_2026-12-13.md`.
