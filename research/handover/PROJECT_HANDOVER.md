# Project Handover — 12 December 2026

## Project identity

- Repository: akira01111/rayls-canton-ethereum-banks-research
- Branch under repair: repair/workflow1-2-evidence-reconciliation-2026-12-12
- Research question: **Canton vs Ethereum for banks: which is better?**
- Primary platforms: Canton Network and Ethereum Mainnet.
- Third architectural reference: Rayls, with Sovereign, Private Network, Public Chain, Enygma Sovereign and Enygma Public kept distinct.

## Approved workflows

1. Wholesale interbank payments and settlement.
2. Tokenized assets and collateral lifecycle.
3. Confidential institutional payments and asset transfers.

## Checkpoint

The remote repair branch records:
- 31 source IDs.
- 12 adjudicated findings for Workflows 1 and 2.
- 16 Evidence Register records: 12 research-related records plus 2 legacy RPC snapshots and 2 capture-tool smoke tests. The reconciliation crosswalk covers the 12 records relevant to the bank-workflow findings.
- Evidence reconciliation crosswalk.
- Workflow 1 and Workflow 2 comparison summaries for Canton and Ethereum Mainnet.
- Three workflows and the 13 technical dimensions retained as scope.
- Workflow 3 and the 13 technical dimension rows are still open.
- Rayls remains a third reference, not a completed comparison.

## Key findings

### Workflow 1
Canton's official working-group announcement describes a tokenized Gilt intraday repo using LSEG DiSH Cash. ICMA describes DiSH Cash as commercial-bank deposits associated with a trust and prefunding structure. J.P. Morgan announced JPMD on Ethereum L1 for institutional clients. Circle's terms introduce holder-type and partner-token redemption limits. These are useful institutional examples but do not establish a like-for-like independently verified interbank settlement comparison. Legal finality, liquidity backstops and default arrangements remain open.

### Workflow 2
SG announced a USD 10m tokenized U.S. Treasury collateral-acceptance transaction on Canton. CIP-0115 separates collateral acceptance, agent/principal repo and EURCV/USDCV milestones. A 9 Dec Tokenomics Outcomes indexed excerpt records approval language and a weight-1 request relating to SG Forge USDCV/EURCV deployment; this is consistent with the separate Deliverable 5 but does not disclose a transaction hash or value. Do not conflate it with the collateral or repo milestones. NRW.BANK / DZ BANK announced a tokenized eWpG bond on Ethereum with central-bank-money payment through Pontes. These examples span different lifecycle stages.

### Workflow 3
Not yet adjudicated. Assess actor-by-actor privacy, metadata visibility, auditor/regulator access, operator access, key custody, identity and internal roles. Keep Ethereum base layer separate from apps/L2s and keep Rayls product environments distinct.

## Repository files

- sources/SOURCE_REGISTER.md — 31 source IDs.
- analysis/FINDINGS_LOG.md — 12 findings.
- evidence/EVIDENCE_REGISTER.md — 16 records (12 research-related, 2 legacy RPC and 2 tooling smoke-test captures), with local/remote migration status.
- analysis/EVIDENCE_RECONCILIATION.md — source/evidence/finding crosswalk.
- analysis/COMPARISON_MATRIX.md — workflow comparison and 13-dimension status.
- research/INSTITUTIONAL_REQUIREMENTS.md — requirements baseline, not platform findings.
- analysis/OPEN_QUESTIONS.md — unresolved tasks.
- analysis/VERIFICATION_STATUS.md — verification tracker.
- research/RESEARCH_PLAN.md — scope and remaining sequence.

## Evidence migration warning

The user’s Codespaces checkpoint reported eight original 11 Dec captures and three SG files on 12 Dec, with matching recorded SHA-256 hashes. Those original raw bytes were not present in the remote base branch when it was inspected. This repair records the paths and hashes but does not claim that the original files have already been mirrored to GitHub. Import the exact local files and recompute the hashes after transfer.

The original SG press-release PDF was not preserved in the earlier capture; indexed text was inspected. The 9 Dec Tokenomics outcome page was not directly accessible in this review; the new observation is an indexed excerpt only. The exact CantonNews URL has now been recovered and recorded as SRC-CAN-010. It remains secondary reporting; the duplicate-transaction question is unresolved.

## Git/workspace safety

The Codespaces terminal showed uncommitted local changes to several files also updated in this repair branch. Preserve those local changes. Compare file contents before merging this branch into the working Codespaces workspace. Do not reset, clean, delete, overwrite or force-push local work. Workflow 1–2 repair is staged for review on a separate branch; main has not been modified by this repair.

## Next actions

1. Run `scripts/package-evidence-transfer.sh` in Codespaces and inspect the generated archive for secrets. It packages tracked diffs and non-ignored untracked files without committing or modifying them.
2. Upload the archive for review; compare the actual local file versions against this branch, then import original raw evidence files and recompute SHA-256.
3. Archive the full Tokenomics outcome notice; the CantonNews URL is now recorded as SRC-CAN-010.
4. Resolve the SG July/November duplicate question and separate repo deliverables.
5. Begin Workflow 3 with primary sources and reproducible checks.
6. Complete the 13 technical dimensions with linked evidence.
7. Only then adjudicate workflow fit and draft the publication.
