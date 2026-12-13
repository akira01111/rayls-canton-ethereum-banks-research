# Institutional Comparison Matrix

**Research question:** Canton vs Ethereum for banks: which is better?  
**Checkpoint:** 13 December 2026  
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
| **1. Wholesale interbank payments and settlement** | Officially announced cross-border intraday repo activity includes a tokenized Gilt repo using LSEG DiSH Cash. ICMA describes DiSH Cash as commercial-bank deposits held through a trust/prefunding structure. This is a cash-leg example, not proof of central-bank-money settlement or all-purpose Canton cash. Canton-specific USDCx redemption rights remain unverified. | J.P. Morgan announced JPMD as a USD deposit token brought to Ethereum Layer 1 for institutional clients. This remains an issuer claim: no contract address, chain ID, on-chain transfer, interbank settlement or deposit agreement was independently inspected. Circle USDC redemption rights outside the EEA depend on customer type and Circle Mint access. | NOT ADJUDICATED for this workflow. Do not infer bank settlement suitability from architecture docs alone. | Canton: FND-CAN-DISH-001/002; FND-CAN-USDCX-001. Ethereum: FND-ETH-JPMD-001; FND-ETH-USDC-001. Evidence/source: CAN-DISH-PR-001, CAN-DISH-ICMA-001, ETH-JPMD-001, CAN-USDCX-TERMS-001, ETH-USDC-TERMS-001. No like-for-like independently verified wholesale settlement yet. |
| **2. Tokenized assets and collateral lifecycle** | Tokenomics Outcomes on 30 Sep records CIP-0115 Milestone #1 (collateral acceptance) as completed, approved 27 Apr with delivery date 15 Jul; the 21 Oct follow-up refers to that same completed milestone and says its Canton Coin allocation values were confirmed by two entities and submitted for on-chain approval/distribution (SRC-CAN-014/015; FND-CAN-SG-COLLATERAL-DUPLICATE-001). Separately, SG's 2 Nov press release reports a controlled USD 10m tokenized U.S. Treasury collateral-acceptance transaction on Canton Network, but does not independently establish Canton Mainnet execution or a chain identifier. No transaction identifier links the 2 Nov disclosure to the July-delivery milestone, so do not double-count. CIP-0115 separates collateral acceptance, agent/principal repo and EURCV/USDCV production milestones. A 9 Dec Tokenomics outcome excerpt records a separate weight-1 request for SG Forge USDCV/EURCV; the underlying transaction proof is not exposed in the indexed excerpt. Do not infer repo completion from collateral acceptance. | NRW.BANK / DZ BANK reported an eWpG bond on public Ethereum with central-bank-money payment through Pontes. The report identifies SBC `0x266F10C81500A5412160fDf9959F9c7D93268E94`; the researcher-recorded RPC capture reports `chainId=0x1` and code at that address at historical block `0x19359a5`. The associated log/receipt capture records a linked transfer-ID event sequence, including successful key release and token claim. This independently supports Mainnet identity of the report-identified asset contract and observed activity at that contract. It does not resolve the dynamic ISIN/getter values, prove the specific transfer is the reported bond issuance, or verify the Pontes cash leg/legal finality. Pontes is an external cash-settlement rail, not Ethereum-native central-bank money. | NOT ADJUDICATED for this workflow. DTCC lists Canton and a private Hyperledger Besu integration; private Besu is not Ethereum Mainnet and not evidence of Rayls fit. | Canton: FND-CAN-SG-CIP-0115-001/002; FND-CAN-SG-COLLATERAL-001; FND-CAN-SG-COLLATERAL-DUPLICATE-001; FND-CAN-DISH-001. Ethereum: FND-ETH-NRWBANK-001; FND-ETH-NRWBANK-ONCHAIN-001; FND-CROSS-ECB-PONTES-001. Cross: FND-CROSS-DTCC-TOKENIZATION-001. Duplicate SG milestone remains UNKNOWN. |
| **3. Confidential institutional payments and asset transfers** | **Documented design fit:** sub-transaction views limit contract content to entitled stakeholders. Auditors can be observers or use application-defined audit choices; this is not automatic network-wide access. Synchronizer routing/ordering metadata remains visible, and divulgence must be managed. | **Base-layer transparency:** standard transaction fields and state changes are publicly propagated. Ethereum Mainnet does not provide native confidentiality for ordinary L1 transactions; privacy systems are separate applications/layers. PoS finality is checkpoint/economic finality, not legal discharge of a bank obligation. | **Two distinct models:** Enygma Sovereign hides ordinary transfer details from peer members, but operator/auditor sees cross-Hub traffic and has separate token-freeze powers; internal Sovereign-chain activity stays outside that Hub view. Enygma Public hides sender/recipient/amount from public observers, while one deployment auditor sees every shielded payment. Enygma Public remains testnet with test tokens of no value. | Canton: FND-CAN-W3-PRIVACY-001; FND-CAN-W3-AUDIT-001. Ethereum: FND-ETH-W3-TRANSPARENCY-001; FND-ETH-POS-FINALITY-001. Rayls: FND-RAY-W3-SOV-001; FND-RAY-W3-PUB-001; FND-RAY-W3-CRYPTO-001. Evidence: W3-PRIMARY-DOCS-001. Documentation-level only; production deployments and independent transaction behavior remain unverified. |

