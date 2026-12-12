# Adjudicated Findings

**Checkpoint:** 12 December 2026. This log separates what a source states from independently verified real-world behavior.

## Classification

- **VERIFIED FACT:** Inspected artifact/document contents are verified within their stated scope; this does not automatically prove legal effect or live system behavior.
- **OFFICIAL CLAIM:** An institution, project, issuer, operator or regulator states that something happened or is available; underlying behavior has not been independently tested here.
- **INDEPENDENT OBSERVATION:** Directly observed through a reproducible transaction, contract, RPC, source-code or other test.
- **INFERENCE:** Reasoned interpretation from linked premises.
- **UNKNOWN / NOT VERIFIED:** Evidence is absent, inaccessible, ambiguous or insufficient.
- **CONTRADICTION:** Credible sources conflict and the conflict remains open.

## Workflow 1 — Wholesale interbank payments and settlement

### FND-CAN-DISH-001 — Canton working group announced tokenized Gilt intraday repo using DiSH Cash
- **Classification:** OFFICIAL CLAIM
- **Statement:** Canton / Digital Asset announced a fourth working-group transaction set on 24 Feb 2026, including a cross-border intraday repo using tokenized Gilts and a first cross-currency tokenized Gilt repo against non-GBP tokenized deposits. LSEG described the Gilt repo as using DiSH Cash.
- **Scope:** Canton Network; LSEG DiSH cash leg; intraday repo.
- **Evidence:** CAN-DISH-PR-001. **Sources:** SRC-CAN-006.
- **Direct support:** Official announcement and participant statements identify the activity and DiSH Cash as cash leg.
- **Interpretation:** Concrete Canton-linked institutional repo example; not evidence that every Canton transaction uses DiSH or that Canton itself issues the cash.
- **Limitations:** No transaction hash, public ledger record, executed GMRA/trust deed, participant confirmation or independent legal-finality evidence inspected.
- **Confidence:** Medium for what was announced; low for independently established settlement/legal outcomes.
- **Adjudicated:** 2026-12-12.
- **Banking implication:** Relevant to tokenized cash and intraday repo, but insufficient alone to compare finality or risk allocation with Ethereum.

### FND-CAN-DISH-002 — ICMA describes DiSH Cash using commercial-bank deposits and a trust structure
- **Classification:** VERIFIED FACT (scoped to ICMA report contents)
- **Statement:** ICMA's June 2026 DLT and repo, Part I, Annex IV p.58, describes DiSH Cash using commercial-bank deposits through a trust account, depositor prefunding and beneficial ownership.
- **Scope:** LSEG DiSH cash leg as described by ICMA.
- **Evidence:** CAN-DISH-ICMA-001. **Sources:** SRC-CAN-005.
- **Direct support:** The report's description of trust account, prefunding and beneficial ownership.
- **Interpretation:** The cash leg is associated with commercial-bank money/deposit claims; it is not central-bank-money settlement.
- **Limitations:** Verifies the report's contents, not legal enforceability, current balances, live system state or each depositor's contractual rights.
- **Confidence:** High as a statement about the report; lower for extrapolation.
- **Adjudicated:** 2026-12-12.
- **Banking implication:** Evaluate settlement-asset quality and legal structure separately from ledger technology.

### FND-ETH-JPMD-001 — J.P. Morgan announced JPMD availability on Ethereum L1
- **Classification:** OFFICIAL CLAIM
- **Statement:** On 19 Oct 2026, Kinexys by J.P. Morgan announced JPM Coin (JPMD), a USD-denominated deposit token, had been brought to Ethereum Layer 1 and was available to J.P. Morgan institutional clients.
- **Scope:** Ethereum Mainnet; issuer-bank deposit token.
- **Evidence:** ETH-JPMD-001. **Sources:** SRC-ETH-008.
- **Direct support:** J.P. Morgan's announcement of the Ethereum L1 expansion and stated institutional availability.
- **Interpretation:** An institutional bank-deposit-token example using a public base layer.
- **Limitations:** No contract address, supply, on-chain transfer, interbank settlement record, deposit agreement or redemption terms independently inspected.
- **Confidence:** Medium for official launch claim; low for independently verified usage.
- **Adjudicated:** 2026-12-12.
- **Banking implication:** Relevant to an institution-controlled cash instrument on a public chain; legal rights and operating scope need separate review.

