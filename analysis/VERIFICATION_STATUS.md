# Verification Status

**Last updated:** 2026-12-09  
**Overall status:** IN PROGRESS — evidence captured; technical claims not yet adjudicated.

This file carries forward the verification checklist from the earlier README. A captured output is not the same as a completed verification. Status labels are intentionally conservative.

## Verification tracker

| Check | Current status | Available record | What remains before closure |
| --- | --- | --- | --- |
| Ethereum Mainnet public state / RPC check | CAPTURED — PENDING REVIEW | `ETH-RPC-LEGACY-001` (local workspace capture) | Inspect original collection method, validate endpoint/authentication conditions, confirm JSON-RPC response/error handling, and perform a fresh read-only check if needed. |
| Rayls Public Chain Mainnet / Testnet RPC check | CAPTURED — PENDING REVIEW | `RAYLS-PUBLIC-RPC-LEGACY-001` (local workspace capture) | Confirm exact network identity and endpoint mapping from primary sources; validate responses and distinguish Public Chain from other Rayls products. |
| Canton documentation and architecture cross-check | NOT STARTED | None registered for this check yet | Register primary Canton sources, record exact sections/version/date, and compare claims against protocol documentation. |
| Final claim-to-source mapping | NOT STARTED | `sources/SOURCE_REGISTER.md`, `evidence/EVIDENCE_REGISTER.md` | Map every material article claim to source/evidence IDs and check for unsupported statements or contradictions. |

## Legacy RPC snapshots

Two earlier JSON snapshots were recovered from the pre-structure workspace stash and imported into the new capture workflow.

### Ethereum Mainnet

- **Evidence ID:** `ETH-RPC-LEGACY-001`
- **Original check time:** 2026-12-09 10:13:25 UTC
- **Reported chain ID:** `0x1`
- **Reported block number:** `0x195c2d8`
- **Reported latest-block transaction count:** `0x11a`
- **Migration capture time:** 2026-12-09 11:15:13 UTC
- **Current classification:** PENDING REVIEW

### Rayls Public Mainnet and Testnet

- **Evidence ID:** `RAYLS-PUBLIC-RPC-LEGACY-001`
- **Original check time:** 2026-12-09 10:13:25 UTC
- **Reported Mainnet chain ID:** `0x11cfd`
- **Reported Mainnet block number:** `0xf5b93a`
- **Reported Mainnet client version:** `1.5.3 (6611b476d571e09b10b7e580a82e218cd68696b0)`
- **Reported Testnet chain ID:** `0x6f5337`
- **Reported Testnet block number:** `0x1a63de7`
- **Reported Testnet client version:** `1.5.4 (fdf3c23afbb319fde2c7f4b599f306cfbb29ee2d)`
- **Migration capture time:** 2026-12-09 11:15:26 UTC
- **Current classification:** PENDING REVIEW

The imported JSON outputs were sanitized by replacing endpoint fields with `[REDACTED]`. The reported values are preserved as historical observations, not asserted as current network state.

## Methodology limitations identified in the legacy collector

The recovered `collect_evidence.sh` used `curl -sS` to POST JSON-RPC requests and `jq -r '.result'` to extract values. The displayed script did not explicitly validate HTTP status codes or JSON-RPC `error` objects before writing the snapshots.

The Ethereum observation that responses were returned “without authentication” is not established by the available sanitized record: the original endpoint may have included credentials in its URL, and the actual endpoint has intentionally not been reproduced here. Do not repeat this claim as a verified fact.

The Rayls script checked a small set of standard JSON-RPC methods. This does not establish full Ethereum JSON-RPC compatibility.

## Tooling verification

| Check | Status | Evidence |
| --- | --- | --- |
| Capture script Bash syntax check | PASSED | Executed in Codespaces on 2026-12-09 |
| Capture pipeline smoke test 1 | PASSED | `SCRIPT-SMOKE-001` |
| Capture pipeline smoke test 2 | PASSED | `SCRIPT-SMOKE-002` |
| Raw evidence hash consistency after migration | PASSED | SHA-256 values matched metadata for both legacy captures |
| Fresh Ethereum RPC test using a valid endpoint | NOT RUN | `RPC_URL` was only set to a placeholder and then unset |

Tooling tests validate the capture workflow only. They are not protocol evidence.

## Closure rule

A check may be marked **VERIFIED / COMPLETE** only after its method, source, environment, observed response, scope, and limitations have been reviewed. Link the resulting adjudicated finding in `analysis/FINDINGS_LOG.md`. Do not change statuses merely because a command exits with code 0.
