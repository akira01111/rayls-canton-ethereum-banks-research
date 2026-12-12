# Workflow 3 — Primary Documentation Review

**Evidence ID:** W3-PRIMARY-DOCS-001  
**Checked:** 2026-12-12  
**Type:** Curated documentation-review note; not a raw page archive, source-code audit, deployment audit or independent transaction test.

## Canton Network

**Sources**
- SRC-CAN-012 — https://docs.canton.network/overview/learn/privacy-model
- SRC-CAN-013 — https://docs.canton.network/appdev/modules/m2-privacy-differences

**Observed:** Transactions are decomposed into views delivered to participant nodes entitled to see them under the stakeholder/party model. Parties include signatories, observers and controllers; observer visibility is explicitly declared. The privacy guide describes synchronizers receiving encrypted message content, while the AppDev comparison separately lists routing/ordering metadata visible to synchronizers: message sizes, timestamps, confirmation results, validator IDs and party IDs. Do not describe Canton as hiding all metadata. Auditor access is an application pattern: a Daml observer can receive declared views and non-consuming audit choices can return selected information. The docs also describe audit-trail contracts/time-bounded patterns and warn that divulgence may reveal contracts to transaction stakeholders when fetched/used.

**Classification/limits:** VERIFIED FACT about official documentation. This does not prove a bank deployment uses these patterns, a regulator has access, or an application has no unintended divulgence.

## Ethereum Mainnet

**Sources**
- SRC-ETH-001 — https://ethereum.org/developers/docs/transactions/
- SRC-ETH-007 — https://ethereum.org/roadmap/privacy/
- SRC-ETH-011 — https://ethereum.org/developers/docs/consensus-mechanisms/pos/ (“Finality”).

**Observed:** Standard transactions include fields such as `from`, `to`, signature, nonce, value, optional input data and fee parameters; transactions are broadcast and resulting state changes propagate to nodes. The privacy roadmap treats private reads/writes as ongoing priorities, not proof of native confidentiality for ordinary Mainnet transactions. PoS finality uses checkpoint pairs supported by votes representing at least two-thirds of staked ETH; the docs say reverting finalized history would require at least one-third of staked ETH to be slashed. Calling Ethereum finality simply “probabilistic” omits finalized-checkpoint/economic finality.

**Classification/limits:** VERIFIED FACT about official documentation. Protocol finality is not legal discharge of a bank obligation or finality of an external cash leg.

## Rayls — Enygma Sovereign / Private Network

**Sources**
- SRC-RAY-008 — https://docs.rayls.com/docs/enygma-privacy-and-auditing
- SRC-RAY-009 — https://docs.rayls.com/docs/operating-a-rayls-private-network
- SRC-RAY-010 — https://docs.rayls.com/docs/a-warm-introduction-rayls-sovereign
- SRC-RAY-011 — https://docs.rayls.com/docs/cryptographic-foundations-of-enygma

**Observed:** Enygma Sovereign connects institution-run Rayls Sovereign chains through a Private Network Hub identified as Hyperledger Besu. Hub validators/members see metadata such as participant set (up to six), commitments, nullifiers, encrypted messages, token/time and mint/burn amount/participant; docs say they do not see ordinary transfer amounts, balances, receiver or sending wallet. The Private Network operator's Governance services hold an operator view secret key and decrypt cross-Hub traffic, including sender/receiver/amount, DvP terms and arbitrary inter-chain payloads. Same-institution activity that never reaches the Hub is outside this view. The operating guide says the operator is the auditor, institutions encrypt view keys to it, and no separate auditor key or scoped access is described. Reading is distinct from spending: participant spend keys remain with the institution. Separately, documented Hub controls allow a Hub ADMIN or appointed COMPLIANCE_OFFICER to freeze tokens/participants. The Sovereign overview's designated-regulator/selective-audit wording differs from the operating guide's operator-is-auditor/no-scoped-key description; this remains a role/scope ambiguity.

**Classification/limits:** VERIFIED FACT about current official documentation. No production configuration, live Hub traffic, actual regulator access, ACL or independent CTS security review was inspected.

## Rayls — Enygma Public

**Sources**
- SRC-RAY-005 — https://docs.rayls.com/docs/enygma-public
- SRC-RAY-006 — https://docs.rayls.com/docs/enygma-public-who-sees-what

**Observed:** Enygma Public is documented as live on Rayls Public Chain testnet using test tokens with no value; Rayls is the auditor for that deployment. Public observers can see registration details, shield/unshield address-token-amount events and shielded-payment metadata such as relayer, gas, nullifiers and encrypted commitments, but not sender/recipient/amount of an ordinary shielded payment. The deployment auditor can decrypt every shielded payment; the relayer cannot see sender/recipient/amount. Docs say the auditor cannot spend/move funds and contracts do not provide a freeze/pause/block function; one auditor per deployment.

**Classification/limits:** VERIFIED FACT about official documentation. This is not evidence of a production mainnet deployment or independent testnet transaction.

## Cryptographic scope — do not generalize “post-quantum”

Rayls maps ML-KEM-768 to view keys/key agreement and AES-256-GCM/HKDF-SHA3-256 to message/DvP encryption. It separately identifies Groth16 proofs over BN254 and Pedersen commitments over Baby Jubjub, and says those proof/commitment components are not resistant to a sufficiently large quantum computer. Open-source single-party setup keys are development/testing material; production should use a multi-party ceremony.

**Classification/limits:** VERIFIED FACT about documentation, not an independent cryptographic audit or production trusted-setup review.

## Overall limitation

This note records what the listed official pages stated when checked on 2026-12-12. It is not a raw page archive, source-code review, deployment-configuration review, regulator-access test, transaction test or independent confirmation of production operation. Findings based on it remain documentation-level until further evidence is collected.
