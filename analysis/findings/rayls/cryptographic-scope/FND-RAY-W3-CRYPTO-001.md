# FND-RAY-W3-CRYPTO-001 — Enygma's post-quantum properties apply to selected primitives, not its entire cryptographic stack

**Platform:** Rayls — Enygma cryptographic design  
**Research area:** Workflow 3 — Confidential institutional payments and asset transfers  
**Classification:** VERIFIED FACT (scoped to official documentation)  
**Adjudicated:** 2026-12-12.

## 1. Research question

Which cryptographic primitives protect Enygma's view keys, messages, commitments and proofs, and which components are not post-quantum resistant?

## 2. Claim under examination

Enygma uses ML-KEM-768 for view-key/key-agreement functions and AES-256-GCM with HKDF-SHA3-256 for message and DvP-term encryption. Its Groth16 proofs over BN254 and Pedersen commitments over Baby Jubjub are not resistant to a sufficiently capable quantum computer. Development single-party setup keys are not suitable as production setup keys.

## 3. Scope

Enygma cryptographic design as described in the official Rayls cryptographic-foundations documentation. This is not an independent cryptographic audit.

## 4. Evidence

- **Evidence IDs:** W3-PRIMARY-DOCS-001
- **Source IDs:** SRC-RAY-011

## 5. Observation

The documentation maps ML-KEM-768 to view keys and participant key agreement. It maps AES-256-GCM with HKDF-SHA3-256 to encryption of transaction messages and DvP terms. It identifies Groth16 zero-knowledge proofs over BN254 and Pedersen commitments over Baby Jubjub, and explicitly states that these proof and commitment components are not resistant to a sufficiently large quantum computer. The docs say the open-source single-party setup keys are for development/testing and that production should use keys from a multi-party ceremony. They describe ML-KEM-768 as post-quantum key agreement; this does not make every proof, commitment or signature in the system post-quantum.

## 6. Finding

The documented post-quantum property is limited to selected key-agreement/view-key functions. The full Enygma cryptographic stack is not wholly post-quantum resistant.

**Classification:** VERIFIED FACT (scoped to official documentation)

## 7. Interpretation

Security claims must name the primitive and its function. “Post-quantum Enygma” without this qualification would overstate the documented protection because proof and commitment components retain quantum-vulnerable assumptions.

## 8. Limitations

No source-code audit, formal verification, cryptographic attack analysis, production trusted-setup review or independent validation of implementation parameters was performed.

## 9. Confidence

High for the primitive mapping and limitations stated in the cited official documentation; no independent cryptographic conclusion.

## 10. Reproduction / verification

Re-open SRC-RAY-011. Compare the primitive table, key-use description, trusted-setup notes and “Quantum computers” component table.

## 11. Banking implication

Describe each primitive, its purpose and its quantum-resistance boundary. Do not characterize the complete stack as quantum-safe.

## 12. Related records

- **Evidence:** W3-PRIMARY-DOCS-001
- **Sources:** SRC-RAY-011
- **Open questions:** Q-W3-001, Q-RAY-001, Q-RAY-002
- **Master index:** [FINDINGS_LOG.md](../../FINDINGS_LOG.md)

---

*Documentation-level finding only. It is not an independent cryptographic audit or production setup review.*
