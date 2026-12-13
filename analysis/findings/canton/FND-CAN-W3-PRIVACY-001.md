# FND-CAN-W3-PRIVACY-001 — Canton documents sub-transaction privacy with synchronizer-visible routing metadata

**Platform:** Canton Network  
**Research area:** Workflow 3 — Confidential institutional payments and asset transfers  
**Classification:** VERIFIED FACT (scoped to official documentation)  
**Adjudicated:** 2026-12-12.

## 1. Research question

Who can observe confidential institutional transfers, and under what access conditions?

## 2. Claim under examination

Canton transactions are decomposed into views delivered to participant nodes entitled to see them under the stakeholder/party model. The AppDev comparison lists synchronizer-visible routing/ordering metadata including message sizes, timestamps, confirmation results, validator IDs and party IDs.

## 3. Scope

Canton Network protocol/application privacy design.

## 4. Evidence

- **Evidence IDs:** W3-PRIMARY-DOCS-001
- **Source IDs:** SRC-CAN-012, SRC-CAN-013

## 5. Observation

The original master finding does not contain a separate Direct support field. The observation is limited to content described in the cited source(s) and evidence record; no additional observation has been inferred during restructuring.

## 6. Finding

Canton transactions are decomposed into views delivered to participant nodes entitled to see them under the stakeholder/party model. The AppDev comparison lists synchronizer-visible routing/ordering metadata including message sizes, timestamps, confirmation results, validator IDs and party IDs.

**Classification:** VERIFIED FACT (scoped to official documentation)

## 7. Interpretation

Canton offers stakeholder-scoped content privacy, not invisibility of all network metadata.

## 8. Limitations

No bank deployment, Daml templates, topology or operator configuration was inspected.

## 9. Confidence

High for documentation contents; not an independent production assessment.

## 10. Reproduction / verification

Curated review of official documentation only; not a raw page archive, source-code audit, deployment audit, regulator-access test, or independent transaction test. Re-open the listed sources and verify exact sections, version, date, and context.

## 11. Banking implication

Compare confidentiality by actor and field, not only “private/public”.

## 12. Related records

- **Evidence:** W3-PRIMARY-DOCS-001
- **Sources:** SRC-CAN-012, SRC-CAN-013
- **Open questions:** Q-W3-001; Q-RAY-001; Q-RAY-002 where relevant
- **Master index:** [FINDINGS_LOG.md](../../FINDINGS_LOG.md)

---

*This per-finding record reorganizes the existing adjudication without changing its classification, confidence, scope, or evidentiary limits. It is not a new independent verification.*
