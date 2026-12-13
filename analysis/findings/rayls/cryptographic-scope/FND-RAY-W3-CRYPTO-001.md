# FND-RAY-W3-CRYPTO-001 — Enygma's post-quantum properties apply to selected primitives, not its entire cryptographic stack

**Platform:** Rayls  
**Research area:** Workflow 3 — Confidential institutional payments and asset transfers  
**Classification:** VERIFIED FACT (scoped to official documentation)  
**Adjudicated:** 2026-12-12.

## 1. Research question

Who can observe confidential institutional transfers, and under what access conditions?

## 2. Claim under examination

Rayls maps ML-KEM-768 to view keys/key agreement and AES-256-GCM/HKDF-SHA3-256 to message/DvP encryption. It identifies Groth16 proofs over BN254 and Pedersen commitments over Baby Jubjub and says these proof/commitment components are not resistant to a sufficiently large quantum computer. Open-source single-party setup keys are development/testing material; production should use a multi-party ceremony.

## 3. Scope

Enygma cryptographic design in Rayls docs.

## 4. Evidence

- **Evidence IDs:** W3-PRIMARY-DOCS-001
- **Source IDs:** SRC-RAY-011

## 5. Observation

The original master finding does not contain a separate Direct support field. The observation is limited to content described in the cited source(s) and evidence record; no additional observation has been inferred during restructuring.

## 6. Finding

Rayls maps ML-KEM-768 to view keys/key agreement and AES-256-GCM/HKDF-SHA3-256 to message/DvP encryption. It identifies Groth16 proofs over BN254 and Pedersen commitments over Baby Jubjub and says these proof/commitment components are not resistant to a sufficiently large quantum computer. Open-source single-party setup keys are development/testing material; production should use a multi-party ceremony.

**Classification:** VERIFIED FACT (scoped to official documentation)

## 7. Interpretation

ML-KEM-768 applies to specific key-agreement/view-key functions; it does not make every proof, commitment or system component post-quantum.

## 8. Limitations

Documentation review, not independent crypto audit, formal verification or production setup review.

## 9. Confidence

High for docs' primitive mapping/caveats.

## 10. Reproduction / verification

Curated review of official documentation only; not a raw page archive, source-code audit, deployment audit, regulator-access test, or independent transaction test. Re-open the listed sources and verify exact sections, version, date, and context.

## 11. Banking implication

Describe each primitive and role; avoid blanket post-quantum claims.

## 12. Related records

- **Evidence:** W3-PRIMARY-DOCS-001
- **Sources:** SRC-RAY-011
- **Open questions:** Q-W3-001; Q-RAY-001; Q-RAY-002 where relevant
- **Master index:** [FINDINGS_LOG.md](../../FINDINGS_LOG.md)

---

*This per-finding record reorganizes the existing adjudication without changing its classification, confidence, scope, or evidentiary limits. It is not a new independent verification.*
