# FND-RAY-W3-PUB-001 — Enygma Public testnet shields payment details from public observers but not its deployment auditor

**Platform:** Rayls — Enygma Public  
**Research area:** Workflow 3 — Confidential institutional payments and asset transfers  
**Classification:** VERIFIED FACT (scoped to official documentation)  
**Adjudicated:** 2026-12-12.

## 1. Research question

Which fields are public, shielded and auditor-readable in Enygma Public, and what deployment does the evidence cover?

## 2. Claim under examination

Enygma Public is documented as running on the Rayls Public Chain testnet with test tokens that have no value. Public observers cannot see the sender, recipient or amount of an ordinary shielded payment, while the deployment auditor can decrypt every shielded payment.

## 3. Scope

Enygma Public on Rayls Public Chain testnet only. It is not Enygma Sovereign and not evidence of a production mainnet deployment.

## 4. Evidence

- **Evidence IDs:** W3-PRIMARY-DOCS-001
- **Source IDs:** SRC-RAY-005, SRC-RAY-006

## 5. Observation

The official documentation describes Enygma Public as live on the Rayls Public Chain testnet using test tokens with no value; Rayls is the auditor for that deployment. Public observers can see registration information, shield/unshield events and shielded-payment metadata such as relayer, gas, nullifiers and encrypted commitments. For an ordinary shielded payment, the public cannot see sender, recipient or amount. The deployment auditor can decrypt every shielded payment; the relayer cannot see sender, recipient or amount. The documentation says the auditor cannot spend or move funds and that the contracts do not provide a freeze/pause/block function.

## 6. Finding

In the documented Enygma Public testnet deployment, ordinary shielded payment details are hidden from public observers but visible to the deployment auditor. This is a testnet-specific access boundary.

**Classification:** VERIFIED FACT (scoped to official documentation)

## 7. Interpretation

“Shielded from the public, not from the auditor” accurately describes this documented testnet model, provided it is not generalized to Enygma Sovereign or a production deployment.

## 8. Limitations

The tokens have no value and no independent transaction or auditor-view test was performed. The finding does not establish production deployment, commercial asset settlement or a regulator's legal authority. The one-auditor-per-deployment model is documented for this system; deployment implementation was not independently tested.

## 9. Confidence

High for the official testnet documentation; no production conclusion.

## 10. Reproduction / verification

Re-open SRC-RAY-005 and SRC-RAY-006. Compare the product/testnet status with the “Who sees what” table. Preserve the distinction between public events, shielded transfer fields, relayer visibility and auditor access.

## 11. Banking implication

This is a useful design reference for selective disclosure, but not evidence of production institutional settlement.

## 12. Related records

- **Evidence:** W3-PRIMARY-DOCS-001
- **Sources:** SRC-RAY-005, SRC-RAY-006
- **Open questions:** Q-W3-001
- **Master index:** [FINDINGS_LOG.md](../../FINDINGS_LOG.md)

---

*Documentation-level testnet finding only. It is not an independent transaction or production deployment test.*
