# FND-ETH-POS-FINALITY-001 — Ethereum PoS finalized checkpoints have economic finality, not merely probabilistic confirmation

**Platform:** Ethereum Mainnet  
**Research area:** Cross-cutting — Ethereum consensus finality  
**Classification:** VERIFIED FACT (scoped to official documentation)  
**Adjudicated:** 2026-12-12.

## 1. Research question

What does the available evidence establish about the stated cross-platform infrastructure or protocol behavior?

## 2. Claim under examination

Ethereum PoS finality uses checkpoint pairs supported by votes representing at least two-thirds of staked ETH. The docs say reverting finalized history would require at least one-third of staked ETH to be slashed.

## 3. Scope

Ethereum Mainnet Proof-of-Stake consensus finality.

## 4. Evidence

- **Evidence IDs:** W3-PRIMARY-DOCS-001
- **Source IDs:** SRC-ETH-011

## 5. Observation

The original master finding does not contain a separate Direct support field. The observation is limited to content described in the cited source(s) and evidence record; no additional observation has been inferred during restructuring.

## 6. Finding

Ethereum PoS finality uses checkpoint pairs supported by votes representing at least two-thirds of staked ETH. The docs say reverting finalized history would require at least one-third of staked ETH to be slashed.

**Classification:** VERIFIED FACT (scoped to official documentation)

## 7. Interpretation

Calling Ethereum finality simply “probabilistic” is incomplete; distinguish ordinary block inclusion from finalized checkpoint status.

## 8. Limitations

Protocol finality is not legal discharge of a bank obligation, external cash-leg finality, asset redemption or insolvency treatment.

## 9. Confidence

High for the documented consensus rule.

## 10. Reproduction / verification

Curated review of official documentation only; not a raw page archive, source-code audit, deployment audit, regulator-access test, or independent transaction test. Re-open the listed sources and verify exact sections, version, date, and context.

## 11. Banking implication

State whether analysis discusses inclusion, protocol finality or legally final settlement.

## 12. Related records

- **Evidence:** W3-PRIMARY-DOCS-001
- **Sources:** SRC-ETH-011
- **Open questions:** Q-W1-001
- **Master index:** [FINDINGS_LOG.md](../../FINDINGS_LOG.md)

---

*This per-finding record reorganizes the existing adjudication without changing its classification, confidence, scope, or evidentiary limits. It is not a new independent verification.*
