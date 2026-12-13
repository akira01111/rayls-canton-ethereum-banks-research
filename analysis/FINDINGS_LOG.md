# Findings Log — master index

**Checkpoint:** 13 December 2026  
**Research question:** Canton vs Ethereum for banks: which is better?  
**Purpose:** Index adjudicated findings. Detailed records are stored one finding per file under analysis/findings/.

## Classification rules

- **VERIFIED FACT:** Inspected artifact/document contents are verified within their stated scope; this does not automatically prove legal effect or live system behavior.
- **OFFICIAL CLAIM:** An institution, project, issuer, operator, or regulator states that something happened or is available; underlying behavior has not been independently tested here.
- **INDEPENDENT OBSERVATION:** Direct, reproducible inspection or test of a transaction, contract, RPC response, source code, or other system behavior.
- **INFERENCE:** Reasoned interpretation from identified premises.
- **UNKNOWN / NOT VERIFIED:** Evidence is absent, inaccessible, ambiguous, or insufficient.
- **CONTRADICTION:** Credible sources conflict and the conflict remains open.

## Canton Network — 9 findings

| Finding | Classification | Evidence IDs |
|---|---|---|
| [FND-CAN-DISH-001](findings/canton/FND-CAN-DISH-001.md) — Canton working group announced tokenized Gilt intraday repo using DiSH Cash | OFFICIAL CLAIM | CAN-DISH-PR-001 |
| [FND-CAN-DISH-002](findings/canton/FND-CAN-DISH-002.md) — ICMA describes DiSH Cash using commercial-bank deposits and a trust structure | VERIFIED FACT (scoped to ICMA report contents) | CAN-DISH-ICMA-001 |
| [FND-CAN-USDCX-001](findings/canton/FND-CAN-USDCX-001.md) — Circle xReserve terms allocate partner-token responsibility to the partner | VERIFIED FACT (scoped to Circle Developer Terms) | CAN-USDCX-TERMS-001 |
| [FND-CAN-SG-CIP-0115-001](findings/canton/FND-CAN-SG-CIP-0115-001.md) — CIP-0115 separates collateral, repo and stablecoin milestones | VERIFIED FACT (scoped to proposal text) | CAN-SG-CIP-0115-001 |
| [FND-CAN-SG-COLLATERAL-001](findings/canton/FND-CAN-SG-COLLATERAL-001.md) — Société Générale announced USD 10m tokenized U.S. Treasury collateral acceptance on Canton | OFFICIAL CLAIM | CAN-SG-INDEXED-PDF-001 |
| [FND-CAN-SG-COLLATERAL-DUPLICATE-001](findings/canton/FND-CAN-SG-COLLATERAL-DUPLICATE-001.md) — Whether July and November SG collateral disclosures describe separate transactions remains unresolved | UNKNOWN / NOT VERIFIED | CAN-SG-CANTONNEWS-001, CAN-SG-INDEXED-PDF-001; sources SRC-CAN-008/009/010/014/015 |
| [FND-CAN-SG-CIP-0115-002](findings/canton/FND-CAN-SG-CIP-0115-002.md) — Tokenomics outcome notice records an approved CIP-0115 milestone relating to SG Forge USDCV/EURCV | OFFICIAL CLAIM (indexed notice excerpt) | CAN-SG-TOKENOMICS-OUTCOME-001 |
| [FND-CAN-W3-PRIVACY-001](findings/canton/FND-CAN-W3-PRIVACY-001.md) — Canton documents sub-transaction privacy with synchronizer-visible routing metadata | VERIFIED FACT (scoped to official documentation) | W3-PRIMARY-DOCS-001 |
| [FND-CAN-W3-AUDIT-001](findings/canton/FND-CAN-W3-AUDIT-001.md) — Canton supports application-configured observer and selective audit patterns | VERIFIED FACT (scoped to official documentation) | W3-PRIMARY-DOCS-001 |

## Ethereum — 6 findings (official claims and independent observations)

| Finding | Classification | Evidence IDs |
|---|---|---|
| [FND-ETH-JPMD-001](findings/ethereum/FND-ETH-JPMD-001.md) — J.P. Morgan announced JPMD availability on Ethereum L1 | OFFICIAL CLAIM | ETH-JPMD-001 |
| [FND-ETH-USDC-001](findings/ethereum/FND-ETH-USDC-001.md) — Circle outside-EEA USDC Terms distinguish direct redemption by customer type | VERIFIED FACT (scoped to Circle Terms outside EEA) | ETH-USDC-TERMS-001 |
| [FND-ETH-NRWBANK-001](findings/ethereum/FND-ETH-NRWBANK-001.md) — NRW.BANK announced an eWpG bond on Ethereum with Pontes cash settlement | OFFICIAL CLAIM | ETH-NRWBANK-PONTES-001 |
| [FND-ETH-NRWBANK-ONCHAIN-001](findings/ethereum/FND-ETH-NRWBANK-ONCHAIN-001.md) — Report-identified NRW.BANK SBC matched to Ethereum Mainnet; captured logs show an asset-transfer sequence | INDEPENDENT OBSERVATION (bounded to researcher RPC capture; raw import pending) | ETH-NRWBANK-ONCHAIN-002 through ETH-NRWBANK-ONCHAIN-007 |
| [FND-ETH-W3-TRANSPARENCY-001](findings/ethereum/FND-ETH-W3-TRANSPARENCY-001.md) — Ethereum Mainnet standard transactions expose sender, recipient, value and input data | VERIFIED FACT (scoped to official documentation) | W3-PRIMARY-DOCS-001 |
| [FND-ETH-POS-FINALITY-001](findings/ethereum/FND-ETH-POS-FINALITY-001.md) — Ethereum PoS finalized checkpoints have economic finality, not merely probabilistic confirmation | VERIFIED FACT (scoped to official documentation) | W3-PRIMARY-DOCS-001 |

