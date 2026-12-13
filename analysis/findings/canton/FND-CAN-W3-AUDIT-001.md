# FND-CAN-W3-AUDIT-001 — Canton supports application-configured observer and selective audit patterns

**Platform:** Canton Network  
**Research area:** Workflow 3 — Confidential institutional payments and asset transfers  
**Classification:** VERIFIED FACT (scoped to official documentation)  
**Adjudicated:** 2026-12-12.

## 1. Research question

How can a Canton application provide an auditor with selected contract visibility, and what access does that not establish?

## 2. Claim under examination

Canton application documentation describes an auditor being declared as a Daml observer, with non-consuming audit choices able to return selected information. It also describes audit-trail contracts and time-bounded patterns. This is an application-configured pattern, not an automatic network-wide regulator role.

## 3. Scope

Canton Daml application visibility and audit patterns. No particular bank or regulator deployment is included.

## 4. Evidence

- **Evidence IDs:** W3-PRIMARY-DOCS-001
- **Source IDs:** SRC-CAN-012, SRC-CAN-013

## 5. Observation

The Canton privacy guide describes observers as parties whose visibility is declared by the application. It describes Daml audit patterns in which an observer can receive the views they are entitled to see and non-consuming choices can return selected information without consuming the contract. The documentation also describes audit-trail and time-bounded patterns, while warning that divulgence can make contract information visible to transaction stakeholders when contracts are fetched or used.

## 6. Finding

Canton documents application-configured observer and selective-audit patterns. It does not give every regulator automatic access to every transaction; the actual view depends on application declarations, choices and divulgence behavior.

**Classification:** VERIFIED FACT (scoped to official documentation)

## 7. Interpretation

A bank can design an application to disclose selected contract information to an auditor. The scope, retention, authority and revocation model must be established by the application and its governance arrangements. An observer role should not be confused with a universal regulator privilege.

## 8. Limitations

No deployed bank Daml template, regulator onboarding, actual auditor credential, access-control configuration or divulgence path was tested.

## 9. Confidence

High for documented application patterns; no production deployment conclusion.

## 10. Reproduction / verification

Re-open SRC-CAN-012 and SRC-CAN-013. Inspect the observer, non-consuming choice, audit-trail, time-bound and divulgence descriptions. This is a documentation review, not a live role-permission test.

## 11. Banking implication

Define the auditor's contractual authority and the exact data view separately from the network's general privacy model.

## 12. Related records

- **Evidence:** W3-PRIMARY-DOCS-001
- **Sources:** SRC-CAN-012, SRC-CAN-013
- **Open questions:** Q-W3-001
- **Master index:** [FINDINGS_LOG.md](../../FINDINGS_LOG.md)

---

*Documentation-level finding only. It is not a production deployment or transaction test.*
