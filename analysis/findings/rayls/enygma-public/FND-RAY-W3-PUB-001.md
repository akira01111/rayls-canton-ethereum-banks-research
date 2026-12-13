# FND-RAY-W3-PUB-001 — Enygma Public testnet shields payment details from public observers but not its deployment auditor

**Platform:** Rayls  
**Research area:** Workflow 3 — Confidential institutional payments and asset transfers  
**Classification:** VERIFIED FACT (scoped to official documentation)  
**Adjudicated:** 2026-12-12.

## 1. Research question

Who can observe confidential institutional transfers, and under what access conditions?

## 2. Claim under examination

Enygma Public is documented as live on Rayls Public Chain testnet with test tokens of no value. Public observers see registration details, shield/unshield address-token-amount events and shielded-payment metadata (relayer, gas, nullifiers, encrypted commitments), but not sender/recipient/amount of a shielded payment. The deployment auditor can decrypt every shielded payment; Rayls is the testnet auditor.

## 3. Scope

Enygma Public testnet, not Enygma Sovereign.

## 4. Evidence

- **Evidence IDs:** W3-PRIMARY-DOCS-001
- **Source IDs:** SRC-RAY-005, SRC-RAY-006

## 5. Observation

The original master finding does not contain a separate Direct support field. The observation is limited to content described in the cited source(s) and evidence record; no additional observation has been inferred during restructuring.

## 6. Finding

Enygma Public is documented as live on Rayls Public Chain testnet with test tokens of no value. Public observers see registration details, shield/unshield address-token-amount events and shielded-payment metadata (relayer, gas, nullifiers, encrypted commitments), but not sender/recipient/amount of a shielded payment. The deployment auditor can decrypt every shielded payment; Rayls is the testnet auditor.

**Classification:** VERIFIED FACT (scoped to official documentation)

## 7. Interpretation

“Shielded from the public, not from the auditor” describes this documented testnet boundary.

## 8. Limitations

Testnet only; tokens have no value. Auditor can read but cannot spend/move funds or freeze/pause/block under documented contracts. No independent transaction or production deployment inspected.

## 9. Confidence

High for testnet documentation; no production conclusion.

## 10. Reproduction / verification

Curated review of official documentation only; not a raw page archive, source-code audit, deployment audit, regulator-access test, or independent transaction test. Re-open the listed sources and verify exact sections, version, date, and context.

## 11. Banking implication

Design reference, not production institutional settlement evidence.

## 12. Related records

- **Evidence:** W3-PRIMARY-DOCS-001
- **Sources:** SRC-RAY-005, SRC-RAY-006
- **Open questions:** Q-W3-001; Q-RAY-001; Q-RAY-002 where relevant
- **Master index:** [FINDINGS_LOG.md](../../FINDINGS_LOG.md)

---

*This per-finding record reorganizes the existing adjudication without changing its classification, confidence, scope, or evidentiary limits. It is not a new independent verification.*