### FND-CAN-USDCX-001 — Circle xReserve terms allocate partner-token responsibility to the partner
- **Classification:** VERIFIED FACT (scoped to Circle Developer Terms)
- **Statement:** Circle's xReserve Developer Terms state Circle does not take custody, possession or control of USDC deposited in the xReserve smart-contract wallet. The xReserve partner operates the partner-chain minting contracts; the partner-minted token is not issued by or redeemable with Circle.
- **Scope:** General Circle xReserve framework; possible relevance to Canton USDCx.
- **Evidence:** CAN-USDCX-TERMS-001. **Sources:** SRC-CAN-007.
- **Direct support:** Published Circle Developer Terms.
- **Interpretation:** The partner-token issuer and its holder/redemption terms must be identified separately.
- **Limitations:** No Canton-specific USDCx issuer agreement, contract, holder terms or redemption route independently inspected.
- **Confidence:** High for terms text; low for applying them to a token without its own agreements.
- **Adjudicated:** 2026-12-12.
- **Banking implication:** Distinguish issuer, reserve custodian, mint operator and redemption obligor.

### FND-ETH-USDC-001 — Circle outside-EEA USDC Terms distinguish direct redemption by customer type
- **Classification:** VERIFIED FACT (scoped to Circle Terms outside EEA)
- **Statement:** Circle's USDC Terms last updated 15 Oct 2026 distinguish User Type A (Circle Mint account) and User Type B (holder without a Circle Mint account). The terms say Type B may not redeem USDC with Circle unless and until opening a Circle Mint account; direct redemption is tied to qualifying Circle Mint access.
- **Scope:** Circle-issued USDC; holders outside the European Economic Area.
- **Evidence:** ETH-USDC-TERMS-001. **Sources:** SRC-ETH-009.
- **Direct support:** Published terms for the stated jurisdiction and user categories.
- **Interpretation:** Holding USDC does not automatically give every holder a direct contractual redemption route with Circle.
- **Limitations:** EEA holders are directed to separate terms/white-paper material. Do not generalize to the EEA or every jurisdiction.
- **Confidence:** High for the published terms and explicit scope.
- **Adjudicated:** 2026-12-12.
- **Banking implication:** Separate token transferability from direct issuer redemption rights.

## Workflow 2 — Tokenized assets and collateral lifecycle

### FND-CAN-SG-CIP-0115-001 — CIP-0115 separates collateral, repo and stablecoin milestones
- **Classification:** VERIFIED FACT (scoped to proposal text)
- **Statement:** Approved CIP-0115 (27 Apr 2026) sets distinct milestones: (1) at least one production Canton Mainnet collateral transaction of at least USD 10m; (3) separate U.S. Treasury repo activity with SG Global Markets acting as agent and as principal, each with a minimum USD 10m condition; and (5) at least one production Canton Mainnet transaction of at least USD 10m using EURCV or USDCV by 31 Dec 2026.
- **Scope:** Canton Foundation governance proposal for SG milestones.
- **Evidence:** CAN-SG-CIP-0115-001. **Sources:** SRC-CAN-009.
- **Direct support:** Proposal deliverables and acceptance criteria.
- **Interpretation:** Collateral acceptance, agent/principal repo and stablecoin activity are different milestones; completion of one is not proof of another.
- **Limitations:** Proposal criteria do not prove milestone completion.
- **Confidence:** High for proposal text.
- **Adjudicated:** 2026-12-12.
- **Banking implication:** Track lifecycle stages separately; do not conflate eligible collateral with executed repo.

