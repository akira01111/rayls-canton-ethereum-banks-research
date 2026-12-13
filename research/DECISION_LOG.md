# Decision Log

## 2026-12-09 — Project initialized

### Confirmed decisions
- Selected Deep Answer question: **“Canton vs Ethereum for banks: which is better?”**
- Research compares Canton and Ethereum for institutional banking and assesses where Rayls fits.
- Article must be fair, evidence-led, and written for a financial-institution/compliance audience.
- The first two sentences must answer the exact question.
- The article must include at least one original independent check.
- For relevant Rayls privacy claims, retain the wording **“shielded from the public, not from the auditor.”**
- Enygma Public must be described as a **testnet pilot**.
- The article's discoverability/AI-citation objective means producing original, well-structured, well-sourced research; it does not mean keyword stuffing or guaranteeing Google indexing/AI citation.
- Medium is the intended primary publication platform at this stage.

### Repository state inspected
- Repository: `akira01111/rayls-canton-ethereum-banks-research`
- Visibility: private
- Default branch: `main`
- Initial README describes the project as independent technical research and on-chain verification comparing Canton Network, Ethereum, and Rayls for institutional banking workflows.
- Initial repository contained only `README.md` at setup time.

### Not yet decided / not yet verified
- Exact banking workflow or workflows used as the primary comparison lens.
- Specific independent experiment/check to perform.
- Final technical conclusions and architecture ranking by use case.
- Final source set and article publication date.

### Change control
Do not overwrite existing evidence or silently change the scope. Record material scope or methodology changes here with dates and reasons.


## 2026-12-09 — Legacy workspace reconciliation

### README review
- The previous README's scope and purpose are already covered by the expanded README; the old README was not restored wholesale.
- Its useful verification checklist has been carried forward into `analysis/VERIFICATION_STATUS.md`.
- The explicit Rayls scope now includes Rayls Sovereign, Rayls Private Network, Rayls Public Chain, Enygma Sovereign, and Enygma Public as distinct items to investigate.
- Rayls Public Chain and Enygma Public must not be conflated. Enygma Public remains described as a testnet pilot.
- Empty legacy files `analysis/comparison-matrix.md` and `analysis/findings-summary.md` add no evidence and are not being restored; their intended roles are covered by the current comparison matrix and findings log.

### Recovered legacy RPC observations
- `ETH-RPC-LEGACY-001` preserves the prior Ethereum Mainnet RPC JSON snapshot.
- `RAYLS-PUBLIC-RPC-LEGACY-001` preserves prior Rayls Public Mainnet and Testnet RPC JSON snapshots.
- Both captures were imported from sanitized JSON; endpoint values were replaced with `[REDACTED]`.
- Original observation timestamp in both files: 2026-12-09T10:13:25Z. Migration capture timestamps are separately recorded in each capture's metadata.
- SHA-256 of each imported output was checked against its capture metadata and matched.
- Both remain PENDING REVIEW. The old observation about unauthenticated Ethereum RPC access is not established because the original endpoint may have contained URL credentials.

### Legacy collector review
- The recovered `collect_evidence.sh` used POST JSON-RPC calls for `eth_chainId`, `eth_blockNumber`, `eth_getBlockTransactionCountByNumber`, and `web3_clientVersion`.
- The displayed collector did not explicitly validate HTTP status codes or JSON-RPC error objects before extracting `.result`.
- Do not treat the collector's prose observations as independently verified conclusions.
- The old script has not been restored or executed. Its endpoint values were intentionally not copied into the new repository.

### Tooling validation
- `capture-evidence.sh` passed `bash -n` and two smoke tests in Codespaces.
- The smoke tests validate the capture helper, not the behavior of Canton, Ethereum, or Rayls.
- A fresh RPC test was not run; the local `RPC_URL` placeholder was unset.

### Preservation
- The original stash remains the recovery source for the prior workspace changes.
- Do not drop the stash until all legacy content has been reviewed and any useful material has been safely migrated.


## 2026-12-13 — per-platform finding records adopted

- One detailed adjudicated finding per file under analysis/findings/.
- Canton and Ethereum Mainnet remain the primary comparison; Rayls remains the third architectural reference.
- Rayls Private Network / Enygma Sovereign and Enygma Public are separate research folders; cryptographic scope is recorded separately.
- Cross-platform infrastructure findings have their own folder.
- FINDINGS_LOG.md remains the master index; existing Finding IDs, Source IDs, and Evidence IDs are preserved.
- Use the same research question, claim, scope, evidence, observation, finding/classification, interpretation, limitations, confidence, reproduction, banking implication, and related-record structure.
- Do not upgrade classifications, close open questions, or claim independent verification as a result of restructuring.
- The 11 Workflow 1–2 raw evidence directories are in the transfer archive and validated there; raw bytes are not included in this branch update.
- W3-PRIMARY-DOCS-001 is registered as a documentation-review note and supports documentation-scoped findings only.


## 2026-12-13 — finding accuracy review

### Confirmed corrections
- Rewrote the seven Workflow 3/cross-cutting finding records to separate direct observations from interpretation and limitations.
- Added the missing Canton AppDev source reference to the Canton auditor finding.
- Removed the unsupported implication that the Société Générale collateral announcement independently establishes Canton Mainnet execution.
- Kept the NRW.BANK / DZ BANK example as an issuer-reported public Ethereum transaction; no chain ID or transaction hash has yet been independently inspected.
- Added an ECB presentation source showing current Pontes finality in T2 RTGS and planned Eurosystem DLT finality in mid-2027.
- Added Q-ETH-NRW-001 and Q-CROSS-PONTES-001 as open questions.
- The ETH-JPMD page capture contains client-side key-like configuration fields. The raw stdout is withheld until those values are classified; no values are copied into the repository.

### Integrity and change-control
- Existing finding classifications remain unchanged.
- The research still has no independently verified banking-workflow transaction observation.
- No raw evidence bytes were modified or uploaded in this review commit.
- Main and the original draft PR remain untouched.
