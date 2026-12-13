# FND-ETH-NRWBANK-ONCHAIN-001 — Report-identified NRW.BANK Smart Bond Contract matched to Ethereum Mainnet; captured logs show an asset-transfer sequence

**Platform:** Ethereum Mainnet (`chainId: 0x1`)
**Research area:** Workflow 2 — Tokenized assets and collateral lifecycle
**Classification:** INDEPENDENT OBSERVATION (researcher-operated RPC capture; raw-file import pending)
**Observation date:** 2026-12-13
**Related official finding:** [FND-ETH-NRWBANK-001](FND-ETH-NRWBANK-001.md)

## 1. Research question

Can the Smart Bond Contract (SBC) address named in the NRW.BANK / DZ BANK transaction report be matched to Ethereum Mainnet, and what does the captured activity establish?

## 2. Scope and provenance

The November 2026 DZ BANK Smart Bond Contract 2.0 Transaction Report lists the SBC address `0x266F10C81500A5412160fDf9959F9c7D93268E94`. The researcher then recorded Ethereum JSON-RPC requests through dRPC and inspected the report-listed address and associated contracts at historical block `0x19359a5`.

Evidence IDs: `ETH-NRWBANK-ONCHAIN-002` through `ETH-NRWBANK-ONCHAIN-007`. The available terminal transcript records the RPC outcomes, derived event report and selected content hashes. The six original request/response folders and their SHA-256 manifests are still in the local Codespaces workspace and have **not yet been imported into this Git branch**. This finding records the researcher-captured observation but preserves a raw-artifact import limitation; it is not independently re-performed from files in the remote repository.

## 3. Observations

### 3.1 Mainnet contract identity

- The historical RPC output reports `chainId: 0x1`.
- At block `0x19359a5`, bytecode was reported at the report-listed SBC address: 20,424 bytes.
- Bytecode was also reported for decryption contract `0xb2a02e947da6c16ec483320b1f0105c0e7bf46e2` (23,719 bytes) and token `0x5fcc6789d2976f2058d4396f05b5bcca9d3fa289` (116 bytes).
- The SBC address exactly matches the address printed in the DZ BANK report.

### 3.2 Event and receipt sequence

ONCHAIN-002 records 20 logs returned for the SBC and decryption-contract addresses over blocks `0x1935982` to `0x19359e5`. ONCHAIN-003 records decoding of those logs and inspection of seven distinct transaction receipts, including two ERC-20 `Transfer` events.

For transfer ID `0x266f10c81500a5412160fdf9959f9c7d93268e94000000000000000000000001`, the decoded report records:

1. `TransferIncepted` and `TokenLocked` in transaction `0x519cd05f3833039617745c799f9fd64a8d481d9a614e514c5343899a665e8ea9` at block `0x193598e`.
2. `TransferKeyRequested` in transaction `0x5daf584914418027405acba649f70dc1b574f47248f65866e4cd8bd2a70d201b` at block `0x193599d`.
3. `TransferKeyReleased(success=true)` and `TokenClaimed` in transaction `0xc2c0d0345c807bf32027d4e898e55a74a8612e6681b92fa211aab9c64bc89fe7` at block `0x19359a5`.

The payment-side inception record contains raw amount `1000000000`; the asset-side inception record contains raw amount `100`. Their 608-byte application payloads have the same reported SHA-256: `dd7ca309bb083bc1cdd76f596ee3abd20a942be23fbed3dca5acff43ba60753d`. The ERC-20 receipt logs record 100 raw token units moving into the SBC in the inception transaction and 100 raw units moving from the SBC to `0x907453cfc7d104770d741611f1134617e82bdcd5` in the claim transaction.

Token metadata output reports symbol `SBT`, decimals `0`, total supply `100`, and name `ID-421f3358-055d-3526-bef0-3ddb4d077b6e`. These raw values belong to separate event domains. No mapping establishes that the payment-side `1000000000` and the asset-side `100` are equivalent, EUR-denominated or equal to the bond's reported notional. The token name/symbol is not proof of legal instrument identity.

