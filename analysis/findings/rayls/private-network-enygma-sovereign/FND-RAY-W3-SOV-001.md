# FND-RAY-W3-SOV-001 — Enygma Sovereign gives the Private Network operator cross-Hub visibility and separate control powers

**Platform:** Rayls  
**Research area:** Workflow 3 — Confidential institutional payments and asset transfers  
**Classification:** VERIFIED FACT (scoped to official technical documentation)  
**Adjudicated:** 2026-12-12.

## 1. Research question

Who can observe confidential institutional transfers, and under what access conditions?

## 2. Claim under examination

Hub validators/members see metadata such as participant set (up to six), commitments, nullifiers, encrypted messages, token/time and mint/burn amount/participant; docs say they do not see ordinary transfer amounts, balances, receiver or sending wallet. The Private Network operator's Governance services hold an operator view secret key and decrypt cross-Hub traffic, including sender/receiver/amount, DvP terms and arbitrary inter-chain payloads. Same-institution activity that never reaches the Hub is outside this view.

## 3. Scope

Enygma Sovereign across Rayls Sovereign chains connected by a Private Network Hub.

## 4. Evidence

- **Evidence IDs:** W3-PRIMARY-DOCS-001
- **Source IDs:** SRC-RAY-008, SRC-RAY-009, SRC-RAY-010

## 5. Observation

The original master finding does not contain a separate Direct support field. The observation is limited to content described in the cited source(s) and evidence record; no additional observation has been inferred during restructuring.

## 6. Finding

Hub validators/members see metadata such as participant set (up to six), commitments, nullifiers, encrypted messages, token/time and mint/burn amount/participant; docs say they do not see ordinary transfer amounts, balances, receiver or sending wallet. The Private Network operator's Governance services hold an operator view secret key and decrypt cross-Hub traffic, including sender/receiver/amount, DvP terms and arbitrary inter-chain payloads. Same-institution activity that never reaches the Hub is outside this view.

**Classification:** VERIFIED FACT (scoped to official technical documentation)

## 7. Interpretation

Ordinary transfer details are hidden from peer members, but not from the operator/auditor for cross-Hub activity. Reading is distinct from spending; token freezing is a separate Hub permission.

## 8. Limitations

No production configuration/live Hub traffic inspected. Product-level designated-regulator/selective-audit wording differs from the operating guide's operator-is-auditor/no-scoped-key description. See Q-RAY-002.

## 9. Confidence

High for current docs; production behavior unverified.

## 10. Reproduction / verification

Curated review of official documentation only; not a raw page archive, source-code audit, deployment audit, regulator-access test, or independent transaction test. Re-open the listed sources and verify exact sections, version, date, and context.

## 11. Banking implication

Assess Hub operator visibility and separately assess freeze permissions.

## 12. Related records

- **Evidence:** W3-PRIMARY-DOCS-001
- **Sources:** SRC-RAY-008, SRC-RAY-009, SRC-RAY-010
- **Open questions:** Q-W3-001; Q-RAY-001; Q-RAY-002 where relevant
- **Master index:** [FINDINGS_LOG.md](../../FINDINGS_LOG.md)

---

*This per-finding record reorganizes the existing adjudication without changing its classification, confidence, scope, or evidentiary limits. It is not a new independent verification.*
