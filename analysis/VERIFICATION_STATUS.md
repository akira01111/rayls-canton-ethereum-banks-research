# Verification Status

**Last updated:** 2026-12-12  
**Overall status:** Workflows 1 and 2 adjudicated at source/document level; independent transaction verification and evidence-byte migration remain incomplete. Workflow 3 not started.

## Tracker

| Work item | Status | Record | Required before closure |
|---|---|---|---|
| Workflow 1 — wholesale payments and settlement | PARTIALLY ADJUDICATED | Five findings in FINDINGS_LOG.md | Legal finality, liquidity/default arrangements, underlying settlement records and like-for-like interbank activity. |
| Workflow 2 — tokenized assets and collateral | PARTIALLY ADJUDICATED | Seven findings in FINDINGS_LOG.md | Separate SG collateral/repo/stablecoin milestones, source recovery, duplicate check and transaction evidence. |
| Workflow 3 — confidential institutional transfers | NOT STARTED | OPEN_QUESTIONS.md | Actor-by-actor visibility, auditor/regulator access, key custody, roles and independent checks. |
| Source Register | POPULATED | 31 source IDs | Restore SRC-CAN-010 URL; verify mutable/unpinned documentation locators before publication. |
| Findings Log | POPULATED | 12 findings | Do not upgrade official claims without transaction/deployment evidence. |
| Evidence Register | RECONCILED AT INDEX LEVEL | 16 records: 12 research records + 2 legacy RPC snapshots + 2 tooling smoke tests | Import original local evidence bytes and recompute hashes in repository. |
| Evidence reconciliation | CREATED | analysis/EVIDENCE_RECONCILIATION.md | Obtain full Tokenomics outcome, recover CantonNews URL and import raw captures. |
| Comparison Matrix | WORKFLOW 1–2 POPULATED | analysis/COMPARISON_MATRIX.md | 13 technical dimensions and Workflow 3 remain TBD. Rayls cells remain unadjudicated. |
| Original independent on-chain observation | NOT YET ESTABLISHED | No independent transaction finding | Inspect and record a reproducible transaction, contract or RPC check linked to the bank workflow. |

## Integrity results reported from Codespaces

On 12 Dec 2026, the user reported:
- Eight original 11 Dec capture stdout SHA-256 values matched their metadata.
- All eight metadata JSON files parsed.
- All eight stderr files were empty.
- Original ICMA PDF hash matched.
- Three SG-specific evidence files dated 12 Dec had recorded SHA-256 values.
- The earlier Evidence Register also listed two 9 Dec legacy RPC snapshots and two capture-helper smoke tests. Smoke tests validate tooling only, not protocol behavior.

These results are transcribed from the project handover. They have not been recalculated from original raw files in this remote repair. The source bytes must be migrated from Codespaces and hashes recomputed after transfer.

## Important method limitations

- A hash match proves file integrity, not factual truth.
- A command exit code of 0 does not prove the interpretation.
- The SG press release was inspected as indexed PDF text because the prior direct download returned HTTP 404; the original PDF is not archived in the local checkpoint.
- The 9 Dec Tokenomics outcome page was not directly accessible in this review; the new finding uses an indexed excerpt and is explicitly limited.
- Ethereum privacy roadmap pages are roadmap material, not proof of currently deployed Mainnet privacy.
- Rayls architecture documentation does not prove deployment-specific CTS isolation or access-control configuration.

## Closure rule

Mark a check COMPLETE only after its source, method, environment, scope, output, limitations and reproducibility have been reviewed. Link the resulting finding. Keep unresolved items explicitly open.