### FND-CAN-SG-COLLATERAL-001 — Société Générale announced USD 10m tokenized U.S. Treasury collateral acceptance on Canton
- **Classification:** OFFICIAL CLAIM
- **Statement:** SG's 2 Nov 2026 press release says its Prime Services & Clearing division completed a controlled transaction accepting USD 10m in tokenized U.S. Treasuries as eligible collateral on Canton, using assets tokenized through the soft launch of DTCC's Tokenization Service.
- **Scope:** Canton Mainnet collateral acceptance; SG Prime Services & Clearing; DTCC-tokenized U.S. Treasuries.
- **Evidence:** CAN-SG-INDEXED-PDF-001. **Sources:** SRC-CAN-008.
- **Direct support:** Official PDF text says the transaction was completed and reflected in SG's existing back-office and collateral systems.
- **Interpretation:** Official report of collateral acceptance and operational integration; not itself a repo or full collateral lifecycle demonstration.
- **Limitations:** Original PDF bytes were not preserved in the earlier capture; direct curl returned HTTP 404. Indexed official PDF text was later inspected for pages 1–2. No tx hash, custody record or independent counterparty confirmation inspected. The release describes recurring movements and agency/principal repo as future plans subject to approvals/framework development.
- **Confidence:** Medium for the announced event; low for independent transaction verification.
- **Adjudicated:** 2026-12-12.
- **Banking implication:** Supports one official collateral-acceptance milestone; do not infer repo completion, recurring volume, substitution or release.

### FND-CAN-SG-COLLATERAL-DUPLICATE-001 — Whether July and November SG collateral disclosures describe separate transactions remains unresolved
- **Classification:** UNKNOWN / NOT VERIFIED
- **Statement:** A secondary CantonNews report described an earlier SG collateral milestone with a 15 July delivery date and 30 Sep Tokenomics approval. The 2 Nov SG press release does not establish whether its USD 10m transaction is separate from that earlier milestone.
- **Scope:** Canton / SG collateral milestones.
- **Evidence:** CAN-SG-CANTONNEWS-001; CAN-SG-INDEXED-PDF-001. **Sources:** SRC-CAN-010; SRC-CAN-008.
- **Direct support:** Two disclosures with different reported dates, as represented in the local secondary-source capture and official release.
- **Interpretation:** Do not count two distinct USD 10m transactions without transaction identifiers or explicit official confirmation.
- **Limitations:** The exact CantonNews URL is recorded in SRC-CAN-010; this remains secondary reporting. No unique transaction IDs were inspected, and the July/November duplicate question remains UNKNOWN.
- **Confidence:** High that duplication is unresolved; no conclusion on whether disclosures describe the same event.
- **Adjudicated:** 2026-12-12.
- **Banking implication:** Do not double-count collateral milestones in deployment or volume claims.

### FND-ETH-NRWBANK-001 — NRW.BANK announced an eWpG bond on Ethereum with Pontes cash settlement
- **Classification:** OFFICIAL CLAIM
- **Statement:** NRW.BANK and DZ BANK announced on 17 Nov 2026 that DZ BANK invested in a tokenized NRW.BANK security under the German eWpG on public Ethereum. Payment was made in central bank money through Pontes using DvP.
- **Scope:** Ethereum Mainnet asset ledger; Pontes as external central-bank-money cash settlement infrastructure.
- **Evidence:** ETH-NRWBANK-PONTES-001. **Sources:** SRC-ETH-010.
- **Direct support:** Official announcement and transaction report identify Ethereum for the bond and Pontes for the central-bank-money payment leg.
- **Interpretation:** Tokenized bond issuance/purchase with external central-bank-money settlement; not Ethereum-native central-bank money.
- **Limitations:** No tx hash, contract address, Pontes settlement record or legal agreement independently inspected.
- **Confidence:** Medium for announced structure; low for independent settlement-record verification.
- **Adjudicated:** 2026-12-12.
- **Banking implication:** Compare the asset ledger and cash settlement rail separately; Pontes is not an Ethereum feature.

### FND-CROSS-ECB-PONTES-001 — ECB describes Pontes as central-bank-money settlement for tokenized assets
- **Classification:** OFFICIAL CLAIM
- **Statement:** The ECB's 21 Sep 2026 announcement says the Eurosystem launched Pontes to enable wholesale transactions in tokenized assets to settle in central bank money.
- **Scope:** Eurosystem settlement infrastructure used alongside external DLT asset ledgers.
- **Evidence:** CROSS-ECB-PONTES-001. **Sources:** SRC-CROSS-001.
- **Direct support:** ECB description of Pontes and stated purpose.
- **Interpretation:** Pontes provides a central-bank-money settlement route; it is not an Ethereum feature.
- **Limitations:** No individual Pontes settlement record or detailed operating agreement independently inspected.
- **Confidence:** High for announcement; low for transaction-level inference.
- **Adjudicated:** 2026-12-12.
- **Banking implication:** Settlement asset and infrastructure are distinct from the asset ledger.

