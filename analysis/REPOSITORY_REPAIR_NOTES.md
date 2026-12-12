# Remote Repository Repair Notes

**Created:** 12 December 2026  
**Repository:** akira01111/rayls-canton-ethereum-banks-research  
**Target base:** main at 3e01168e745640fcacdf720f2879fc27ab0f891c  
**Repair branch:** repair/workflow1-2-evidence-reconciliation-2026-12-12

## Why this repair exists

The remote main branch still contained initial placeholders: Findings Log said no findings had been adjudicated, Source Register showed no sources, Evidence Register showed no captures, and the Comparison Matrix was entirely TBD. The user's Codespaces working tree, as shown in the 12 Dec terminal output and project handover, contained the substantive local research work.

This branch reconstructs the documented status in the remote repository using the project handover and source rechecks. It does not overwrite the base branch. Review the PR before merging.

## Included in this repair

- Source Register expanded to 31 source IDs.
- Findings Log expanded to 12 findings covering Workflows 1 and 2.
- Evidence Register includes 16 records: 12 research-related records, 2 legacy RPC snapshots and 2 capture-tool smoke tests. It records local integrity values without claiming that historical raw bytes are already remote.
- Evidence Reconciliation crosswalks evidence to findings.
- Comparison Matrix contains workflow-specific summaries for Workflows 1 and 2; Workflow 3 and the 13 technical dimensions remain open.
- Institutional Requirements baseline separated from platform claims.
- Research Plan, Open Questions, Verification Status and README updated to reflect the 12 Dec checkpoint.
- A new observation note records the 9 Dec Tokenomics Outcomes indexed excerpt.

## Explicitly not done

- No raw files or local diffs from the user's Codespaces workspace were fetched or recreated. Original 9 Dec, 11 Dec and 12 Dec evidence folders and uncommitted edits remain to be transferred as exact bytes and reviewed.
- No claim was made that raw artifacts are already archived in this branch.
- No SG duplicate milestone was resolved.
- No SG agency/principal repo completion was claimed.
- No transaction hash, contract address, legal agreement or Pontes settlement record was invented.
- No Workflow 3 findings or 13-dimension comparative results were fabricated.
- No branch merge into main was performed.

## Important local/remote reconciliation warning

The user's Codespaces terminal showed uncommitted local modifications to several of the same files updated by this branch, including the Source Register, Findings Log, Evidence Register and Comparison Matrix. Preserve those local edits. Before merging this PR into the working Codespace, compare the local diffs with this branch and resolve content intentionally. Do not reset, clean or overwrite the local workspace.

## Next steps after review

1. Compare local Codespaces diffs against this branch's files.
2. Run `scripts/package-evidence-transfer.sh` in Codespaces. It packages the tracked diff, Git status, all non-ignored untracked files and a SHA-256 manifest without modifying the working tree. Inspect the archive for secrets, transfer it for review, then compare local diffs and import exact raw evidence files.
3. Archive the full Tokenomics outcome notice. The exact CantonNews URL has been recovered and recorded in SRC-CAN-010.
4. Continue the open questions in analysis/OPEN_QUESTIONS.md.
5. Begin Workflow 3 only after protecting the imported evidence.
6. Do not merge or publish the research article until approved.
