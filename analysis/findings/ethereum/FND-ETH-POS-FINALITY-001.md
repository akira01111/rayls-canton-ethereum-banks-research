# FND-ETH-POS-FINALITY-001 — Ethereum PoS finalized checkpoints have economic finality, not merely probabilistic confirmation

**Platform:** Ethereum Mainnet  
**Research area:** Cross-cutting — Ethereum consensus finality  
**Classification:** VERIFIED FACT (scoped to official documentation)  
**Adjudicated:** 2026-12-12.

## 1. Research question

What does Ethereum Proof-of-Stake protocol finality establish, and what does it not establish for a bank settlement obligation?

## 2. Claim under examination

Ethereum Proof-of-Stake finality uses checkpoint pairs supported by votes representing at least two-thirds of staked ETH. The official documentation says reverting finalized history would require at least one-third of staked ETH to be slashed.

## 3. Scope

Ethereum Mainnet Proof-of-Stake consensus finality. Legal settlement arrangements and external cash legs are outside this finding.

## 4. Evidence

- **Evidence IDs:** W3-PRIMARY-DOCS-001
- **Source IDs:** SRC-ETH-011

## 5. Observation

The Ethereum consensus documentation describes checkpoint-based finality. A checkpoint pair becomes justified/finalized with votes representing at least two-thirds of the stake. The documentation explains that reverting finalized history would incur slashing of at least one-third of the staked ETH.

## 6. Finding

Ethereum PoS finalized checkpoints have protocol-level, crypto-economic finality. This is more specific than describing every Ethereum confirmation as merely probabilistic.

**Classification:** VERIFIED FACT (scoped to official documentation)

## 7. Interpretation

A banking assessment must distinguish block inclusion, finalized checkpoint status, finality of an external cash leg, and legal discharge of the underlying obligation.

## 8. Limitations

Protocol finality does not by itself establish legal settlement finality, insolvency treatment, asset redemption, or finality of an external payment rail.

## 9. Confidence

High for the documented consensus rule; no independent validator or settlement-system test is included.

## 10. Reproduction / verification

Re-open SRC-ETH-011 and inspect its “Finality” section. Check the checkpoint supermajority and slashing descriptions. This is a documentation review, not an independent consensus test.

## 11. Banking implication

Do not compare protocol finality directly with legal settlement finality without examining the asset, cash leg, rulebook and legal arrangement.

## 12. Related records

- **Evidence:** W3-PRIMARY-DOCS-001
- **Sources:** SRC-ETH-011
- **Open questions:** Q-W1-001
- **Master index:** [FINDINGS_LOG.md](../../FINDINGS_LOG.md)

---

*Documentation-level finding only. It does not establish legal settlement finality for any bank obligation.*
