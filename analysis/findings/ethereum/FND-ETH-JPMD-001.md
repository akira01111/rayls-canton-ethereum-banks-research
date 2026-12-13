# FND-ETH-JPMD-001 — J.P. Morgan announced JPMD availability on Ethereum Layer 1

**Platform:** Ethereum Layer 1 (issuer-announced; exact chain execution not independently inspected)  
**Research area:** Workflow 1 — Wholesale interbank payments and settlement  
**Classification:** OFFICIAL CLAIM  
**Adjudicated:** 2026-12-12.

## 1. Research question

What did J.P. Morgan announce about the availability of its deposit token on Ethereum, and what is not independently established?

## 2. Claim under examination

On 19 Oct 2026, Kinexys by J.P. Morgan announced JPM Coin (JPMD), a USD-denominated deposit token, had been brought to Ethereum Layer 1 and was available to J.P. Morgan institutional clients.

## 3. Scope

J.P. Morgan's issuer announcement about the Ethereum L1 expansion of a bank deposit token.

## 4. Evidence

- **Evidence IDs:** ETH-JPMD-001
- **Source IDs:** SRC-ETH-008

## 5. Observation

The J.P. Morgan announcement states that JPMD was brought to Ethereum Layer 1 and made available to institutional clients. The saved source capture records the announcement page, but no deployed token contract, chain ID, token transfer or interbank settlement was inspected.

## 6. Finding

J.P. Morgan officially announced the Ethereum Layer 1 availability of JPMD for institutional clients. This is an issuer announcement, not independent proof of deployed contract activity or wholesale settlement usage.

**Classification:** OFFICIAL CLAIM

## 7. Interpretation

The announcement is relevant to the possibility of bank deposit-token activity on Ethereum L1. It does not establish settlement finality, usage scale, legal terms or the performance of an actual interbank workflow.

## 8. Limitations

No token contract, chain ID, supply, on-chain transfer, interbank settlement record, deposit agreement or redemption terms were independently inspected. The captured page source also contains client-side key-like configuration fields; the raw HTML capture is withheld from repository publication pending sensitivity classification.

## 9. Confidence

Medium for the official launch announcement; low for independently verified usage.

## 10. Reproduction / verification

Re-open SRC-ETH-008 and inspect the announcement dated 19 Oct 2026. Obtain a contract address or transaction identifier before treating live Ethereum L1 activity as independently verified. Review the raw capture for client-side configuration values before importing it into a public or shared repository.

## 11. Banking implication

Treat the announcement as an institutional product claim. Verify instrument terms, deployed contract, participant access, settlement asset and operational scope separately.

## 12. Related records

- **Evidence:** ETH-JPMD-001
- **Sources:** SRC-ETH-008
- **Open questions:** Q-W1-001
- **Master index:** [FINDINGS_LOG.md](../../FINDINGS_LOG.md)

---

*Official announcement only. It is not an independent contract, transaction or settlement test.*