### FND-CROSS-DTCC-TOKENIZATION-001 — DTCC describes DTC-issued tokens as representing the rights of underlying securities
- **Classification:** OFFICIAL CLAIM
- **Statement:** DTCC documentation says DTC-issued tokens are designed to represent the same legal rights, economic interests and investor protections as underlying securities, with tokens backed by securities held at DTC.
- **Scope:** DTCC Tokenization Service product description; Canton and DTCC's own private Hyperledger Besu network are among initial integrations.
- **Evidence:** CROSS-DTCC-TOKENIZATION-001. **Sources:** SRC-CROSS-002.
- **Direct support:** DTCC public description of backing, rights and controls.
- **Interpretation:** A bridge between traditional DTC-held securities and approved blockchain environments. Private Besu is not Ethereum Mainnet.
- **Limitations:** Product documentation is not independent legal advice, proof of adoption or proof of Ethereum Mainnet deployment.
- **Confidence:** Medium for product statements; low for generalized legal conclusions.
- **Adjudicated:** 2026-12-12.
- **Banking implication:** Legal asset rights and custody depend on issuance/depository arrangements, not only token representation.

### FND-CAN-SG-CIP-0115-002 — Tokenomics outcome notice records an approved CIP-0115 milestone relating to SG Forge USDCV/EURCV
- **Classification:** OFFICIAL CLAIM (indexed notice excerpt)
- **Statement:** An item titled “Tokenomics Outcomes - Dec 9th 2026” includes CIP-0115 in a section stating that CIP milestones were reviewed and approved complete. Its indexed excerpt records a weight-1 release request relating to SG Forge deploying USDCV and EURCV on Canton.
- **Scope:** Canton governance / Tokenomics Working Group milestone outcome.
- **Evidence:** CAN-SG-TOKENOMICS-OUTCOME-001. **Sources:** SRC-CAN-011; SRC-CAN-009.
- **Direct support:** Indexed public mailing-list excerpt shows approval language and the weight-1 request.
- **Interpretation:** Weight 1 is consistent with CIP-0115 Deliverable 5, which carries +1 weight and requires a qualifying production transaction. This is an interpretation of proposal and outcome wording, not transaction-level verification.
- **Limitations:** Mailing-list page could not be opened directly; only indexed excerpt was available. No tx hash, amount, participant confirmation or proof details surfaced. Do not claim independent verification of the qualifying USD 10m transaction; this is not evidence of repo or collateral completion.
- **Confidence:** Medium for existence/content of indexed official notice; low for underlying transaction details.
- **Adjudicated:** 2026-12-12.
- **Banking implication:** Record the official milestone outcome separately while leaving underlying transaction proof unresolved.

## Workflow 3 — Confidential institutional payments and asset transfers

### FND-CAN-W3-PRIVACY-001 — Canton documents sub-transaction privacy with synchronizer-visible routing metadata
- **Classification:** VERIFIED FACT (scoped to official documentation)
- **Statement:** Canton transactions are decomposed into views delivered to participant nodes entitled to see them under the stakeholder/party model. The AppDev comparison lists synchronizer-visible routing/ordering metadata including message sizes, timestamps, confirmation results, validator IDs and party IDs.
- **Scope:** Canton Network protocol/application privacy design.
- **Evidence:** W3-PRIMARY-DOCS-001. **Sources:** SRC-CAN-012; SRC-CAN-013.
- **Interpretation:** Canton offers stakeholder-scoped content privacy, not invisibility of all network metadata.
- **Limitations:** No bank deployment, Daml templates, topology or operator configuration was inspected.
- **Confidence:** High for documentation contents; not an independent production assessment.
- **Adjudicated:** 2026-12-12.
- **Banking implication:** Compare confidentiality by actor and field, not only “private/public”.

