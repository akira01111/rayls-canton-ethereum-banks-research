# Pending Findings Inbox

This file is an intake queue for research claims attached to captured Bash outputs. Entries created by the capture script are **not verified findings**. Review each artifact and source, correct or reject the interpretation, and only then promote a supported conclusion to `FINDINGS_LOG.md`.

<!-- AUTO-PENDING-FINDINGS:START -->
<!-- New entries are appended by scripts/capture-evidence.sh. Keep generated entries intact. -->
_No pending findings yet._

### ETH-RPC-LEGACY-001 — Archived Ethereum Mainnet RPC snapshot

- **Project:** Ethereum
- **Review status:** PENDING REVIEW
- **Observed timestamp:** 2026-12-09T10:13:25Z
- **Preserved values:** chain ID `0x1`; block number `0x195c2d8`; latest-block public transaction count `0x11a`.
- **Evidence:** [stdout.txt](../evidence/raw-data/2026-12-09/ETH-RPC-LEGACY-001/stdout.txt) · [metadata.json](../evidence/raw-data/2026-12-09/ETH-RPC-LEGACY-001/metadata.json)
- **Limitations:** RPC endpoint is redacted and no source URL is recorded. The saved observation that the endpoint worked "without authentication" is not established; the original URL may have contained credentials. The historic block values are not current network state.

Review the original collector and response validation before promoting any claim. The previous collector used `curl -sS` and `jq` but did not visibly validate HTTP status or JSON-RPC error objects.

### RAYLS-PUBLIC-RPC-LEGACY-001 — Archived Rayls Public Mainnet/Testnet RPC snapshot

- **Project:** Rayls Public Chain
- **Review status:** PENDING REVIEW
- **Observed timestamp:** 2026-12-09T10:13:25Z
- **Preserved values:** Mainnet chain ID `0x11cfd`, block `0xf5b93a`, client version `1.5.3`; Testnet chain ID `0x6f5337`, block `0x1a63de7`, client version `1.5.4`.
- **Evidence:** [stdout.txt](../evidence/raw-data/2026-12-09/RAYLS-PUBLIC-RPC-LEGACY-001/stdout.txt) · [metadata.json](../evidence/raw-data/2026-12-09/RAYLS-PUBLIC-RPC-LEGACY-001/metadata.json)
- **Limitations:** Both endpoints are redacted and no source URLs are recorded. These are historical snapshots only; the small set of tested methods does not establish full Ethereum JSON-RPC compatibility or current network state.

Review exact network identity and endpoint mapping against primary sources before promoting any claim.
<!-- AUTO-PENDING-FINDINGS:END -->

## Review checklist

- [ ] Open and inspect stdout and stderr.
- [ ] Confirm the command, endpoint, source, network, version, and scope.
- [ ] Check the SHA-256 hash if the artifact has been transferred.
- [ ] Determine what the output proves and what it does not prove.
- [ ] Compare against primary documentation, source code, or another independent source.
- [ ] Identify contradictions and limitations.
- [ ] Assign an evidence classification with rationale.
- [ ] Add a source/evidence reference and, if justified, promote the adjudicated finding to `FINDINGS_LOG.md`.
