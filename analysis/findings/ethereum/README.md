# Ethereum Mainnet — finding index

Ethereum Mainnet is one of the two primary comparison platforms. Findings distinguish protocol properties, issuer terms, and official announcements. The JPMD record remains an issuer announcement without an independently inspected chain ID or transfer trace. NRW.BANK has a separate bounded independent-observation record matching the report-identified SBC address to Ethereum Mainnet and recording a linked event sequence; Pontes settlement and deal-specific legal finality remain unverified. A private EVM, private Besu network, Layer 2, or external settlement rail is not Ethereum Mainnet.

## Workflow 1 — Wholesale payments and settlement

| Finding | Classification | Evidence IDs |
|---|---|---|
| [FND-ETH-JPMD-001](FND-ETH-JPMD-001.md) — J.P. Morgan announced JPMD availability on Ethereum L1 | OFFICIAL CLAIM | ETH-JPMD-001 |
| [FND-ETH-USDC-001](FND-ETH-USDC-001.md) — Circle outside-EEA USDC Terms distinguish direct redemption by customer type | VERIFIED FACT (scoped to Circle Terms outside EEA) | ETH-USDC-TERMS-001 |

## Workflow 2 — Tokenized assets and collateral

| Finding | Classification | Evidence IDs |
|---|---|---|
| [FND-ETH-NRWBANK-001](FND-ETH-NRWBANK-001.md) — NRW.BANK announced an eWpG bond on Ethereum with Pontes cash settlement | OFFICIAL CLAIM | ETH-NRWBANK-PONTES-001 |
| [FND-ETH-NRWBANK-ONCHAIN-001](FND-ETH-NRWBANK-ONCHAIN-001.md) — Report-identified SBC identity and linked asset-transfer event sequence observed on Ethereum Mainnet | INDEPENDENT OBSERVATION (raw import pending) | ETH-NRWBANK-ONCHAIN-002–007 |

## Workflow 3 — Privacy and public transaction visibility

| Finding | Classification | Evidence IDs |
|---|---|---|
| [FND-ETH-W3-TRANSPARENCY-001](FND-ETH-W3-TRANSPARENCY-001.md) — Ethereum Mainnet standard transactions expose sender, recipient, value and input data | VERIFIED FACT (scoped to official documentation) | W3-PRIMARY-DOCS-001 |

## Cross-cutting protocol finality

| Finding | Classification | Evidence IDs |
|---|---|---|
| [FND-ETH-POS-FINALITY-001](FND-ETH-POS-FINALITY-001.md) — Ethereum PoS finalized checkpoints have economic finality, not merely probabilistic confirmation | VERIFIED FACT (scoped to official documentation) | W3-PRIMARY-DOCS-001 |

See [master Findings Log](../../FINDINGS_LOG.md), [Source Register](../../../sources/SOURCE_REGISTER.md), and [open verification questions](../../OPEN_QUESTIONS.md).