### FND-CAN-W3-AUDIT-001 — Canton supports application-configured observer and selective audit patterns
- **Classification:** VERIFIED FACT (scoped to official documentation)
- **Statement:** Canton illustrates an auditor declared as a Daml observer and non-consuming audit choices returning selected information. It also describes audit-trail contracts/time-bounded access. Observer access is application-configured, not an automatic global regulator role; divulgence can reveal contracts to transaction stakeholders when fetched/used.
- **Scope:** Canton Daml application visibility and audit patterns.
- **Evidence:** W3-PRIMARY-DOCS-001. **Source:** SRC-CAN-012.
- **Interpretation:** Canton can support controlled read-only-style audit visibility; scope depends on the Daml model and workflow.
- **Limitations:** Design pattern only; no particular bank/regulator deployment verified.
- **Confidence:** High for documented patterns.
- **Adjudicated:** 2026-12-12.
- **Banking implication:** Define audit scope, authority, retention and revocation in application/governance design.

### FND-ETH-W3-TRANSPARENCY-001 — Ethereum Mainnet standard transactions expose sender, recipient, value and input data
- **Classification:** VERIFIED FACT (scoped to official documentation)
- **Statement:** Ethereum transaction docs identify fields including `from`, `to`, signature, nonce, value, optional input data and fee parameters, and describe transaction broadcast/state propagation. The privacy roadmap treats private reads/writes as ongoing priorities; it does not establish native confidentiality for ordinary Mainnet transactions.
- **Scope:** Ethereum Mainnet base-layer transaction/state model.
- **Evidence:** W3-PRIMARY-DOCS-001. **Sources:** SRC-ETH-001; SRC-ETH-006; SRC-ETH-007.
- **Interpretation:** Mainnet provides public transaction/state inspection by default; privacy systems must be assessed separately.
- **Limitations:** Base layer only, not every wallet, private order flow, L2 or application.
- **Confidence:** High for standard L1 transaction structure.
- **Adjudicated:** 2026-12-12.
- **Banking implication:** Assess which transaction/state information becomes publicly observable.

### FND-RAY-W3-SOV-001 — Enygma Sovereign gives the Private Network operator cross-Hub visibility and separate control powers
- **Classification:** VERIFIED FACT (scoped to official technical documentation)
- **Statement:** Hub validators/members see metadata such as participant set (up to six), commitments, nullifiers, encrypted messages, token/time and mint/burn amount/participant; docs say they do not see ordinary transfer amounts, balances, receiver or sending wallet. The Private Network operator's Governance services hold an operator view secret key and decrypt cross-Hub traffic, including sender/receiver/amount, DvP terms and arbitrary inter-chain payloads. Same-institution activity that never reaches the Hub is outside this view.
- **Scope:** Enygma Sovereign across Rayls Sovereign chains connected by a Private Network Hub.
- **Evidence:** W3-PRIMARY-DOCS-001. **Sources:** SRC-RAY-008; SRC-RAY-009; SRC-RAY-010.
- **Interpretation:** Ordinary transfer details are hidden from peer members, but not from the operator/auditor for cross-Hub activity. Reading is distinct from spending; token freezing is a separate Hub permission.
- **Limitations:** No production configuration/live Hub traffic inspected. Product-level designated-regulator/selective-audit wording differs from the operating guide's operator-is-auditor/no-scoped-key description. See Q-RAY-002.
- **Confidence:** High for current docs; production behavior unverified.
- **Adjudicated:** 2026-12-12.
- **Banking implication:** Assess Hub operator visibility and separately assess freeze permissions.

### FND-RAY-W3-PUB-001 — Enygma Public testnet shields payment details from public observers but not its deployment auditor
- **Classification:** VERIFIED FACT (scoped to official documentation)
- **Statement:** Enygma Public is documented as live on Rayls Public Chain testnet with test tokens of no value. Public observers see registration details, shield/unshield address-token-amount events and shielded-payment metadata (relayer, gas, nullifiers, encrypted commitments), but not sender/recipient/amount of a shielded payment. The deployment auditor can decrypt every shielded payment; Rayls is the testnet auditor.
- **Scope:** Enygma Public testnet, not Enygma Sovereign.
- **Evidence:** W3-PRIMARY-DOCS-001. **Sources:** SRC-RAY-005; SRC-RAY-006.
- **Interpretation:** “Shielded from the public, not from the auditor” describes this documented testnet boundary.
- **Limitations:** Testnet only; tokens have no value. Auditor can read but cannot spend/move funds or freeze/pause/block under documented contracts. No independent transaction or production deployment inspected.
- **Confidence:** High for testnet documentation; no production conclusion.
- **Adjudicated:** 2026-12-12.
- **Banking implication:** Design reference, not production institutional settlement evidence.

