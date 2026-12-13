# FND-CAN-USDCX-001 — Circle xReserve terms allocate partner-token responsibility to the partner

**Platform:** Canton Network  
**Research area:** Workflow 1 — Wholesale interbank payments and settlement  
**Classification:** VERIFIED FACT (scoped to Circle Developer Terms)  
**Adjudicated:** 2026-12-12.

## 1. Research question

What does the available evidence establish about this platform's role in wholesale interbank payments and settlement?

## 2. Claim under examination

Circle's xReserve Developer Terms state Circle does not take custody, possession or control of USDC deposited in the xReserve smart-contract wallet. The xReserve partner operates the partner-chain minting contracts; the partner-minted token is not issued by or redeemable with Circle.

## 3. Scope

General Circle xReserve framework; possible relevance to Canton USDCx.

## 4. Evidence

- **Evidence IDs:** CAN-USDCX-TERMS-001
- **Source IDs:** SRC-CAN-007

## 5. Observation

Published Circle Developer Terms.

## 6. Finding

Circle's xReserve Developer Terms state Circle does not take custody, possession or control of USDC deposited in the xReserve smart-contract wallet. The xReserve partner operates the partner-chain minting contracts; the partner-minted token is not issued by or redeemable with Circle.

**Classification:** VERIFIED FACT (scoped to Circle Developer Terms)

## 7. Interpretation

The partner-token issuer and its holder/redemption terms must be identified separately.

## 8. Limitations

No Canton-specific USDCx issuer agreement, contract, holder terms or redemption route independently inspected.

## 9. Confidence

High for terms text; low for applying them to a token without its own agreements.

## 10. Reproduction / verification

Re-open the listed source IDs and inspect the preserved capture identified by the evidence IDs. Confirm artifact path and SHA-256 in the Evidence Register and Raw Evidence Import Status. The 11 Workflow 1–2 raw capture directories were validated in the supplied transfer archive but are not present in this Git branch. The classification remains limited to the evidence originally inspected.

## 11. Banking implication

Distinguish issuer, reserve custodian, mint operator and redemption obligor.

## 12. Related records

- **Evidence:** CAN-USDCX-TERMS-001
- **Sources:** SRC-CAN-007
- **Open questions:** Q-W1-001
- **Master index:** [FINDINGS_LOG.md](../../FINDINGS_LOG.md)

---

*This per-finding record reorganizes the existing adjudication without changing its classification, confidence, scope, or evidentiary limits. It is not a new independent verification.*
