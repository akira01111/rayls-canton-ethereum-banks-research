# Source Register

**Research question:** Canton vs Ethereum for banks: which is better?  
**Checkpoint:** 13 December 2026. Registration does not mean a source supports every claim attached to its topic.

## Canton Network

| Source ID | Source / locator | Type, date and caveat |
|---|---|---|
| SRC-CAN-001 | https://www.canton.network/protocol | Official protocol overview. Checked 2026-12-12. Protocol-level description, not an independent deployment audit. |
| SRC-CAN-002 | https://www.canton.network/faq | Official FAQ on privacy, transaction visibility and Global Synchronizer. Checked 2026-12-12. Treat as official claims. |
| SRC-CAN-003 | https://docs.digitalasset.com/build/3.4/explanations/parties-users.html | Digital Asset docs build 3.4, parties and participant-local users. Checked 2026-12-12. |
| SRC-CAN-004 | https://docs.digitalasset.com/operate/3.4/tutorials/install.html | Digital Asset docs build 3.4, “Setting up a Synchronizer”. Checked 2026-12-12. Tutorial/configuration context, not a deployment audit. |
| SRC-CAN-005 | https://www.icmagroup.org/assets/documents/Regulatory/Repo/ICMA-report-DLT-and-repo-part-I-June-2026-040626.pdf | ICMA, DLT and repo, Part I, June 2026, Annex IV p.58. Checked 2026-12-12. Finding is scoped to report contents, not legal validation or current ledger state. |
| SRC-CAN-006 | https://www.canton.network/canton-network-press-releases/cantons-industry-working-group-advances-cross-border-collateral-mobility-on-canton | Canton / Digital Asset press release, 24 Feb 2026. Official announcement of tokenized Gilt repo and DiSH Cash; no independent transaction record inspected. |
| SRC-CAN-007 | https://console.circle.com/legal/developer-terms | Circle Developer Terms, xReserve section. Checked 2026-12-12. General contractual framework; Canton USDCx holder rights remain unverified. |
| SRC-CAN-008 | https://wholesale.banking.societegenerale.com/fileadmin/user_upload/groupe_AMER/pdf/Societe_Generale_Completes_Tokenized_US_Treasury_Collateral_Transaction_on_Canton.pdf | Société Générale press release, 2 Nov 2026. Indexed PDF text inspected; original PDF bytes not preserved in prior local capture. Official claim, not independent verification. |
| SRC-CAN-009 | https://github.com/canton-foundation/cips/blob/main/cip-0115/cip-0115.md | Canton Foundation CIP-0115, approved 27 Apr 2026. Proposal criteria do not themselves prove completion. |
| SRC-CAN-010 | CantonNews — Société Générale details $10 million tokenized Treasury collateral move on Canton | Secondary article; published 3 Nov 2026, updated 27 Nov 2026. URL: https://cantonnews.org/soci-t-g-n-rale-details-10-million-tokenized-treasury-collateral-move-on-canton | Context for the earlier July 15 collateral milestone / 30 Sep Tokenomics approval and for the unresolved July–November duplicate question. The article is secondary reporting, not transaction-level proof. |
| SRC-CAN-011 | https://lists.sync.global/g/tokenomics-announce/topic/tokenomics_outcomes_dec_9th/122676151 | Tokenomics Outcomes, 9 Dec 2026. The direct topic page remains inaccessible to this review. The official group's expanded message index additionally exposes an indexed excerpt stating that CIP-0115 was reviewed/approved as complete, recording a weight-1 release request for SG Forge USDCV/EURCV deployment and listing two Canton MainNet partyIDs with 71%/29% rate labels plus lock/reward partyIDs. This establishes only the contents of the indexed official notice; it does not expose a transaction hash, notional, transfer record or proof that the >=USD 10m Deliverable 5 criterion was met. |
| SRC-CAN-012 | https://docs.canton.network/overview/learn/privacy-model | Official Canton privacy model. Checked 2026-12-12; covers stakeholder/sub-transaction privacy, observer audit patterns and divulgence. Application documentation, not deployment audit. |
| SRC-CAN-013 | https://docs.canton.network/appdev/modules/m2-privacy-differences | Official Canton AppDev privacy comparison. Checked 2026-12-12; lists synchronizer-visible routing/ordering metadata. Not an independent evaluation.
| SRC-CAN-014 | https://lists.sync.global/g/tokenomics-announce/message/391 | Tokenomics Outcomes, 30 Sep 2026. Records CIP-0115 Milestone #1 as completed, with approval date 27 Apr 2026, delivery date 15 Jul 2026 and a weight-2 release request. Official outcome notice; not a transaction-level record. |
| SRC-CAN-015 | https://lists.sync.global/g/tokenomics-announce/message/397 | Tokenomics Outcomes, 21 Oct 2026. Records that Canton Coin allocation values for the previously announced completed CIP-0115 Milestone #1 were confirmed by two entities and submitted for on-chain approval/distribution. The allocation process is not proof of a distinct collateral transaction or the November disclosure's identity. |

