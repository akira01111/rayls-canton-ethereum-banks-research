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

## Workflow assessments

**Workflow 1:** Evidence supports Canton-linked repo and commercial-bank cash examples, plus an official JPMD launch announcement on Ethereum. It does not establish a like-for-like independently verified interbank settlement comparison. Legal finality, insolvency treatment, liquidity backstops, default waterfalls and matched interbank records remain unresolved.

**Workflow 2:** Evidence spans repo, collateral acceptance, tokenized bond issuance and central-bank cash settlement across different lifecycle stages. This is not a like-for-like comparison of every lifecycle control. SG collateral acceptance is not repo completion. CIP-0115 stablecoin milestone approval is separate from collateral and repo milestones.

## Not yet adjudicated

- Workflow 3: confidential institutional payments and asset transfers.
- All 13 cross-platform technical dimensions.
- Rayls-specific findings for this banking comparison. Rayls sources are registered, but official descriptions alone do not prove deployment behavior.
