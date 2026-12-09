# Research Plan — Canton vs Ethereum for Banks

**Research question (exact quest title):** Canton vs Ethereum for banks: which is better?

**Research status:** SETUP — evidence collection not yet completed  
**Started:** 2026-12-09  
**Primary output:** A long-form Deep Answer with independently traceable sources  
**Primary publication target:** Medium (quest-eligible alternatives may be considered later)

## 1. Research objective

Evaluate Canton Network and Ethereum against institutional banking requirements, then explain where Rayls fits as a third architectural option. The article must not declare a universal winner. It must identify which architecture fits which institutional workflow and make trade-offs explicit.

## 2. Editorial and quest constraints

- Use the exact question as the article title.
- Answer the question directly in the first two sentences.
- Name and fairly explain established projects before positioning Rayls.
- Link a source for every factual claim and number.
- Include at least one independently checked item: a testnet transaction, contract, screenshot, or comparison table based on inspected primary evidence.
- For privacy topics, preserve the required distinction: **“shielded from the public, not from the auditor.”**
- Describe **Enygma Public as a testnet pilot**, not as a production mainnet system.
- Write for a bank/compliance audience.
- Avoid price speculation, buy language, yield/APY, airdrop framing, “anonymous,” “untraceable,” and mixer framing.
- Do not copy or lightly reword Rayls marketing pages or another contributor's article.
- Do not tag Rayls team members or ask questions in the publication.
- Do not present a negative/doubt-first angle on Rayls; preserve factual accuracy and disclose limitations.
- Avoid publishing identical full text across multiple accounts/platforms.

## 3. Research questions

### A. Institutional requirements
- Which banking workflows are in scope (e.g., interbank transfers, tokenized assets, collateral, settlement, payments)?
- What confidentiality boundaries are required: public visibility, counterparty visibility, operator visibility, regulator/auditor visibility?
- What control, governance, identity, privacy, audit, finality, and interoperability requirements matter?
- Which requirements are legal/regulatory requirements versus institutional preferences or project design choices?

### B. Canton
- How does Canton represent participants, applications, parties, synchronizers, and transaction visibility?
- What exactly is private, to whom, and under what conditions?
- What is the role and scope of the Global Synchronizer?
- What are the trust, governance, operational, and interoperability assumptions?
- Which claims are documented protocol behavior, official project claims, or deployment-specific details?

### C. Ethereum
- Distinguish Ethereum Mainnet protocol properties from private/permissioned EVM deployments and L2s.
- What transaction and state data are publicly observable on Mainnet?
- Which privacy approaches are external application or protocol layers rather than native Mainnet confidentiality?
- What institutional control and compliance capabilities are available at the base layer versus through additional infrastructure?
- What are the trade-offs around composability, public settlement, privacy, and operational control?

### D. Rayls
- Investigate Rayls Sovereign, Rayls Private Network, Rayls Public Chain, Enygma Sovereign, and Enygma Public as distinct components/environments. Do not conflate products or environments.
- Treat these names as research scope, not as verified descriptions of architecture or capability. Establish each role from primary sources.
- In particular, keep Rayls Public Chain distinct from Enygma Public; Enygma Public must be described as a testnet pilot.
- Verify the architecture and claims against primary documentation, source code, deployed contracts, explorers, or reproducible tests.
- State where Rayls fits and where Canton/Ethereum may be better suited.
- Treat testnet behavior as testnet evidence, not proof of mainnet production behavior.

## 4. Comparison dimensions

1. Network model and participation
2. Transaction confidentiality and data visibility
3. Identity, permissions, and governance
4. Auditability and regulatory access
5. Smart-contract execution and developer model
6. Interoperability and connectivity
7. Settlement/finality and operational assumptions
8. Deployment model and institutional control
9. Maturity and evidence available
10. Limitations, dependencies, and trust assumptions

Each comparison cell must cite evidence or be marked **UNKNOWN / NOT VERIFIED**. Avoid false equivalence where the systems operate at different architectural layers.

## 5. Evidence classification

Use these labels consistently:

- **VERIFIED FACT** — directly supported by inspected primary evidence or reproducible observation.
- **OFFICIAL CLAIM** — asserted by a project/operator in official material but not independently verified.
- **INDEPENDENT OBSERVATION** — directly observed during a documented inspection or experiment; scope and environment must be stated.
- **INFERENCE** — reasoned conclusion from cited facts; label the reasoning.
- **UNKNOWN / NOT VERIFIED** — evidence is absent, inaccessible, ambiguous, or insufficient.
- **CONTRADICTION** — credible sources conflict; record both sides and do not silently choose one.

Every evidence item should record source URL, source type, retrieval/check date, relevant section/line/contract/transaction identifier, what it supports, limitations, and classification.

## 6. Source hierarchy

Prefer, in order:
1. Protocol specifications and official technical documentation
2. Source code and version-pinned repositories
3. Deployed contract addresses and block explorers
4. Official governance, network, or operator documentation
5. Technical papers and independently authored technical analysis
6. Reputable reporting for context only

Marketing pages may identify claims to investigate but should not be the sole evidence for technical conclusions.

## 7. Discoverability and AI-citation quality

This is an editorial quality objective, not a promise of indexing or citation.

- Make the article satisfy the search intent behind the exact question.
- Give a concise, qualified answer near the start.
- Use descriptive headings that correspond to real reader questions.
- Provide original comparison work and clearly scoped independent checks.
- Cite primary sources close to the claims they support.
- Include a transparent research methodology, evidence date, and limitations.
- Use descriptive links and a readable comparison table.
- Avoid keyword stuffing, repetitive headings, fabricated FAQs, and claims that AI systems will cite the article.
- Publish one canonical full article; cross-post only distinct summaries with a link to the canonical article.

## 8. Planned repository structure

- `README.md` — research overview and navigation
- `research/RESEARCH_PLAN.md` — this plan
- `research/DECISION_LOG.md` — scope and editorial decisions
- `sources/` — source register grouped by project/topic
- `evidence/` — claim-level evidence records and raw inspection notes
- `analysis/` — comparison matrix and synthesis
- `experiments/` — reproducible checks, screenshots, transactions, and contract inspection
- `drafts/` — article drafts and editorial revisions
- `publication/` — final publication URLs and discoverability checks

Only create a folder/file when it has actual content to hold; do not add empty directories.

## 9. Current status and blockers

- Repository access and initial setup verified.
- Legacy Ethereum Mainnet and Rayls Public Mainnet/Testnet RPC snapshots have been recovered and captured as PENDING REVIEW; they are not yet adjudicated technical findings.
- The legacy collector method has been inspected at a high level; explicit HTTP-status and JSON-RPC error validation were not present in the displayed collector.
- No Canton, Ethereum, or Rayls technical claims have yet been adjudicated as verified findings for this project.
- No comparison matrix has been populated with adjudicated findings.
- No independent experiment has been selected or completed.
- No article draft has been written.
- No indexing or AI-citation outcome can be claimed before publication and measurement.

## 10. Completion criteria

The research is ready for drafting only when:
- Key comparison claims have primary-source evidence.
- Facts, official claims, observations, inferences, unknowns, and contradictions are clearly separated.
- At least one original independent check is documented and reproducible or inspectable.
- Rayls product boundaries and environment limitations are accurately represented.
- The comparison explains fit by use case rather than asserting an unsupported universal winner.
- The evidence register and comparison matrix have been reviewed for missing citations.
