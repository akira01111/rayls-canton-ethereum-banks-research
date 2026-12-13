# FND-CROSS-ECB-PONTES-001 — ECB describes Pontes as central-bank-money settlement for tokenized assets

**Platform:** Cross-platform — Eurosystem settlement infrastructure  
**Research area:** Workflow 2 — Tokenized assets and collateral lifecycle  
**Classification:** OFFICIAL CLAIM  
**Adjudicated:** 2026-12-12.

## 1. Research question

What settlement function does Pontes provide at initial launch, and which finality capability is planned for a later phase?

## 2. Claim under examination

The ECB's 21 Sep 2026 announcement says the Eurosystem launched Pontes to enable wholesale transactions in tokenized assets to settle in central bank money. A later ECB presentation dated 8 Dec 2026 distinguishes initial Pontes functionality from a planned enhancement for settlement finality in the Eurosystem DLT.

## 3. Scope

Eurosystem settlement infrastructure used alongside external DLT asset ledgers. The finding distinguishes central-bank-money cash settlement from finality within the Eurosystem DLT.

## 4. Evidence

- **Evidence IDs:** CROSS-ECB-PONTES-001, CROSS-ECB-PONTES-ROADMAP-001
- **Source IDs:** SRC-CROSS-001, SRC-CROSS-003

## 5. Observation

The ECB's 21 Sep press release describes Pontes as enabling wholesale tokenized-asset transactions to settle in central bank money. Its 8 Dec 2026 presentation says Pontes initially launched on 21 Sep 2026 to bring central bank money to tokenized markets. The presentation shows that, at the initial stage, settlement finality remains in T2 RTGS. It places settlement finality with tokenized central bank money in the Eurosystem DLT in the “Initial Enhancements” phase planned for mid-2027.

## 6. Finding

Pontes' initial launch provides a route for settlement of tokenized-asset transactions in central bank money. The ECB's Dec 2026 presentation says finality in the Eurosystem DLT is a planned mid-2027 enhancement, not a capability that should be described as already live at initial launch.

**Classification:** OFFICIAL CLAIM (scoped to ECB launch and roadmap statements)

## 7. Interpretation

Pontes should be analyzed as a separate cash-settlement rail connected to a DLT asset ledger. The settlement asset, the current finality arrangement in T2 RTGS, and the future finality arrangement in Eurosystem DLT are distinct layers.

## 8. Limitations

No individual Pontes settlement record, transaction-specific legal agreement, integration contract or operating rulebook was independently inspected. The 8 Dec presentation is an official roadmap statement; it is not proof that the mid-2027 enhancement has been delivered. Its PDF text was reviewed, but a page screenshot could not be obtained in the research tool.

## 9. Confidence

High for the contents of the two ECB statements; no independent verification of any individual settlement or later implementation.

## 10. Reproduction / verification

Re-open SRC-CROSS-001 and SRC-CROSS-003. In the ECB presentation “Pontes in motion” dated 8 Dec 2026, compare the initial-launch timeline and the “First enhancements (mid-2027)” description of settlement finality in the Eurosystem DLT. Keep the presentation's future-tense roadmap wording.

## 11. Banking implication

When comparing tokenized asset systems, identify where the asset leg runs, where the cash leg settles, and which system currently provides legal/protocol finality. Do not attribute Pontes cash-money settlement or its future DLT-finality roadmap to Ethereum itself.

## 12. Related records

- **Evidence:** CROSS-ECB-PONTES-001, CROSS-ECB-PONTES-ROADMAP-001
- **Sources:** SRC-CROSS-001, SRC-CROSS-003
- **Open questions:** Q-CROSS-PONTES-001, Q-W2-001
- **Master index:** [FINDINGS_LOG.md](../../FINDINGS_LOG.md)

---

*This is a source-document finding, not independent verification of a Pontes transaction or delivery of a future enhancement.*
