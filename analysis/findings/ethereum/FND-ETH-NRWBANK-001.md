# FND-ETH-NRWBANK-001 — NRW.BANK announced an eWpG bond transaction on public Ethereum with Pontes cash settlement

**Platform:** Ethereum (issuer-described public blockchain; exact chain identity not independently inspected)  
**Research area:** Workflow 2 — Tokenized assets and collateral lifecycle  
**Classification:** OFFICIAL CLAIM  
**Adjudicated:** 2026-12-12.

## 1. Research question

What asset-ledger and cash-settlement arrangement did NRW.BANK and DZ BANK announce for their tokenized bond transaction?

## 2. Claim under examination

DZ BANK and NRW.BANK announced on 17 Nov 2026 that DZ BANK invested in an NRW.BANK tokenized security under the German eWpG on the public Ethereum blockchain. Payment was made in central bank money through ECB Pontes using DvP.

## 3. Scope

Issuer-reported public Ethereum asset ledger and Pontes cash-settlement rail. This finding does not independently identify the Ethereum chain ID or transaction contract.

## 4. Evidence

- **Evidence IDs:** ETH-NRWBANK-PONTES-001
- **Source IDs:** SRC-ETH-010, SRC-CROSS-001, SRC-CROSS-003

## 5. Observation

DZ BANK's official announcement describes the asset as issued on the Ethereum blockchain and characterizes Ethereum as a market-neutral public blockchain. It says payment was made in central bank money through Pontes and describes the exchange as delivery-versus-payment. No transaction hash or chain ID is recorded in the current evidence capture.

## 6. Finding

The banks officially reported a tokenized eWpG bond transaction using public Ethereum for the asset leg and Pontes for central-bank-money payment. The source supports the issuer's description; it is not an independent Mainnet transaction trace.

**Classification:** OFFICIAL CLAIM

## 7. Interpretation

This is an example of a public Ethereum asset-ledger leg combined with an external central-bank-money cash rail. Pontes is not an Ethereum-native feature.

## 8. Limitations

The original issuer-announcement capture did not itself contain a transaction hash or individual Pontes settlement record. A follow-on researcher RPC capture has since matched the report-listed SBC address to code at the same address on Ethereum Mainnet (`chainId=0x1`) at historical block `0x19359a5`, with a linked event/receipt sequence. See [FND-ETH-NRWBANK-ONCHAIN-001](FND-ETH-NRWBANK-ONCHAIN-001.md). This separate observation supports Mainnet contract identity and activity at the contract; it does not resolve the dynamic ISIN or establish that the observed transfer ID is the specific bond issuance. No Pontes payment export, T2 settlement record or executed legal agreement was independently inspected.

## 9. Confidence

Medium for the announced structure; low for independent chain-identity and settlement-record verification.

## 10. Reproduction / verification

Re-open SRC-ETH-010 and inspect the 17 Nov 2026 announcement and linked transaction report. To verify Mainnet identity independently, obtain a transaction hash or contract address and inspect the corresponding chain ID and block on a trusted explorer or RPC endpoint.

## 11. Banking implication

Compare the asset ledger and cash settlement rail separately. Do not attribute central-bank-money settlement to Ethereum itself.

### Follow-on independent observation

The official report's SBC address is now matched to a code-bearing Ethereum Mainnet contract (`chainId=0x1`) at historical block `0x19359a5`. A separately recorded RPC log/receipt sequence is documented in [FND-ETH-NRWBANK-ONCHAIN-001](FND-ETH-NRWBANK-ONCHAIN-001.md). This does not change this record's classification as an official announcement; the independently inspected contract/event observations remain in a separate finding.

## 12. Related records

- **Evidence:** ETH-NRWBANK-PONTES-001
- **Sources:** SRC-ETH-010, SRC-CROSS-001, SRC-CROSS-003
- **Open questions:** Q-ETH-NRW-001, Q-CROSS-PONTES-001, Q-W2-001
- **Master index:** [FINDINGS_LOG.md](../../FINDINGS_LOG.md)

---

*This finding remains an official-announcement record. The follow-on contract/event observation is separately classified in FND-ETH-NRWBANK-ONCHAIN-001; neither record establishes Pontes cash settlement or legal finality.*
