# Institutional Comparison Matrix

**Research question:** Canton vs Ethereum for banks: which is better?  
**Checkpoint:** 12 December 2026  
This is a working evidence matrix, not a scorecard. The comparison is workflow-specific. Rayls remains a third architectural reference and must not be conflated with Ethereum Mainnet.

## Comparison guardrails

- Compare equivalent workflows, not brand names or marketing claims.
- Separate asset ledger, cash rail, legal instrument, issuer/custodian and operator.
- Distinguish protocol properties from application logic, operator deployment and legal arrangements.
- Cite source and finding IDs in every populated assessment.
- Mark absent support as UNKNOWN / NOT VERIFIED. Do not turn a requirement into a platform capability.
- Do not assign a universal winner or numeric score before all workflows and relevant dimensions are adjudicated.

## Banking workflow assessment

| Banking workflow | Canton Network | Ethereum Mainnet | Rayls | Evidence and confidence |
|---|---|---|---|---|
| **1. Wholesale interbank payments and settlement** | Officially announced cross-border intraday repo activity includes a tokenized Gilt repo using LSEG DiSH Cash. ICMA describes DiSH Cash as commercial-bank deposits held through a trust/prefunding structure. This is a cash-leg example, not proof of central-bank-money settlement or all-purpose Canton cash. Canton-specific USDCx redemption rights remain unverified. | J.P. Morgan announced JPMD as a USD deposit token brought to Ethereum L1 for institutional clients. This is an official launch claim; no token contract, on-chain transfer, interbank settlement or deposit agreement was independently inspected. Circle USDC redemption rights outside the EEA depend on customer type and Circle Mint access. | NOT ADJUDICATED for this workflow. Do not infer bank settlement suitability from architecture docs alone. | Canton: FND-CAN-DISH-001/002; FND-CAN-USDCX-001. Ethereum: FND-ETH-JPMD-001; FND-ETH-USDC-001. Evidence/source: CAN-DISH-PR-001, CAN-DISH-ICMA-001, ETH-JPMD-001, CAN-USDCX-TERMS-001, ETH-USDC-TERMS-001. No like-for-like independently verified wholesale settlement yet. |
| **2. Tokenized assets and collateral lifecycle** | SG announced a controlled USD 10m tokenized U.S. Treasury collateral-acceptance transaction on Canton. CIP-0115 separates collateral acceptance, agent/principal repo and EURCV/USDCV production milestones. A 9 Dec Tokenomics outcome excerpt records approval language and a weight-1 request for SG Forge USDCV/EURCV, consistent with the separate stablecoin milestone; the underlying transaction proof is not exposed in the indexed excerpt. Do not infer repo completion from collateral acceptance. | NRW.BANK / DZ BANK announced a tokenized eWpG bond on public Ethereum with central-bank-money payment through Pontes using DvP. This is an asset issuance/purchase with an external cash-settlement rail, not proof of Ethereum-native central-bank money or a like-for-like collateral workflow. | NOT ADJUDICATED for this workflow. DTCC lists Canton and a private Hyperledger Besu integration; private Besu is not Ethereum Mainnet and not evidence of Rayls fit. | Canton: FND-CAN-SG-CIP-0115-001/002; FND-CAN-SG-COLLATERAL-001; FND-CAN-SG-COLLATERAL-DUPLICATE-001; FND-CAN-DISH-001. Ethereum: FND-ETH-NRWBANK-001; FND-CROSS-ECB-PONTES-001. Cross: FND-CROSS-DTCC-TOKENIZATION-001. Duplicate SG milestone remains UNKNOWN. |
| **3. Confidential institutional payments and asset transfers** | NOT YET ADJUDICATED. Canton source descriptions of stakeholder/sub-transaction visibility are registered, but the actor-by-actor comparison and institutional auditor/regulator access analysis remain open. | NOT YET ADJUDICATED. Baseline is public Mainnet transaction/state visibility; application, wallet and L2 privacy must be distinguished from base-layer privacy. No institutional audit access model has been adjudicated. | NOT YET ADJUDICATED. Keep Enygma Sovereign and Enygma Public separate; Public is a testnet environment in the reviewed docs. CTS, governance and auditor deployment controls require evidence. | Workflow 3 open. Source candidates: SRC-CAN-001/002/003/004; SRC-ETH-001/006/007; SRC-RAY-001/002/003/004/005/006/008. No finding IDs yet. |

## Thirteen technical dimensions — adjudication status

| Dimension | Canton Network | Ethereum Mainnet | Rayls | What must be established |
|---|---|---|---|---|
| 1. Network and participation model | TBD | TBD | TBD | Roles, validators/operators, permission model, application boundaries. |
| 2. Transaction and state visibility | TBD | TBD | TBD | Exact data/metadata visible to each actor. |
| 3. Privacy and confidentiality boundary | TBD | TBD | TBD | Who can decrypt, which keys and which scope. |
| 4. Identity and permissioning | TBD | TBD | TBD | Identity binding, roles, authorization and revocation. |
| 5. Governance and operational control | TBD | TBD | TBD | Admission, upgrades, emergency powers and accountability. |
| 6. Auditor / regulator access | TBD | TBD | TBD | Legal authority, key possession, read-only vs control, scope. |
| 7. Smart-contract model and developer tooling | TBD | TBD | TBD | Execution environment, languages, upgrade and testing. |
| 8. Interoperability and cross-network coordination | TBD | TBD | TBD | Atomicity, messaging, bridges, sequencing and trust assumptions. |
| 9. Settlement asset, liquidity and finality | TBD | TBD | TBD | Cash type, redemption, finality, liquidity and default arrangements. |
| 10. Deployment and infrastructure responsibilities | TBD | TBD | TBD | Who operates nodes, keys, APIs, relayers and monitoring. |
| 11. Security, resilience and third-party dependencies | TBD | TBD | TBD | Threat model, failure modes, key management, dependencies. |
| 12. Production maturity and available evidence | TBD | TBD | TBD | Production vs pilot/testnet, independently inspectable deployments. |
| 13. Limitations and unresolved questions | TBD | TBD | TBD | Known trade-offs, blockers and evidence gaps. |

## Provisional conclusion

The current evidence does not justify declaring one platform better for all bank workflows. The most defensible position is conditional: the observed use cases differ in asset type, cash leg, legal structure and lifecycle stage. Complete Workflow 3 and the dimension-level adjudication before drafting a comparative ranking.
