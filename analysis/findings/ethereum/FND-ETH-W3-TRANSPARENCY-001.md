# FND-ETH-W3-TRANSPARENCY-001 — Ethereum Mainnet standard transactions expose sender, recipient, value and input data

**Platform:** Ethereum Mainnet  
**Research area:** Workflow 3 — Confidential institutional payments and asset transfers  
**Classification:** VERIFIED FACT (scoped to official documentation)  
**Adjudicated:** 2026-12-12.

## 1. Research question

Who can observe confidential institutional transfers, and under what access conditions?

## 2. Claim under examination

Ethereum transaction docs identify fields including `from`, `to`, signature, nonce, value, optional input data and fee parameters, and describe transaction broadcast/state propagation. The privacy roadmap treats private reads/writes as ongoing priorities; it does not establish native confidentiality for ordinary Mainnet transactions.

## 3. Scope

Ethereum Mainnet base-layer transaction/state model.

## 4. Evidence

- **Evidence IDs:** W3-PRIMARY-DOCS-001
- **Source IDs:** SRC-ETH-001, SRC-ETH-006, SRC-ETH-007

## 5. Observation

The original master finding does not contain a separate Direct support field. The observation is limited to content described in the cited source(s) and evidence record; no additional observation has been inferred during restructuring.

## 6. Finding

Ethereum transaction docs identify fields including `from`, `to`, signature, nonce, value, optional input data and fee parameters, and describe transaction broadcast/state propagation. The privacy roadmap treats private reads/writes as ongoing priorities; it does not establish native confidentiality for ordinary Mainnet transactions.

**Classification:** VERIFIED FACT (scoped to official documentation)

## 7. Interpretation

Mainnet provides public transaction/state inspection by default; privacy systems must be assessed separately.

## 8. Limitations

Base layer only, not every wallet, private order flow, L2 or application.

## 9. Confidence

High for standard L1 transaction structure.

## 10. Reproduction / verification

Curated review of official documentation only; not a raw page archive, source-code audit, deployment audit, regulator-access test, or independent transaction test. Re-open the listed sources and verify exact sections, version, date, and context.

## 11. Banking implication

Assess which transaction/state information becomes publicly observable.

## 12. Related records

- **Evidence:** W3-PRIMARY-DOCS-001
- **Sources:** SRC-ETH-001, SRC-ETH-006, SRC-ETH-007
- **Open questions:** Q-W3-001; Q-RAY-001; Q-RAY-002 where relevant
- **Master index:** [FINDINGS_LOG.md](../../FINDINGS_LOG.md)

---

*This per-finding record reorganizes the existing adjudication without changing its classification, confidence, scope, or evidentiary limits. It is not a new independent verification.*
