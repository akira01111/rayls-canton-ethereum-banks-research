# Research content review — 13 December 2026

**Repository:** `akira01111/rayls-canton-ethereum-banks-research`  
**Review branch:** `research/structured-findings-2026-12-13`  
**Scope:** All 19 finding records, master index, comparison matrix, source/evidence registers, reconciliation, and open questions.  
**Review type:** Source traceability and claim-scope review. Not a production security audit or independent transaction audit.

## Review standard

Each finding was checked for:
1. Correct platform/product and workflow.
2. Match between the claim and its listed source/evidence IDs.
3. Separation of observed source contents from interpretation.
4. Correct evidence classification and confidence.
5. Limitations on deployment, transaction, network identity and legal conclusions.
6. Linkage to unresolved questions.

No finding classification was upgraded as a result of this review.

## Finding-by-finding disposition

| Finding ID | Existing classification | Review disposition |
|---|---|---|
| FND-CAN-DISH-001 | OFFICIAL CLAIM | Retain. Canton/Digital Asset and LSEG announcements establish the stated repo/DiSH Cash example, not independent repo settlement or legal finality. |
| FND-CAN-DISH-002 | VERIFIED FACT (scoped to ICMA report contents) | Retain. ICMA report contents establish its description of DiSH Cash trust, prefunding and beneficial ownership, not legal enforceability or live balances. |
| FND-CAN-USDCX-001 | VERIFIED FACT (scoped to Circle Developer Terms) | Retain. Circle xReserve terms are general terms; Canton-specific USDCx holder/redemption rights remain unverified. |
| FND-CAN-SG-CIP-0115-001 | VERIFIED FACT (scoped to proposal text) | Retain. Deliverables 1, 3 and 5 are distinct criteria; proposal text is not completion evidence. |
| FND-CAN-SG-COLLATERAL-001 | OFFICIAL CLAIM | Corrected scope. SG reports collateral acceptance “on Canton”; the evidence does not independently identify Canton Mainnet or satisfy the production-Mainnet element of CIP-0115. |
| FND-CAN-SG-COLLATERAL-DUPLICATE-001 | UNKNOWN / NOT VERIFIED | Retain. July/November disclosure identity remains unresolved without unique transaction IDs or official reconciliation. |
| FND-CAN-SG-CIP-0115-002 | OFFICIAL CLAIM (indexed notice excerpt) | Retain. Indexed excerpt records approval language and a weight-1 request; no transaction hash/value or independent Deliverable 5 proof. |
| FND-CAN-W3-PRIVACY-001 | VERIFIED FACT (scoped to official documentation) | Rewrote observation to distinguish encrypted transaction content from synchronizer-visible metadata. |
| FND-CAN-W3-AUDIT-001 | VERIFIED FACT (scoped to official documentation) | Added missing SRC-CAN-013. Clarified that observer/audit access is application-configured, not automatic regulator access. |
| FND-ETH-JPMD-001 | OFFICIAL CLAIM | Tightened platform description to Ethereum L1 as announced by J.P. Morgan; no chain identifier, contract or transfer independently inspected. Raw page stdout is withheld pending sensitivity review. |
| FND-ETH-USDC-001 | VERIFIED FACT (scoped to Circle Terms outside EEA) | Retain. Scope remains outside the EEA; Type A/Type B redemption terms are not a chain-specific transaction finding. |
| FND-ETH-NRWBANK-001 | OFFICIAL CLAIM | Corrected to issuer-reported public Ethereum and added Q-ETH-NRW-001; no transaction hash/chain ID was independently inspected. |
| FND-ETH-W3-TRANSPARENCY-001 | VERIFIED FACT (scoped to official documentation) | Rewrote observation and clarified that public addresses are pseudonymous, not legal identities by themselves. |
| FND-ETH-POS-FINALITY-001 | VERIFIED FACT (scoped to official documentation) | Rewrote question/observation; separated checkpoint protocol finality from legal bank settlement finality. |
| FND-RAY-W3-SOV-001 | VERIFIED FACT (scoped to official technical documentation) | Clarified the k=2–6 value as proof-circuit anonymity-set sizes, not validator count; preserved operator view/freeze distinction and open role ambiguity. |
| FND-RAY-W3-PUB-001 | VERIFIED FACT (scoped to official documentation) | Rewrote observation by actor and field. Kept testnet and no-value token limitation explicit. |
| FND-RAY-W3-CRYPTO-001 | VERIFIED FACT (scoped to official documentation) | Rewrote primitive mapping and limitations; avoided a blanket post-quantum claim. |
| FND-CROSS-ECB-PONTES-001 | OFFICIAL CLAIM | Added ECB 8 Dec presentation evidence. Clarified current T2 RTGS finality versus planned mid-2027 Eurosystem DLT finality. |
| FND-CROSS-DTCC-TOKENIZATION-001 | OFFICIAL CLAIM | Retain. DTCC product description is an official product claim, not independent legal advice, adoption or volume proof. |

