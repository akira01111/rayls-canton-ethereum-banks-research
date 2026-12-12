# Verification Status

**Last updated:** 2026-12-12  
**Overall status:** Workflows 1 and 2 adjudicated at source/document level; independent transaction verification and evidence-byte migration remain incomplete. Workflow 3 not started.

## Tracker

| Work item | Status | Record | Required before closure |
|---|---|---|---|
| Workflow 1 — wholesale payments and settlement | PARTIALLY ADJUDICATED | Five findings in FINDINGS_LOG.md | Legal finality, liquidity/default arrangements, underlying settlement records and like-for-like interbank activity. |
| Workflow 2 — tokenized assets and collateral | PARTIALLY ADJUDICATED | Seven findings in FINDINGS_LOG.md | Separate SG collateral/repo/stablecoin milestones, source recovery, duplicate check and transaction evidence. |
| Workflow 3 — confidential institutional transfers | NOT STARTED | OPEN_QUESTIONS.md | Actor-by-actor visibility, auditor/regulator access, key custody, roles and independent checks. |
| Source Register | POPULATED | 31 source IDs | SRC-CAN-010 URL recovered; verify mutable/unpinned documentation locators before publication. |
| Findings Log | POPULATED | 12 findings | Do not upgrade official claims without transaction/deployment evidence. |
| Evidence Register | PARTIALLY MIRRORED | 16 records total: 12 research-related + 2 legacy RPC + 2 tooling tests. The four 9 Dec RPC/tooling artifact sets are mirrored in this branch; eight 11 Dec source captures and three SG raw artifacts remain in the submitted transfer archive, not this commit. | Import the remaining eleven raw evidence sets in a separately reviewed change; preserve the Tokenomics indexed-excerpt limitation. |
| Evidence reconciliation | CREATED | analysis/EVIDENCE_RECONCILIATION.md | Obtain full Tokenomics outcome and import raw captures. |
| Comparison Matrix | WORKFLOW 1–2 POPULATED | analysis/COMPARISON_MATRIX.md | 13 technical dimensions and Workflow 3 remain TBD. Rayls cells remain unadjudicated. |
| Original independent on-chain observation | NOT YET ESTABLISHED | No independent transaction finding | Inspect and record a reproducible transaction, contract or RPC check linked to the bank workflow. |

## Integrity results reported from Codespaces

On 12 Dec 2026, the following checks were performed against the submitted transfer materials:
- Four 9 Dec auxiliary evidence sets were imported into this branch: ETH-RPC-LEGACY-001, RAYLS-PUBLIC-RPC-LEGACY-001, SCRIPT-SMOKE-001 and SCRIPT-SMOKE-002.
- All four metadata JSON files parsed; all four stdout and stderr hashes matched the metadata; all four stderr files were empty.
- The submitted archive also contained eight original 11 Dec capture directories. Their eight metadata JSON files parsed and their stdout/stderr hashes matched.
- Three SG-specific raw files dated 12 Dec matched their recorded SHA-256 values.
- The eight 11 Dec capture directories and three SG files are not included in this commit; only their integrity was checked in the extracted transfer archive.
- The original ICMA PDF hash matched the recorded value.

The four imported records remain PENDING REVIEW (the two RPC snapshots) or tooling-only (the two smoke tests). The RPC observations are dated 9 Dec and must not be presented as current network state. The claim that Ethereum JSON-RPC responded "without authentication" remains unverified because the endpoint is redacted. SCRIPT-SMOKE-002's command prints text and does not test link resolution.

## Important method limitations

- A hash match proves file integrity, not factual truth.
- A command exit code of 0 does not prove the interpretation.
- The SG press release was inspected as indexed PDF text because the prior direct download returned HTTP 404; the original PDF is not archived in the local checkpoint.
- The 9 Dec Tokenomics outcome page was not directly accessible in this review; the new finding uses an indexed excerpt and is explicitly limited.
- Ethereum privacy roadmap pages are roadmap material, not proof of currently deployed Mainnet privacy.
- Rayls architecture documentation does not prove deployment-specific CTS isolation or access-control configuration.

## Closure rule

Mark a check COMPLETE only after its source, method, environment, scope, output, limitations and reproducibility have been reviewed. Link the resulting finding. Keep unresolved items explicitly open.
