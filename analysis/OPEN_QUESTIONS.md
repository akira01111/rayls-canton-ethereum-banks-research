# Open Questions and Verification Gaps

**Checkpoint:** 13 December 2026 (reviewed and expanded)  
Open questions must be testable. Do not silently convert an unresolved issue into a conclusion.

## Priority queue

### Q-CAN-SG-001 — Is the November SG collateral disclosure a second transaction?
- **Project / area:** Canton, SG collateral milestone.
- **Why it matters:** Prevents double-counting collateral transactions and volume.
- **Known:** The 30 Sep Tokenomics outcome records CIP-0115 Milestone #1 as completed, approved 27 Apr 2026, with delivery date 15 Jul 2026. The 21 Oct outcome refers to that same completed milestone and records two-entity confirmation of its Canton Coin allocation values and submission for on-chain approval/distribution. SG separately announced a USD 10m collateral-acceptance transaction on 2 Nov 2026.
- **Unknown:** Whether the 2 Nov press-release disclosure describes the same underlying collateral transaction as the July-delivery CIP-0115 milestone or a separate transaction. The 30 Sep and 21 Oct notices themselves are not two separate collateral transactions.
- **Evidence checked:** CAN-SG-CANTONNEWS-001; CAN-SG-INDEXED-PDF-001. **Sources:** SRC-CAN-008, SRC-CAN-009, SRC-CAN-010, SRC-CAN-014, SRC-CAN-015.
- **Next step:** Obtain a unique transaction identifier or explicit SG/Canton confirmation linking or distinguishing the July-delivery milestone and the 2 Nov press-release transaction. Keep the classification UNKNOWN until then.
- **Priority:** High. **Status:** Open.

### Q-CAN-SG-002 — What transaction evidence underlies the CIP-0115 USDCV/EURCV milestone approval?
- **Project / area:** Canton, SG Forge stablecoin activity.
- **Why it matters:** CIP-0115 Deliverable 5 requires a production Canton Mainnet transaction of at least USD 10m.
- **Known:** The 9 Dec Tokenomics Outcomes indexed notice places CIP-0115 under milestones reviewed and approved complete and records a weight-1 release request for SG Forge USDCV/EURCV deployment. A separate expanded view of the official group's message index exposes two Canton MainNet partyIDs labelled with 71% and 29% rate splits, plus lock/reward partyIDs. These are official notice/index details, not independent transfer observations.
- **Unknown:** Transaction hash, transfer record, notional/value, specific transaction participants and evidence reviewed by Tokenomics. The indexed material does not establish that a production transaction of at least USD 10m occurred or independently confirm that Deliverable 5's transaction criterion was satisfied.
- **Evidence checked:** CAN-SG-TOKENOMICS-OUTCOME-001; CIP-0115; SRC-CAN-011.
- **Next step:** Obtain a durable copy of the full message, then match the listed MainNet partyIDs to transaction-level records and verify the transaction value against Deliverable 5.
- **Priority:** High. **Status:** Open.

### Q-CAN-SG-003 — Have SG's agency and principal repo milestones been completed?
- **Project / area:** Canton, SG Prime Services repo.
- **Why it matters:** Collateral acceptance alone does not prove repo activity.
- **Known:** CIP-0115 defines agency and principal repo milestones separately. The 2 Nov SG release describes them as future areas to explore.
- **Unknown:** Whether either production repo milestone has subsequently completed and been approved.
- **Evidence checked:** CAN-SG-CIP-0115-001; CAN-SG-INDEXED-PDF-001.
- **Next step:** Search Tokenomics outcomes and official SG releases for separate agency/principal milestone approval and qualifying transaction evidence.
- **Priority:** High. **Status:** Open.

### Q-W1-001 — What are the legal finality, insolvency and default arrangements for the compared cash legs?
- **Project / area:** Canton DiSH, JPMD, USDC/USDCx.
- **Why it matters:** A token transfer does not by itself establish final discharge of an interbank obligation.
- **Known:** Official/documentary examples are recorded in Findings Log.
- **Unknown:** Executed legal agreements, default waterfall, insolvency treatment, liquidity backstop and settlement-record evidence.
- **Next step:** Obtain instrument terms, trust/deposit agreements, repo documentation and system rules.
- **Priority:** High. **Status:** Open.

### Q-W2-001 — Are the Canton and Ethereum asset examples comparable across the full collateral lifecycle?
- **Project / area:** Canton collateral and Ethereum eWpG bond.
- **Why it matters:** Current examples describe different lifecycle stages.
- **Known:** SG collateral acceptance on Canton; NRW.BANK tokenized bond on Ethereum with Pontes cash settlement.
- **Unknown:** Matched evidence for issuance, custody, eligibility, encumbrance, substitution, release and asset servicing on both systems.
- **Next step:** Build stage-by-stage evidence table without treating the examples as equivalent.
- **Priority:** High. **Status:** Open.

### Q-W3-001 — What does each actor see in confidential institutional transfers?
- **Project / area:** Canton, Ethereum Mainnet and Rayls components.
- **Why it matters:** Bank confidentiality requirements depend on visibility to counterparties, operators, validators, auditors and regulators.
- **Known:** Official documentation has been reviewed for Canton sub-transaction views and observer/audit patterns; Ethereum Mainnet transaction transparency/PoS finality; Rayls Enygma Sovereign operator visibility/freeze powers; and Enygma Public auditor visibility/testnet status. See W3-PRIMARY-DOCS-001 and related findings.
- **Unknown:** Production Daml observer/audit settings and divulgence paths; deployment metadata exposure; legal authority and regulator onboarding; production CTS/key custody/RPC ACLs; independent transaction/contract evidence; production Enygma Public status.
- **Next step:** Inspect deployment/source-code artifacts and perform reproducible actor-by-actor tests where possible. Keep claims at documentation level until then.
- **Evidence checked:** W3-PRIMARY-DOCS-001.
- **Priority:** High. **Status:** Partially adjudicated; remains open.