## Thirteen technical dimensions — adjudication status

| Dimension | Canton Network | Ethereum Mainnet | Rayls | What must be established |
|---|---|---|---|---|
| 1. Network and participation model | TBD | TBD | TBD | Roles, validators/operators, permission model, application boundaries. |
| 2. Transaction and state visibility | Canton: sub-transaction views go to entitled participants; synchronizer receives encrypted content but routing/ordering metadata is documented as visible (FND-CAN-W3-PRIVACY-001). | Ethereum: standard L1 transaction fields and state changes are publicly propagated (FND-ETH-W3-TRANSPARENCY-001). | Rayls: Enygma Sovereign peers see selected Hub metadata while operator decrypts cross-Hub content; Enygma Public exposes event/commitment metadata publicly but shields sender/recipient/amount from public observers (FND-RAY-W3-SOV-001; FND-RAY-W3-PUB-001). | Evidence W3-PRIMARY-DOCS-001. Documentation-level only; deployment logs/configuration not inspected. |
| 3. Privacy and confidentiality boundary | Canton: stakeholder-based sub-transaction privacy; divulgence can widen visibility when contracts are fetched in a transaction (FND-CAN-W3-PRIVACY-001). | Ethereum Mainnet: no native confidentiality for ordinary L1 transaction fields/state; external privacy solutions are separate systems (FND-ETH-W3-TRANSPARENCY-001). | Enygma Sovereign: private from peer members, not from Private Network operator for cross-Hub activity. Enygma Public: shielded from public, not from deployment auditor (FND-RAY-W3-SOV-001; FND-RAY-W3-PUB-001). | Evidence W3-PRIMARY-DOCS-001. Keep the two Enygma editions separate. |
| 4. Identity and permissioning | TBD | TBD | TBD | Identity binding, roles, authorization and revocation. |
| 5. Governance and operational control | TBD | TBD | TBD | Admission, upgrades, emergency powers and accountability. |
| 6. Auditor / regulator access | Canton: auditor can be explicitly declared as observer; non-consuming audit choices can return selected data. Scope depends on Daml application design (FND-CAN-W3-AUDIT-001). | Ethereum Mainnet: cited base-layer docs establish public data, not a native designated institutional auditor role/key; application audit controls remain unassessed. | Enygma Sovereign: docs identify operator as auditor, no separate/scoped key; it reads cross-Hub traffic but cannot spend. Freeze is a separate Hub role. Enygma Public: one auditor per deployment reads all shielded payments but cannot spend or freeze (FND-RAY-W3-SOV-001; FND-RAY-W3-PUB-001). | Evidence W3-PRIMARY-DOCS-001. Legal authority, regulator onboarding and deployed permissions remain open. |
| 7. Smart-contract model and developer tooling | TBD | TBD | TBD | Execution environment, languages, upgrade and testing. |
| 8. Interoperability and cross-network coordination | TBD | TBD | TBD | Atomicity, messaging, bridges, sequencing and trust assumptions. |
| 9. Settlement asset, liquidity and finality | Canton repo/collateral announcements do not independently establish legal finality or cash-asset risk. | PoS protocol finality uses checkpoint supermajority; legal settlement and cash-asset arrangements remain separate (FND-ETH-POS-FINALITY-001). The NRW.BANK example uses Pontes for central-bank-money payment; the ECB says current finality is in T2 RTGS, with Eurosystem DLT finality planned for mid-2027 (FND-CROSS-ECB-PONTES-001). | TBD | Evidence W3-PRIMARY-DOCS-001; CROSS-ECB-PONTES-ROADMAP-001. This does not close settlement-asset, legal-finality or liquidity analysis. |
| 10. Deployment and infrastructure responsibilities | TBD | TBD | TBD | Who operates nodes, keys, APIs, relayers and monitoring. |
| 11. Security, resilience and third-party dependencies | TBD | TBD | Rayls docs map ML-KEM-768 to view keys/key agreement but state Groth16/BN254 proofs and Pedersen commitments are not quantum-resistant; open-source single-party setup is for development/testing, with multi-party ceremony expected for production (FND-RAY-W3-CRYPTO-001). | Evidence W3-PRIMARY-DOCS-001. No independent crypto audit or production setup review. |
| 12. Production maturity and available evidence | TBD | TBD | Enygma Public is documented as live on testnet with test tokens of no value. This review did not independently verify production Enygma Sovereign deployment/transaction (FND-RAY-W3-PUB-001; FND-RAY-W3-SOV-001). | Evidence W3-PRIMARY-DOCS-001. Product documentation is not independent adoption evidence. |
| 13. Limitations and unresolved questions | TBD | TBD | TBD | Known trade-offs, blockers and evidence gaps. |

