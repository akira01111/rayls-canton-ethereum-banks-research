# Open Questions and Verification Gaps

**Checkpoint:** 12 December 2026  
Open questions must be testable. Do not silently convert an unresolved issue into a conclusion.

## Priority queue

### Q-CAN-SG-001 — Is the November SG collateral disclosure a second transaction?
- **Project / area:** Canton, SG collateral milestone.
- **Why it matters:** Prevents double-counting collateral transactions and volume.
- **Known:** SG announced USD 10m tokenized U.S. Treasury collateral acceptance on 2 Nov 2026. Secondary reporting described an earlier July milestone.
- **Unknown:** Whether the two disclosures refer to the same underlying transaction.
- **Evidence checked:** CAN-SG-CANTONNEWS-001; CAN-SG-INDEXED-PDF-001.
- **Next step:** The exact URL is now recorded in SRC-CAN-010. Locate transaction IDs, the original Tokenomics outcome record or explicit SG confirmation to determine whether the disclosures describe one or two transactions.
- **Priority:** High. **Status:** Open.

### Q-CAN-SG-002 — What transaction evidence underlies the CIP-0115 USDCV/EURCV milestone approval?
- **Project / area:** Canton, SG Forge stablecoin activity.
- **Why it matters:** CIP-0115 Deliverable 5 requires a production Canton Mainnet transaction of at least USD 10m.
- **Known:** The 9 Dec Tokenomics Outcomes indexed excerpt records CIP-0115 approval language and a weight-1 release request related to SG Forge USDCV/EURCV deployment.
- **Unknown:** Transaction hash, value, participants, exact evidence reviewed and whether the indexed outcome explicitly identifies Deliverable 5.
- **Evidence checked:** CAN-SG-TOKENOMICS-OUTCOME-001; CAN-SG-CIP-0115-001.
- **Next step:** Obtain full message text or Tokenomics announcement archive, then find a public transaction/official record.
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
- **Known:** Primary documentation candidates are registered.
- **Unknown:** End-to-end, actor-by-actor visibility and access model across equivalent deployments.
- **Next step:** Reopen sources, document exact fields visible to each actor and test independently where possible.
- **Priority:** High. **Status:** Not started.

### Q-RAY-001 — Are CTS key custody and governance access boundaries independently enforced in a Rayls deployment?
- **Project / area:** Rayls Sovereign / Private Network / Enygma Sovereign.
- **Why it matters:** Architecture documents do not prove deployment-level isolation, RPC ACLs or secret-key custody.
- **Known:** Official documentation describes CTS, operator governance services and audit roles. Earlier code-review leads exist outside this repo's adjudicated findings.
- **Unknown:** Which workloads can access CTS, which RPC methods are client-identity-restricted, process isolation, mTLS rights and deployed key custody.
- **Next step:** Bring exact source-code revision and test artifacts into this repository; verify ACL and key-access paths.
- **Priority:** High. **Status:** Not started.

## Resolution rule

Close a question only when the evidence and scope are explicit. Link any resulting adjudicated finding in FINDINGS_LOG.md. Missing evidence stays UNKNOWN / NOT VERIFIED.
