# FND-CAN-W3-AUDIT-001 — Canton supports application-configured observer and selective audit patterns

**Platform:** Canton Network  
**Research area:** Workflow 3 — Confidential institutional payments and asset transfers  
**Classification:** VERIFIED FACT (scoped to official documentation)  
**Adjudicated:** 2026-12-12.

## 1. Research question

Who can observe confidential institutional transfers, and under what access conditions?

## 2. Claim under examination

Canton illustrates an auditor declared as a Daml observer and non-consuming audit choices returning selected information. It also describes audit-trail contracts/time-bounded access. Observer access is application-configured, not an automatic global regulator role; divulgence can reveal contracts to transaction stakeholders when fetched/used.

## 3. Scope

Canton Daml application visibility and audit patterns.

## 4. Evidence

- **Evidence IDs:** W3-PRIMARY-DOCS-001
- **Source IDs:** SRC-CAN-012

## 5. Observation

The original master finding does not contain a separate Direct support field. The observation is limited to content described in the cited source(s) and evidence record; no additional observation has been inferred during restructuring.

## 6. Finding

Canton illustrates an auditor declared as a Daml observer and non-consuming audit choices returning selected information. It also describes audit-trail contracts/time-bounded access. Observer access is application-configured, not an automatic global regulator role; divulgence can reveal contracts to transaction stakeholders when fetched/used.

**Classification:** VERIFIED FACT (scoped to official documentation)

## 7. Interpretation

Canton can support controlled read-only-style audit visibility; scope depends on the Daml model and workflow.

## 8. Limitations

Design pattern only; no particular bank/regulator deployment verified.

## 9. Confidence

High for documented patterns.

## 10. Reproduction / verification

Curated review of official documentation only; not a raw page archive, source-code audit, deployment audit, regulator-access test, or independent transaction test. Re-open the listed sources and verify exact sections, version, date, and context.

## 11. Banking implication

Define audit scope, authority, retention and revocation in application/governance design.

## 12. Related records

- **Evidence:** W3-PRIMARY-DOCS-001
- **Sources:** SRC-CAN-012
- **Open questions:** Q-W3-001; Q-RAY-001; Q-RAY-002 where relevant
- **Master index:** [FINDINGS_LOG.md](../../FINDINGS_LOG.md)

---

*This per-finding record reorganizes the existing adjudication without changing its classification, confidence, scope, or evidentiary limits. It is not a new independent verification.*
