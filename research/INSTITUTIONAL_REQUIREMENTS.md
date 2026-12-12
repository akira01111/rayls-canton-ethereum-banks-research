# Institutional Requirements Baseline

**Purpose:** Define what a bank may need from financial-market infrastructure before assessing whether Canton, Ethereum Mainnet or Rayls meets those requirements. This file is a requirements baseline, not a description of any platform and not a set of verified platform findings.

## How to use this baseline

- A requirement is a criterion to assess, not proof that a network has the capability.
- Distinguish legal/regulatory obligations from institutional policy and technical design preferences.
- The requirements may differ by jurisdiction, instrument, bank role, settlement model and customer segment.
- A requirement is satisfied only when there is evidence for the relevant product, deployment, legal agreement and operating procedure.
- Mark unsupported criteria UNKNOWN / NOT VERIFIED.

## Workflow 1 — Wholesale interbank payments and settlement

| Requirement area | Questions to answer |
|---|---|
| Legal settlement finality | What event constitutes final discharge of the payment obligation? Is it recognized under applicable law and system rules? |
| Settlement asset | Is the cash central-bank money, commercial-bank money, deposit token or stablecoin? Who owes redemption and under what terms? |
| Liquidity and credit | What prefunding, intraday credit, liquidity backstop and exposure limits exist? |
| Default and insolvency | What happens if a participant, issuer, custodian or operator fails? What rules govern close-out and settlement finality? |
| Participation and identity | Who may join, who acts for each institution, and how are authority and segregation of duties enforced? |
| Interoperability | Can institutions coordinate across currencies, jurisdictions, custodians and payment systems without introducing unacceptable bridge/counterparty risk? |
| Resilience | What are the outage, recovery, key-loss, cyber and third-party dependency arrangements? |
| Audit and evidence | Can the bank and authorized supervisors reconstruct payment intent, authorization, settlement and dispute history? |

## Workflow 2 — Tokenized assets and collateral lifecycle

| Requirement area | Questions to answer |
|---|---|
| Legal nature and ownership | Does the token represent a security, beneficial interest, claim or record of an off-chain asset? Where is legal title recorded? |
| Issuance and lifecycle | Who can mint, burn, cancel, freeze, transfer, re-register, service or redeem the asset? |
| Custody and control | Who holds the underlying security and controls the token? How do ledger state and custody records reconcile? |
| Eligibility and encumbrance | Who determines eligible collateral, haircuts, concentration limits and encumbrance? |
| Transfer, substitution and release | Can collateral be transferred, substituted, recalled and released with authoritative state updates? |
| Delivery-versus-payment | Are asset and cash legs atomic? If cash is external, what mechanism and legal rules link the legs? |
| Repo and financing | Are agency and principal repo roles supported? What master agreements, collateral schedules, margin and default arrangements apply? |
| Asset servicing | How are coupons, redemptions, corporate actions and disputed events processed? |
| Audit and reporting | Can parties reconstruct collateral positions, movements, eligibility, valuation and release? |

## Workflow 3 — Confidential institutional payments and asset transfers

| Requirement area | Questions to answer |
|---|---|
| Counterparty privacy | Which parties see sender, recipient, amount, token, balances, contract logic and metadata? |
| Operator visibility | Can node, network, sequencer, synchronizer, relayer or infrastructure operators read transaction content? |
| Audit/regulator access | Who can inspect data, under what authority, using which key or procedure, and with what scope? |
| Access control | Are viewing, submitting, approving, freezing and spending distinct permissions? |
| Key management | Who creates, stores, backs up, rotates and revokes keys? Can an operator reconstruct or export them? |
| Segregation of duties | Are transaction creation, approval, release, audit and emergency intervention assigned to distinct roles? |
| Confidentiality vs control | Is audit access read-only? Can a viewer move, freeze or block funds? |
| Metadata protection | What do public records, logs, APIs, timing and network access reveal even when transaction payloads are encrypted? |
| Evidence and dispute resolution | Is there a complete, tamper-evident, legally usable audit trail? |

## Cross-cutting decision criteria

1. Legal enforceability and jurisdictional fit.
2. Governance and accountability.
3. Identity, authorization and operational control.
4. Privacy for counterparties, operators and public observers.
5. Independent audit and regulatory access.
6. Settlement asset and cash-leg integrity.
7. Interoperability and third-party dependencies.
8. Operational resilience and incident response.
9. Maturity of the exact product/deployment, not a broader ecosystem.
10. Evidence quality and ability to reproduce important claims.

## Evidence threshold

A requirement can be marked met only with sources specific to the relevant product, environment, jurisdiction and deployment. Official marketing or architecture text is an official claim. A production announcement remains an official claim until the underlying transaction/system record is independently inspected. Legal conclusions require the governing legal documents and jurisdiction-specific analysis.
