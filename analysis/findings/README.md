# Per-platform research findings

This folder contains one file per adjudicated finding. It separates detailed evidence assessment by platform while preserving the master index at [FINDINGS_LOG.md](../FINDINGS_LOG.md).

## Platform folders
- [Canton Network](canton/README.md) — primary comparison platform.
- [Ethereum Mainnet](ethereum/README.md) — primary comparison platform.
- [Rayls](rayls/README.md) — third architectural reference; product editions remain separate.
- [Cross-platform infrastructure](cross-platform/README.md) — shared or external financial-market infrastructure findings.

## Method
Every note contains a research question, claim, scope, evidence, observation, finding, interpretation, limitations, confidence, reproduction guidance, and banking implication. Original classifications remain unchanged.

## Record counts
- 20 adjudicated findings.
- 40 registered source IDs.
- 24 evidence-register records (20 research-related, 2 historical RPC snapshots, 2 tooling smoke tests); six NRW.BANK ONCHAIN capture records are indexed but their raw files remain local-only.
- The Workflow 1–2 payload is included in this branch as 10 complete directories plus the partial ETH-JPMD record; the original JPMD stdout is withheld. The separate NRW.BANK ONCHAIN-002–007 raw folders are still local to the Codespaces worktree and are not in this branch; checksum success is recorded in the user-provided terminal log. See [Raw Evidence Import Status](../../evidence/RAW_EVIDENCE_IMPORT_STATUS.md).
