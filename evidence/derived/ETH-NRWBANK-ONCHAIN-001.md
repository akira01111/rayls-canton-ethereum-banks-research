# ETH-NRWBANK-ONCHAIN-002–007 — capture adjudication and provenance

**Observation date:** 13 December 2026
**Target branch:** `research/structured-findings-2026-12-13`
**Purpose:** Curated summary of researcher-operated Mainnet RPC captures. This note does not replace the raw JSON-RPC requests/responses or binary content files.

## Source of this note

The terminal transcript supplied during the research session records the Codespaces commands and returned outputs for ONCHAIN-002–007. The six evidence directories were written under `evidence/raw-data/2026-12-13/` in the user's Codespaces workspace. At the time of this commit, those local folders were not available in the integration runtime and are not present in the remote branch. The exact raw response bytes and per-folder manifests have therefore not been re-opened or re-hashed as part of this commit.

## Capture inventory

| ID | Captured operation / result | Disposition |
|---|---|---|
| ONCHAIN-002 | `eth_getLogs` against report-listed SBC and decryption contract for blocks `0x1935982`–`0x19359e5`; HTTP 200; 20 logs; terminal reports `response.json` and a SHA256 manifest saved. | Primary log capture; raw file import pending. |
| ONCHAIN-003 | Decoded 20 logs; inspected seven distinct receipts; identified two ERC-20 Transfer events and the transfer-ID-linked sequence. Terminal output reports derived JSON SHA-256 `6c0ce2a31476ac4d9373f6afd8b08e225360691c27d1e9541aa290adcce39143`. | Derived event/receipt analysis; raw file import pending. |
| ONCHAIN-004 | Historical RPC calls at block `0x19359a5`; `chainId=0x1`; code present for SBC (20,424 bytes), decryption contract (23,719 bytes) and token (116 bytes); two inception records share a 608-byte payload with SHA-256 `dd7ca309bb083bc1cdd76f596ee3abd20a942be23fbed3dca5acff43ba60753d`. | Mainnet contract/payload observation; raw file import pending. |
| ONCHAIN-005 | Selector derivation using `web3_sha3` failed because the dRPC free plan returned error code 35 (method unavailable). | Failed/partial capture. It is retained as provenance, not positive evidence. |
| ONCHAIN-006 | `stateXmlTemplate()` invoked with known selector `0xf44f902c` at block `0x19359a5`; returned 1,290 bytes. Terminal output reports template SHA-256 `ed3b57871dbe4e9176eaea4d3fc297b6ee3f4a017848fc9563d5ee251e774d46`. | Historical contract-call observation; raw file import pending. |
| ONCHAIN-007 | Two `web3://` contents retrieved through dRPC; Keccak hashes matched template integrity strings. XML SHA-256 `277cec65c2c53ded756728b31df9d1c676bc3ced68b8f44feaac1e24ce32773c`; XSLT SHA-256 `66999fb7693e9fbbdcb3e5de3e64d6b16f805252a8fb01a071f604e481e68`. PublicNode code/content requests returned HTTP 403. | Content-integrity observation; raw file import pending. |

## Core identifiers

- SBC: `0x266f10c81500a5412160fdf9959f9c7d93268e94`
- Decryption contract: `0xb2a02e947da6c16ec483320b1f0105c0e7bf46e2`
- Token: `0x5fcc6789d2976f2058d4396f05b5bcca9d3fa289`
- Historical block: `0x19359a5`; reported chain ID: `0x1`
- Transfer ID: `0x266f10c81500a5412160fdf9959f9c7d93268e94000000000000000000000001`
- Inception transaction: `0x519cd05f3833039617745c799f9fd64a8d481d9a614e514c5343899a665e8ea9`
- Key-release / claim transaction: `0xc2c0d0345c807bf32027d4e898e55a74a8612e6681b92fa211aab9c64bc89fe7`
- Shared application-payload SHA-256: `dd7ca309bb083bc1cdd76f596ee3abd20a942be23fbed3dca5acff43ba60753d`

## Interpretation boundaries

1. The official transaction report's SBC address matches the code-bearing address reported by the historical Mainnet RPC capture. This supports a narrow Mainnet contract-identity observation.
2. The transfer ID links the captured inception, key-request, key-release and token-claim events in the decoded report. It does not, by itself, bind the transfer to a dynamic ISIN or prove that it is the specific issuance described in the report.
3. Payment-side raw amount `1000000000` and asset-token raw amount `100` are from different event domains. No conversion, EUR denomination or equality is established.
4. Template comments/getter bindings do not establish the resolved ISIN or complete legal terms. The getter values were not resolved.
5. No Pontes participant export, T2 RTGS transaction record, Correlation ID or transaction-specific legal-finality evidence is in these captures.
6. Subsequent ONCHAIN-008 endpoint access attempts returned HTTP 403 and did not produce getter values. Those later access failures do not negate earlier ONCHAIN-002–007 results; they remain a separate provenance item.

## Required archival follow-through

- Import the original six ONCHAIN-002–007 folders byte-for-byte from Codespaces.
- Verify every available SHA256 manifest inside the target repository workspace before staging.
- Retain ONCHAIN-005 as failed/partial provenance.
- Update the Evidence Register with exact file paths and verified file hashes only after the raw import succeeds.
- Do not amend the captured raw files to make the results appear cleaner.