# FND-CAN-W3-PRIVACY-001 — Canton documents sub-transaction privacy with synchronizer-visible routing metadata

**Platform:** Canton Network  
**Research area:** Workflow 3 — Confidential institutional payments and asset transfers  
**Classification:** VERIFIED FACT (scoped to official documentation)  
**Adjudicated:** 2026-12-12.

## 1. Research question

Which transaction views can Canton participants see, and what metadata can synchronizers observe?

## 2. Claim under examination

Canton transactions are decomposed into stakeholder-specific views. Transaction content is selectively shared with entitled participant nodes, while synchronizers do not learn the encrypted transaction contents. Synchronizers can still observe specified routing and ordering metadata.

## 3. Scope

Canton Network protocol and application privacy documentation. No production bank deployment is included.

## 4. Evidence

- **Evidence IDs:** W3-PRIMARY-DOCS-001
- **Source IDs:** SRC-CAN-012, SRC-CAN-013

## 5. Observation

The Canton privacy guide describes transactions being decomposed into views delivered only to participant nodes entitled to see them under the stakeholder/party model. It says messages between participant nodes are end-to-end encrypted and selectively shared; synchronizers route and order messages without learning their contents. The AppDev privacy comparison separately lists synchronizer-visible routing/ordering metadata: message sizes, timestamps, confirmation results, validator IDs and party IDs.

## 6. Finding

Canton documents sub-transaction privacy for transaction content, but it does not hide all network metadata from synchronizers.

**Classification:** VERIFIED FACT (scoped to official documentation)

## 7. Interpretation

Canton's privacy model is selective disclosure of transaction views, not complete invisibility of network activity. A bank's confidentiality assessment should identify both the data content and metadata visible to each actor.

## 8. Limitations

No production Daml templates, participant topology, synchronizer deployment, bank application or operator configuration was inspected. The note verifies the documentation statements, not the behavior of a specific deployment.

## 9. Confidence

High for the contents of the cited official documentation; no independent production assessment.

## 10. Reproduction / verification

Re-open SRC-CAN-012 and SRC-CAN-013. Compare the privacy-model discussion of encrypted selective sharing with the AppDev table of synchronizer-visible metadata. Preserve the distinction between content and metadata.

## 11. Banking implication

Do not describe Canton as hiding all transaction metadata. Map visibility by actor and field, including synchronizers.

## 12. Related records

- **Evidence:** W3-PRIMARY-DOCS-001
- **Sources:** SRC-CAN-012, SRC-CAN-013
- **Open questions:** Q-W3-001
- **Master index:** [FINDINGS_LOG.md](../../FINDINGS_LOG.md)

---

*Documentation-level finding only. It is not a production deployment or transaction test.*