## Ethereum Mainnet

| Source ID | Source / locator | Type, date and caveat |
|---|---|---|
| SRC-ETH-001 | https://ethereum.org/developers/docs/transactions/ | Ethereum.org transaction documentation. Checked 2026-12-12. |
| SRC-ETH-002 | https://ethereum.org/staking/ | Ethereum.org proof-of-stake/staking documentation. Checked 2026-12-12. Verify exact technical subpage before detailed finality claims. |
| SRC-ETH-003 | https://ethereum.org/developers/docs/smart-contracts/ | Ethereum.org smart-contract documentation. Checked 2026-12-12. |
| SRC-ETH-004 | https://github.com/ethereum/consensus-specs/tree/4285d8aeeb2da9b19fa0eb2c80240671601be2ba | Consensus specifications pinned to commit 4285d8aeeb2da9b19fa0eb2c80240671601be2ba. Do not silently substitute the latest branch. |
| SRC-ETH-005 | https://github.com/ethereum/execution-specs | Ethereum Execution Layer Specifications / EELS. The earlier review used a moving default branch; no commit was pinned. |
| SRC-ETH-006 | https://ethereum.org/privacy/ethereum/ | Ethereum.org privacy documentation, last updated 17 Nov 2026. Ecosystem privacy tools are not native Mainnet confidentiality. |
| SRC-ETH-007 | https://ethereum.org/roadmap/privacy/ | Ethereum privacy roadmap, last updated 13 Oct 2026. Roadmap, not deployment proof. |
| SRC-ETH-008 | https://www.jpmorgan.com/payments/newsroom/jpm-coin-live-on-ethereum | J.P. Morgan announcement, 19 Oct 2026, JPMD on Ethereum L1 for institutional clients. No contract/transfer independently inspected. |
| SRC-ETH-009 | https://www.circle.com/legal/usdc-terms | Circle USDC Terms, last updated 15 Oct 2026. Applies outside the EEA; EEA holders use separate terms. |
| SRC-ETH-010 | https://www.dzbank.de/content/dzbank/de/home/ueber-uns/presse/aktuelle-mitteilungen/schwerpunktthemen/2026/smart-bond-contract-auf-ethereum--dz-bank-und-nrw-bank-wickeln-t.html | DZ BANK announcement, 17 Nov 2026. Transaction report: https://www.dzbank.de/content/dam/dzbank/ueber-uns/presse/downloads/2026/Transactionreport_SmartBondContract_NRW.BANK_DZBANK_112026.pdf. No tx hash independently inspected. |
| SRC-ETH-011 | https://ethereum.org/developers/docs/consensus-mechanisms/pos/ | Official Ethereum PoS documentation. Checked 2026-12-12; “Finality” describes checkpoint finality and economic slashing conditions for reverting finalized blocks. Not legal bank settlement finality. |

## Rayls — third architectural reference only