## New source and evidence record

- **SRC-CROSS-003:** ECB presentation “Pontes in motion”, 8 Dec 2026.
- **CROSS-ECB-PONTES-ROADMAP-001:** curated observation note from the presentation.
- The ECB presentation distinguishes initial Pontes cash settlement from the planned mid-2027 introduction of settlement finality with tokenized central bank money in the Eurosystem DLT. The document review does not establish delivery of that planned enhancement or any specific transaction.

## Cross-cutting repository corrections

- Source Register: 38 IDs.
- Evidence Register: 18 records (14 research-related, 2 historical RPC, 2 tooling smoke tests).
- Added Q-ETH-NRW-001 (independent chain identity) and Q-CROSS-PONTES-001 (Pontes cash/finality/legal allocation).
- The ETH-JPMD raw HTML capture contains two client-side key-like configuration fields. Their status as public website configuration versus restricted credentials has not been classified. Its stdout remains outside GitHub until a security review confirms safe handling. No values are reproduced.

## Remaining blockers — not PR-ready yet

1. A 27-file import payload has been prepared: 10 complete Workflow 1–2 directories are cleared by the focused pattern screen; ETH-JPMD stdout remains withheld pending sensitivity classification.
2. ETH-JPMD stdout requires a sensitivity decision before any import.
3. No independent on-chain banking-workflow transaction was established by this review.
4. Q-CAN-SG-001 through Q-CAN-SG-003 remain open.
5. Q-W1-001, Q-W2-001, Q-W3-001, Q-RAY-001, Q-RAY-002, Q-ETH-NRW-001 and Q-CROSS-PONTES-001 remain open.
6. No production deployment, CTS key-access or auditor/regulator access test was performed.

## Review verdict

**Content corrections applied; not yet ready for PR promotion or merge.** The research structure and source traceability are improved, but raw-evidence migration, security classification, independent on-chain verification and open banking/legal questions remain outstanding.


## Post-review update — 13 December 2026

This addendum records changes made after the original content review above. It does not rewrite the historical review observations or upgrade any finding beyond the evidence described here.

1. **NRW.BANK raw evidence import completed.** Commit `54820fe` added the six ONCHAIN-002–007 folders (145 files) to the research branch. The six per-folder SHA-256 manifests passed in the integration worktree before commit, and the remote Git tree was checked for all 145 blobs. A fresh-checkout checksum rerun remains recommended before publication.
2. **Narrow Ethereum Mainnet observation now established.** The captured records report `chainId=0x1`, code at the report-identified SBC address at historical block `0x19359a5`, and a linked asset-transfer event/receipt sequence. This establishes the report-identified contract's Mainnet identity and observed activity at that address within the capture's scope. It does not prove that the transfer ID is the report's specific eWpG bond issuance, the Pontes cash leg, successful DvP or legal finality. Q-ETH-NRW-001 is therefore resolved narrowly; Q-W2-001 and Q-CROSS-PONTES-001 remain open.
3. **Additional indexed SG Tokenomics detail.** An expanded view of the official Tokenomics message index exposes the 9 Dec CIP-0115 / SG Forge USDCV-EURCV weight-1 release request and two Canton MainNet partyIDs with 71%/29% rate labels, plus lock/reward partyIDs. The direct topic page remains inaccessible to this review. No transaction hash, notional or transaction proof is exposed; Deliverable 5's qualifying >=USD 10m transaction remains unverified. See `SRC-CAN-011`, `CAN-SG-TOKENOMICS-OUTCOME-001` and `Q-CAN-SG-002`.
4. **Current register checkpoint:** the repository now records 40 source IDs, 24 evidence records and 20 findings. The 9 Dec Tokenomics item remains an indexed official notice, not transaction-level proof. The original `ETH-JPMD-001/stdout.txt` remains withheld pending security classification.

The original review verdict that the full comparison is not ready for promotion remains applicable: legal finality, like-for-like workflow evidence, SG transaction identity, production deployment controls and Rayls CTS/key-access boundaries are still unresolved.
