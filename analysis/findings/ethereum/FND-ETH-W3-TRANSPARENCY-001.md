# FND-ETH-W3-TRANSPARENCY-001 — Ethereum Mainnet standard transactions expose sender, recipient, value and input data

**Platform:** Ethereum Mainnet  
**Research area:** Workflow 3 — Confidential institutional payments and asset transfers  
**Classification:** VERIFIED FACT (scoped to official documentation)  
**Adjudicated:** 2026-12-12.

## 1. Research question

What information is visible to public observers on ordinary Ethereum Mainnet transactions, and which privacy capabilities remain roadmap work?

## 2. Claim under examination

Ethereum transaction documentation identifies standard transaction fields such as `from`, `to`, signature, nonce, value, optional input data and fee parameters, and describes transaction broadcast and state propagation. The privacy roadmap lists private reads and writes as priorities; it is not evidence that ordinary Mainnet transactions already have native confidentiality.

## 3. Scope

Ethereum Mainnet base-layer transaction and state model. Privacy applications, private order flow, and Layer 2 systems are outside this finding.

## 4. Evidence

- **Evidence IDs:** W3-PRIMARY-DOCS-001
- **Source IDs:** SRC-ETH-001, SRC-ETH-006, SRC-ETH-007

## 5. Observation

Ethereum's transaction documentation lists sender and recipient addresses, signature, nonce, value, optional input data and fee-related fields. It says transactions are broadcast to the network and state changes are propagated by validators. The privacy roadmap describes private reads and private writes as ongoing priorities rather than capabilities already native to ordinary Mainnet transactions.

## 6. Finding

Standard Ethereum Mainnet transaction fields and resulting on-chain state are publicly inspectable. Public addresses are pseudonymous: their visibility does not, by itself, reveal the legal identity of the person or institution controlling them.

**Classification:** VERIFIED FACT (scoped to official documentation)

## 7. Interpretation

Ethereum Mainnet prioritizes public verification. Confidential institutional activity requires separate application, cryptographic or network-layer arrangements; those arrangements should not be attributed to ordinary L1 transactions.

## 8. Limitations

This finding is about the base-layer transaction model and the cited roadmap. It does not assess every wallet, private order flow, Layer 2, privacy application, or off-chain relationship. A roadmap item is not proof of deployment.

## 9. Confidence

High for the documented structure of standard L1 transactions; no independent transaction sample is included in this evidence record.

## 10. Reproduction / verification

Re-open SRC-ETH-001, SRC-ETH-006 and SRC-ETH-007. Compare the standard transaction field list and network propagation description with the privacy roadmap's stated work on private reads and writes.

## 11. Banking implication

A bank using ordinary Mainnet transactions should assume that standard transaction fields and resulting on-chain state can be inspected publicly. Identity attribution and off-chain data exposure require separate analysis.

## 12. Related records

- **Evidence:** W3-PRIMARY-DOCS-001
- **Sources:** SRC-ETH-001, SRC-ETH-006, SRC-ETH-007
- **Open questions:** Q-W3-001
- **Master index:** [FINDINGS_LOG.md](../../FINDINGS_LOG.md)

---

*Documentation-level finding only. It is not an independent transaction trace or identity-attribution exercise.*