| Source ID | Source / locator | Type, date and caveat |
|---|---|---|
| SRC-RAY-001 | https://docs.rayls.com/docs/rayls-high-level-architecture | Official high-level architecture. Checked 2026-12-12; product descriptions require independent deployment evidence. |
| SRC-RAY-002 | https://docs.rayls.com/docs/private-network-architecture | Official Private Network Technical Architecture. Does not prove every deployment's configuration or ACL. |
| SRC-RAY-003 | https://docs.rayls.com/docs/rayls-sovereign-architecture | Official Rayls Sovereign architecture and components. Production controls require deployment evidence. |
| SRC-RAY-004 | https://docs.rayls.com/docs/a-warm-introduction-to-rayls-enygma | Official Enygma overview / Sovereign description. Keep separate from Enygma Public. |
| SRC-RAY-005 | https://docs.rayls.com/docs/enygma-public | Official Enygma Public docs; testnet status is not mainnet production evidence. |
| SRC-RAY-006 | https://docs.rayls.com/docs/enygma-public-who-sees-what | Official Enygma Public visibility and auditor model; does not independently prove deployment key custody. |
| SRC-RAY-007 | https://docs.rayls.com/docs/a-warm-intro-do-rayls-public-chain | Official Rayls Public Chain reference. Earlier snapshots conflict on client attribution; do not make a definitive client claim until reconciled. |
| SRC-RAY-008 | https://docs.rayls.com/docs/enygma-privacy-and-auditing | Official Enygma Sovereign privacy/auditing description; does not prove deployment-specific access controls or CTS isolation. |
| SRC-RAY-009 | https://docs.rayls.com/docs/operating-a-rayls-private-network | Official Rayls Private Network operating guide. Checked 2026-12-12; documents Hub operator, Governance Listener, operator view key, Auditor=operator and no scoped auditor access. Not a production audit. |
| SRC-RAY-010 | https://docs.rayls.com/docs/a-warm-introduction-rayls-sovereign | Official Rayls Sovereign overview. Checked 2026-12-12; describes designated auditor/Auditor View wording; read alongside SRC-RAY-009. |
| SRC-RAY-011 | https://docs.rayls.com/docs/cryptographic-foundations-of-enygma | Official Enygma crypto foundations. Checked 2026-12-12; documents ML-KEM/AES use, Groth16/BN254 and Pedersen limits, trusted-setup guidance. Not an independent audit.

## Cross-comparison

| Source ID | Source / locator | Type, date and caveat |
|---|---|---|
| SRC-CROSS-001 | https://www.ecb.europa.eu/press/pr/date/2026/html/ecb.pr260921~e754847a7b.mt.html | ECB Pontes press release, 21 Sep 2026. Official description; no individual settlement record. |
| SRC-CROSS-002 | https://www.dtcc.com/products-and-services/digital-assets/tokenization | DTCC Tokenization Service product documentation. Official claims; not volume/adoption evidence or independent legal advice. |
| SRC-CROSS-003 | https://www.ecb.europa.eu/press/intro/events/shared/pdf/20261208/Pontes-in-motion.pdf | ECB presentation “Pontes in motion”, 8 Dec 2026, slides/pages 3–4 (deck numbering). Official roadmap; PDF text reviewed, but no screenshot or raw PDF archived. It records Eurosystem DLT finality as a mid-2027 enhancement. |

## Source-use rules

- Record the exact section, page, commit, contract, transaction, block or line range for any material claim.
- Official claim is not equivalent to verified fact.
- A proposal, product page, roadmap or press release does not prove live activity unless it explicitly records it and supporting artifacts are inspected.
- SRC-CAN-010's URL has been restored and captured locally; retain it as secondary context only, not transaction-level proof.
- SRC-CAN-011 remains supported by indexed excerpts rather than a preserved full message. The expanded official message index adds MainNet partyID/rate information, but no transaction hash, notional or underlying evidence.
- SRC-CAN-012/013 describe Canton privacy and synchronizer metadata; do not summarize this as zero metadata visibility or automatic regulator access.
- SRC-RAY-009 is the specific Private Network operating guide. Read SRC-RAY-010's product-level Auditor View wording alongside it; current docs do not establish a separate/scoped auditor key.
- SRC-RAY-011 limits post-quantum properties to selected primitives; do not call all Enygma proofs/commitments quantum-resistant.
- Rayls materials are a third architectural reference. Do not conflate Rayls Sovereign, Private Network, Public Chain, Enygma Sovereign and Enygma Public.


## Findings navigation

- [Canton finding notes](../analysis/findings/canton/README.md)
- [Ethereum Mainnet finding notes](../analysis/findings/ethereum/README.md)
- [Rayls component-specific finding notes](../analysis/findings/rayls/README.md)
- [Cross-platform infrastructure findings](../analysis/findings/cross-platform/README.md)

The register contains 40 source IDs at this checkpoint. This restructuring does not add, delete, or reclassify any source.
