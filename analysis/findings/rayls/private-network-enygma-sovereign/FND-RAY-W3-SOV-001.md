# FND-RAY-W3-SOV-001 — Enygma Sovereign gives the Private Network operator cross-Hub visibility and separate control powers

**Platform:** Rayls — Private Network / Enygma Sovereign  
**Research area:** Workflow 3 — Confidential institutional payments and asset transfers  
**Classification:** VERIFIED FACT (scoped to official technical documentation)  
**Adjudicated:** 2026-12-12.

## 1. Research question

Which metadata and transfer details can Hub members, the Private Network operator and participating institutions see in Enygma Sovereign?

## 2. Claim under examination

Enygma Sovereign limits ordinary transfer detail visibility for Hub members, while the Private Network operator's Governance services can decrypt cross-Hub traffic. The operator's view authority is distinct from spending authority and from separate Hub freeze permissions.

## 3. Scope

Enygma Sovereign across institution-run Rayls Sovereign chains connected through a Rayls Private Network Hub identified in the documentation as Hyperledger Besu. This is an architecture/documentation assessment, not an assessment of a specific production Hub.

## 4. Evidence

- **Evidence IDs:** W3-PRIMARY-DOCS-001
- **Source IDs:** SRC-RAY-008, SRC-RAY-009, SRC-RAY-010, SRC-RAY-011

## 5. Observation

The documentation review records that Hub validators/members can see Hub-facing metadata, including commitments, nullifiers, encrypted messages, token/time, mint/burn amount and participant information. It also records a participant-set field. Separately, the cryptographic documentation describes payment proof circuits with anonymity-set sizes k=2, 3, 4, 5 and 6; this is the proof-circuit anonymity-set size, not the number of Hub validators.

The reviewed docs state that Hub members cannot see ordinary transfer amounts, balances, receiver or sending wallet. The Private Network operator's Governance services hold an operator view secret key and can decrypt cross-Hub traffic, including sender, receiver, amount, DvP terms and arbitrary inter-chain payloads. Activity confined to one institution's Sovereign chain and never routed through the Hub is outside this cross-Hub view. The operating guide describes the operator as the auditor, with participant view keys encrypted to the operator; it does not describe a separate auditor key or scoped audit key. Participant spend keys remain with the institution. Separate Hub ADMIN / COMPLIANCE_OFFICER permissions can freeze participants or tokens.

## 6. Finding

Official documentation describes ordinary transfer details as hidden from peer Hub members but visible to the Private Network operator for cross-Hub traffic. Operator viewing access does not itself provide an institution's spending key. Hub freezing is a separate governance permission.

**Classification:** VERIFIED FACT (scoped to official technical documentation)

## 7. Interpretation

The confidentiality boundary is not simply “private from validators.” Institutions must account for the operator's cross-Hub view and separately assess its operational and governance controls. Viewing, spending and freezing are distinct capabilities.

## 8. Limitations

No production configuration, live Hub traffic, CTS isolation, actual regulator access, ACL, key-custody setup or independent security review was inspected. The Sovereign overview's designated-regulator / selective-audit wording differs from the operating guide's operator-is-auditor / no-scoped-key description. The role and deployment scope remain unresolved; see Q-RAY-002.

## 9. Confidence

High for the current official documentation statements; production behavior and actual deployment permissions remain unverified.

## 10. Reproduction / verification

Re-open SRC-RAY-008 through SRC-RAY-011. Compare the Enygma privacy/audit guide, Private Network operating guide, Sovereign overview and cryptographic foundations. In particular, distinguish Hub participant metadata from the k=2–6 proof-circuit anonymity-set options.

## 11. Banking implication

A bank should assess the Hub operator's visibility separately from peer-member visibility, then verify the actual CTS/key custody, operator permissions and freeze authority in its deployed network.

## 12. Related records

- **Evidence:** W3-PRIMARY-DOCS-001
- **Sources:** SRC-RAY-008, SRC-RAY-009, SRC-RAY-010, SRC-RAY-011
- **Open questions:** Q-W3-001, Q-RAY-001, Q-RAY-002
- **Master index:** [FINDINGS_LOG.md](../../FINDINGS_LOG.md)

---

*Documentation-level finding only. No live Hub transaction or production key-access boundary was tested.*