### 3.3 On-chain XML/XSLT references

ONCHAIN-006 reports that a historical `stateXmlTemplate()` call (selector `0xf44f902c`) returned a 1,290-byte template from the SBC at block `0x19359a5`. The template contains two external references:

- XML: `web3://0x80822797b392762eb3b05c1d13be7f37e81246b4:1/content`
- XSLT: `web3://0xca25bb9bc42923e5455a158000274f0068fa8b5f:1/content`

The template exposes product registry/factory/provider and product-definition getter bindings. ONCHAIN-007 reports that dRPC retrieved 17,836-byte XML and 72,976-byte XSLT contents whose Keccak-256 values matched the integrity values embedded in the template references. The XML is described in the capture as an ICMA Bond Data Taxonomy 2.1.0 template preconfigured for NRW.BANK; comments indicate that ISIN/WKN are empty before assignment. The XSLT identifies itself as English NRW.BANK crypto-security terms based on revised terms dated 8 October 2026.

These observations establish consistency with the template's embedded content-integrity references. They do not resolve dynamic getter values such as the actual ISIN, prove executed bond terms, or establish legal effect.

### 3.4 Failed selector derivation

ONCHAIN-005 preserves a failed attempt to derive a selector using `web3_sha3`; dRPC returned error code 35 because the method was unavailable on the free plan. ONCHAIN-006 proceeded using the already-known selector `0xf44f902c`. The failed attempt is provenance, not positive evidence.

## 4. Finding

The SBC address named in the official NRW.BANK / DZ BANK report is reported as code-bearing on Ethereum Mainnet at the inspected historical block. The researcher-captured logs and receipts describe a transfer-ID-linked asset sequence at that contract, including a successful key-release event and subsequent token-claim event. The SBC also references XML/XSLT content whose retrieved Keccak-256 values matched the integrity references embedded in the template.

**Classification:** INDEPENDENT OBSERVATION within the scope of the recorded RPC calls, logs, receipts and content retrieval. Raw request/response artifacts remain to be imported for repository-level reproduction.

## 5. What this does not establish

- It does not resolve the dynamic `isin()`, WKN, issue amount, coupon fields or other getter-bound values.
- It does not establish that the observed transfer ID is the specific eWpG bond issuance named in the transaction report.
- It does not provide an individual Pontes Direct RTGS Payment-XvP record, Correlation ID, T2 `Completed` status, payer/receiver BICs or settlement timestamp.
- `TransferKeyReleased(success=true)` and `TokenClaimed` are on-chain application events; they do not prove that central-bank-money payment settled in T2 RTGS or that the full DvP obligation was legally discharged.
- It does not establish insolvency protection or legal settlement finality.
- It does not make the NRW.BANK bond example directly comparable to Société Générale's separately reported collateral-acceptance milestone on Canton.

## 6. Banking implication

This provides a bounded public-chain asset-contract observation for Ethereum Mainnet in Workflow 2. The asset-ledger observation, reported Pontes cash-settlement arrangement and legal/operational DvP framework must be assessed as separate layers. The available evidence supports identifying the report-listed SBC on Mainnet, but it does not close the cash-leg, legal-finality or like-for-like collateral lifecycle questions.

## 7. Related records

- Official transaction report claim: `FND-ETH-NRWBANK-001`; source `SRC-ETH-010`; capture `ETH-NRWBANK-PONTES-001`.
- Researcher RPC records: `ETH-NRWBANK-ONCHAIN-002` through `ETH-NRWBANK-ONCHAIN-007` (raw import pending).
- Pontes finality: `FND-CROSS-ECB-PONTES-001`; `Q-CROSS-PONTES-001`.
- Full lifecycle comparison: `Q-W2-001`.
- Narrow Mainnet-identity question: `Q-ETH-NRW-001`.

---

*Do not use the captured application events as proof of Pontes cash settlement or legal finality. Import and validate the original ONCHAIN-002–007 folders before treating this finding as fully repository-reproducible.*