### FND-RAY-W3-CRYPTO-001 — Enygma's post-quantum properties apply to selected primitives, not its entire cryptographic stack
- **Classification:** VERIFIED FACT (scoped to official documentation)
- **Statement:** Rayls maps ML-KEM-768 to view keys/key agreement and AES-256-GCM/HKDF-SHA3-256 to message/DvP encryption. It identifies Groth16 proofs over BN254 and Pedersen commitments over Baby Jubjub and says these proof/commitment components are not resistant to a sufficiently large quantum computer. Open-source single-party setup keys are development/testing material; production should use a multi-party ceremony.
- **Scope:** Enygma cryptographic design in Rayls docs.
- **Evidence:** W3-PRIMARY-DOCS-001. **Source:** SRC-RAY-011.
- **Interpretation:** ML-KEM-768 applies to specific key-agreement/view-key functions; it does not make every proof, commitment or system component post-quantum.
- **Limitations:** Documentation review, not independent crypto audit, formal verification or production setup review.
- **Confidence:** High for docs' primitive mapping/caveats.
- **Adjudicated:** 2026-12-12.
- **Banking implication:** Describe each primitive and role; avoid blanket post-quantum claims.



## Cross-cutting technical finding — Ethereum consensus finality

### FND-ETH-POS-FINALITY-001 — Ethereum PoS finalized checkpoints have economic finality, not merely probabilistic confirmation
- **Classification:** VERIFIED FACT (scoped to official documentation)
- **Statement:** Ethereum PoS finality uses checkpoint pairs supported by votes representing at least two-thirds of staked ETH. The docs say reverting finalized history would require at least one-third of staked ETH to be slashed.
- **Scope:** Ethereum Mainnet Proof-of-Stake consensus finality.
- **Evidence:** W3-PRIMARY-DOCS-001. **Source:** SRC-ETH-011.
- **Interpretation:** Calling Ethereum finality simply “probabilistic” is incomplete; distinguish ordinary block inclusion from finalized checkpoint status.
- **Limitations:** Protocol finality is not legal discharge of a bank obligation, external cash-leg finality, asset redemption or insolvency treatment.
- **Confidence:** High for the documented consensus rule.
- **Adjudicated:** 2026-12-12.
- **Banking implication:** State whether analysis discusses inclusion, protocol finality or legally final settlement.

## Workflow assessments

**Workflow 1:** Evidence supports Canton-linked repo and commercial-bank cash examples, plus an official JPMD launch announcement on Ethereum. It does not establish a like-for-like independently verified interbank settlement comparison. Legal finality, insolvency treatment, liquidity backstops, default waterfalls and matched interbank records remain unresolved. Ethereum PoS checkpoint finality is clarified in FND-ETH-POS-FINALITY-001; this does not establish legal settlement finality.

**Workflow 2:** Evidence spans repo, collateral acceptance, tokenized bond issuance and central-bank cash settlement across different lifecycle stages. This is not a like-for-like comparison of every lifecycle control. SG collateral acceptance is not repo completion. CIP-0115 stablecoin milestone approval is separate from collateral and repo milestones.

**Workflow 3:** Official-document findings cover Canton sub-transaction privacy/audit patterns, Ethereum Mainnet transaction transparency, and the distinct Rayls Enygma Sovereign / Enygma Public visibility and auditor models. This is documentation-level adjudication, not production deployment or transaction-level verification. The Rayls auditor role difference remains open.

## Not yet adjudicated

- Deployment-specific Workflow 3 behavior: production Daml observer/audit configuration, actual Canton metadata exposure, Rayls CTS/key custody/ACLs, regulator access arrangements and independent contract/transaction checks.
- All 13 cross-platform technical dimensions remain partially open. Documentation-backed entries have been added for dimensions 2, 3, 6, 9, 11 and 12; these dimensions are not closed end-to-end.
- Rayls production deployment evidence and exact regulator/operator role configuration remain unverified.