### Q-RAY-001 — Are CTS key custody and governance access boundaries independently enforced in a Rayls deployment?
- **Project / area:** Rayls Sovereign / Private Network / Enygma Sovereign.
- **Why it matters:** Architecture documents do not prove deployment-level isolation, RPC ACLs or secret-key custody.
- **Known:** Official documentation describes CTS, operator governance services and audit roles. Earlier code-review leads exist outside this repo's adjudicated findings.
- **Unknown:** Which workloads can access CTS, which RPC methods are client-identity-restricted, process isolation, mTLS rights and deployed key custody.
- **Next step:** Bring exact source-code revision and test artifacts into this repository; verify ACL and key-access paths.
- **Priority:** High. **Status:** Not started.

### Q-RAY-002 — Does the Private Network Auditor View provide a separate or scoped regulator role in the current implementation?
- **Project / area:** Rayls Sovereign / Enygma Sovereign / Rayls Private Network.
- **Why it matters:** Institutions need to know whether a regulator is an independent auditor with restricted read access, or whether access is mediated through the network operator with network-wide visibility.
- **Known:** The Rayls Sovereign overview describes a designated Private Network Auditor, usually a regulator, and selective audit. The specific operating guide says the operator itself registers as Auditor, institutions encrypt view keys to the operator, and no separate auditor key or scoped access is described.
- **Unknown:** Whether production adds a separate regulatory path beyond the documented implementation, or whether external auditors receive operator-mediated access/distinct credentials.
- **Next step:** Inspect contract/source-code and deployment configuration; obtain operator/regulator procedure evidence. Do not infer separate scoped keys from product-level “selective audit” wording.
- **Evidence checked:** W3-PRIMARY-DOCS-001. **Sources:** SRC-RAY-009; SRC-RAY-010.
- **Priority:** High. **Status:** Open.



## Resolution rule

Close a question only when the evidence and scope are explicit. Link any resulting adjudicated finding in FINDINGS_LOG.md. Missing evidence stays UNKNOWN / NOT VERIFIED.


## Finding-record navigation

- [Canton](findings/canton/README.md)
- [Ethereum Mainnet](findings/ethereum/README.md)
- [Rayls](findings/rayls/README.md)
- [Cross-platform infrastructure](findings/cross-platform/README.md)

The migration does not close or downgrade any open question.


### Q-ETH-NRW-001 — Can the NRW.BANK / DZ BANK report-identified SBC be independently identified on Ethereum Mainnet?

- **Project / area:** Ethereum, NRW.BANK tokenized eWpG bond.
- **Why it matters:** The official report describes a public Ethereum asset leg; the research needed to match its named contract to Mainnet and inspect related activity.
- **Resolution:** **RESOLVED NARROWLY — report-identified SBC / Mainnet identity established.**
- **Known:** The DZ BANK report lists SBC `0x266F10C81500A5412160fDf9959F9c7D93268E94`. The researcher-recorded historical RPC capture reports `chainId=0x1` and code at that exact address at block `0x19359a5`. A linked transfer-ID event/receipt sequence was recorded in ONCHAIN-002–004, including `TransferKeyReleased(success=true)` and `TokenClaimed`.
- **Still unknown:** The dynamic `isin()` and other bond getter values were not resolved. The available evidence does not prove that the captured transfer ID is the specific eWpG bond issuance described in the report. No Pontes Direct RTGS Payment-XvP export, Correlation ID, T2 `Completed` record, settlement timestamp or deal-specific legal-finality evidence was captured.
- **Disposition:** Do not state that the NRW.BANK asset contract lacks a Mainnet identity check. The ONCHAIN-002–007 raw folders are committed in `54820fe` (145 files); the Mainnet identity question is resolved narrowly. Keep specific bond attribution, Pontes cash-leg settlement and legal finality open under Q-W2-001 and Q-CROSS-PONTES-001.
- **Evidence checked:** ETH-NRWBANK-PONTES-001; ETH-NRWBANK-ONCHAIN-002 through ETH-NRWBANK-ONCHAIN-007; SRC-ETH-010.
- **Priority:** Medium. **Status:** Resolved narrowly; broader DvP and legal questions remain open.

### Q-CROSS-PONTES-001 — How are cash settlement and finality divided between Pontes, T2 RTGS and the Eurosystem DLT?
- **Project / area:** ECB Pontes settlement infrastructure.
- **Why it matters:** Central-bank-money cash settlement is not the same question as finality in the DLT asset ledger or legal discharge of the full DvP obligation.
- **Known:** The ECB's 21 Sep 2026 launch announcement describes Pontes as enabling tokenized-asset transactions to settle in central bank money. Its 8 Dec 2026 presentation describes current settlement finality in T2 RTGS and plans finality with tokenized central bank money in the Eurosystem DLT for mid-2027.
- **Unknown:** The detailed legal/operational rulebook, participant-specific integration and how the finality model applies to individual asset-ledger transactions.
- **Next step:** Obtain Pontes operating documentation and a transaction-specific settlement record; re-check the ECB's mid-2027 enhancement after implementation rather than treating the roadmap as live.
- **Evidence checked:** CROSS-ECB-PONTES-001; CROSS-ECB-PONTES-ROADMAP-001; SRC-CROSS-001; SRC-CROSS-003.
- **Priority:** High. **Status:** Partially documented; remains open.