## Rayls — 3 findings

| Finding | Classification | Evidence IDs |
|---|---|---|
| [FND-RAY-W3-SOV-001](findings/rayls/private-network-enygma-sovereign/FND-RAY-W3-SOV-001.md) — Enygma Sovereign gives the Private Network operator cross-Hub visibility and separate control powers | VERIFIED FACT (scoped to official technical documentation) | W3-PRIMARY-DOCS-001 |
| [FND-RAY-W3-PUB-001](findings/rayls/enygma-public/FND-RAY-W3-PUB-001.md) — Enygma Public testnet shields payment details from public observers but not its deployment auditor | VERIFIED FACT (scoped to official documentation) | W3-PRIMARY-DOCS-001 |
| [FND-RAY-W3-CRYPTO-001](findings/rayls/cryptographic-scope/FND-RAY-W3-CRYPTO-001.md) — Enygma's post-quantum properties apply to selected primitives, not its entire cryptographic stack | VERIFIED FACT (scoped to official documentation) | W3-PRIMARY-DOCS-001 |

Detailed Rayls separation:
- [Private Network / Enygma Sovereign](findings/rayls/private-network-enygma-sovereign/README.md)
- [Enygma Public](findings/rayls/enygma-public/README.md)
- [Cryptographic scope](findings/rayls/cryptographic-scope/README.md)

## Cross-platform infrastructure — 2 findings

| Finding | Classification | Evidence IDs |
|---|---|---|
| [FND-CROSS-ECB-PONTES-001](findings/cross-platform/FND-CROSS-ECB-PONTES-001.md) — ECB describes Pontes as central-bank-money settlement for tokenized assets | OFFICIAL CLAIM | CROSS-ECB-PONTES-001, CROSS-ECB-PONTES-ROADMAP-001 |
| [FND-CROSS-DTCC-TOKENIZATION-001](findings/cross-platform/FND-CROSS-DTCC-TOKENIZATION-001.md) — DTCC describes DTC-issued tokens as representing the rights of underlying securities | OFFICIAL CLAIM | CROSS-DTCC-TOKENIZATION-001 |

## Finding-record standard

Each note includes the research question, claim, scope, evidence IDs, source IDs, observation, finding, classification, interpretation, limitations, confidence, reproduction guidance, and banking implication. Use [TEMPLATE.md](findings/TEMPLATE.md) for new findings.

**Do not upgrade a classification during restructuring.** A documented design statement remains documentation-level; an official announcement remains an official claim; an unresolved comparison remains unknown.

## Workflow assessments

**Workflow 1:** Evidence supports Canton-linked repo and commercial-bank cash examples, plus an official JPMD launch announcement on Ethereum. It does not establish a like-for-like independently verified interbank settlement comparison. Legal finality, insolvency treatment, liquidity backstops, default waterfalls and matched interbank records remain unresolved. Ethereum PoS checkpoint finality is clarified in FND-ETH-POS-FINALITY-001; this does not establish legal settlement finality.

**Workflow 2:** Evidence spans repo, collateral acceptance, tokenized bond issuance and central-bank cash settlement across different lifecycle stages. This is not a like-for-like comparison of every lifecycle control. SG's release identifies Canton Network but does not independently establish Canton Mainnet execution. For NRW.BANK, the report-identified SBC address is matched to a code-bearing Ethereum Mainnet contract (`chainId=0x1`) and a captured event/receipt sequence is recorded in FND-ETH-NRWBANK-ONCHAIN-001. This is a bounded asset-contract observation, not proof that the observed transfer ID resolves to the bond's dynamic ISIN or issue notional. Pontes provides the reported central-bank-money cash rail; no transaction-specific cash-leg record was captured. The ECB's Dec 2026 presentation says finality in Eurosystem DLT is a planned mid-2027 enhancement. SG collateral acceptance is not repo completion; CIP-0115 stablecoin milestone approval is separate.

**Workflow 3:** Official-document findings cover Canton sub-transaction privacy/audit patterns, Ethereum Mainnet transaction transparency, and the distinct Rayls Enygma Sovereign / Enygma Public visibility and auditor models. This is documentation-level adjudication, not production deployment or transaction-level verification. The Rayls auditor role difference remains open. Pontes' current finality arrangement and its planned Eurosystem DLT enhancement must not be conflated.

## Not yet adjudicated

- Deployment-specific Workflow 3 behavior: production Daml observer/audit configuration, actual Canton metadata exposure, Rayls CTS/key custody/ACLs, regulator access arrangements and independent contract/transaction checks.
- All 13 cross-platform technical dimensions remain partially open. Documentation-backed entries have been added for dimensions 2, 3, 6, 9, 11 and 12; these dimensions are not closed end-to-end.
- Rayls production deployment evidence and exact regulator/operator role configuration remain unverified.