## Provisional conclusion

The current evidence does not justify declaring one platform better for all bank workflows. The Workflow 3 documentation review indicates that Canton, Ethereum Mainnet and Rayls make different trade-offs around peer confidentiality, operator visibility and auditor access. These are documented design distinctions, not a production-equivalence test. Complete deployment-specific checks, remaining technical dimensions and open legal/operational questions before drafting a comparative ranking.


## Detailed finding records

Use these linked notes to inspect supporting evidence, scope, confidence, and limitations. The index does not change the matrix's existing assessments.

### Workflow 1 — Wholesale interbank payments and settlement

- **Canton:** [FND-CAN-DISH-001](findings/canton/FND-CAN-DISH-001.md); [FND-CAN-DISH-002](findings/canton/FND-CAN-DISH-002.md); [FND-CAN-USDCX-001](findings/canton/FND-CAN-USDCX-001.md)
- **Ethereum Mainnet:** [FND-ETH-JPMD-001](findings/ethereum/FND-ETH-JPMD-001.md); [FND-ETH-USDC-001](findings/ethereum/FND-ETH-USDC-001.md)

### Workflow 2 — Tokenized assets and collateral lifecycle

- **Canton:** [FND-CAN-SG-CIP-0115-001](findings/canton/FND-CAN-SG-CIP-0115-001.md); [FND-CAN-SG-COLLATERAL-001](findings/canton/FND-CAN-SG-COLLATERAL-001.md); [FND-CAN-SG-COLLATERAL-DUPLICATE-001](findings/canton/FND-CAN-SG-COLLATERAL-DUPLICATE-001.md); [FND-CAN-SG-CIP-0115-002](findings/canton/FND-CAN-SG-CIP-0115-002.md)
- **Ethereum Mainnet:** [FND-ETH-NRWBANK-001](findings/ethereum/FND-ETH-NRWBANK-001.md); [FND-ETH-NRWBANK-ONCHAIN-001](findings/ethereum/FND-ETH-NRWBANK-ONCHAIN-001.md)
- **Cross-platform:** [FND-CROSS-ECB-PONTES-001](findings/cross-platform/FND-CROSS-ECB-PONTES-001.md); [FND-CROSS-DTCC-TOKENIZATION-001](findings/cross-platform/FND-CROSS-DTCC-TOKENIZATION-001.md)

### Workflow 3 — Confidential institutional payments and asset transfers

- **Canton:** [FND-CAN-W3-PRIVACY-001](findings/canton/FND-CAN-W3-PRIVACY-001.md); [FND-CAN-W3-AUDIT-001](findings/canton/FND-CAN-W3-AUDIT-001.md)
- **Ethereum Mainnet:** [FND-ETH-W3-TRANSPARENCY-001](findings/ethereum/FND-ETH-W3-TRANSPARENCY-001.md)
- **Rayls:** [FND-RAY-W3-SOV-001](findings/rayls/private-network-enygma-sovereign/FND-RAY-W3-SOV-001.md); [FND-RAY-W3-PUB-001](findings/rayls/enygma-public/FND-RAY-W3-PUB-001.md); [FND-RAY-W3-CRYPTO-001](findings/rayls/cryptographic-scope/FND-RAY-W3-CRYPTO-001.md)

[Full per-platform findings index](findings/README.md).


## Review corrections — network identity and Pontes finality

- The Société Générale announcement says “Canton” / “Canton Network”; it does not by itself identify a transaction hash or prove that the reported activity meets CIP-0115's production Canton Mainnet criterion.
- DZ BANK describes Ethereum as a market-neutral public blockchain. The current evidence remains an issuer announcement; no transaction hash or chain ID was independently traced.
- The ECB's 8 Dec 2026 presentation distinguishes Pontes initial launch from the later Eurosystem DLT finality enhancement planned for mid-2027. Do not describe the planned feature as live at initial launch.
