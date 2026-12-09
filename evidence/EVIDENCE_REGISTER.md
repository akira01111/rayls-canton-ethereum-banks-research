# Evidence Register

This register indexes raw evidence collected during research. Each item must point to an inspectable artifact and state exactly what was checked.

## Evidence handling rules

1. Preserve captured output as-is. Do not edit raw artifacts to make them look cleaner.
2. Record the command or inspection method, environment, UTC timestamp, exit status, and SHA-256 hash.
3. Identify the source URL or technical locator whenever applicable.
4. Treat every Bash capture as **PENDING REVIEW** until a researcher checks the output and its relevance.
5. A successful command only shows that the command completed; it does not prove the interpretation or the underlying project claim.
6. Redact credentials, private keys, tokens, personal data, and other secrets before adding artifacts to Git. Never capture secrets in the first place.
7. Do not replace or delete earlier evidence. Create a new evidence ID for a repeat check.

## Evidence index

The `scripts/capture-evidence.sh` helper appends new entries below and saves stdout, stderr, and metadata under `raw-data/YYYY-MM-DD/<EVIDENCE-ID>/`.

<!-- AUTO-EVIDENCE-REGISTER:START -->
<!-- New entries are appended by scripts/capture-evidence.sh. Do not edit generated records in place. -->
_No captured evidence yet._
<!-- AUTO-EVIDENCE-REGISTER:END -->

## Manual evidence entry template

- **Evidence ID:**
- **Related claim / question:**
- **Project / topic:**
- **Classification:** PENDING REVIEW / VERIFIED FACT / OFFICIAL CLAIM / INDEPENDENT OBSERVATION / INFERENCE / UNKNOWN / CONTRADICTION
- **Source ID(s):**
- **Source URL / technical locator:**
- **Method:** command, API call, code inspection, transaction, screenshot, or document review
- **Environment:** network, chain ID, software version, commit, block, and relevant configuration
- **Observed result:**
- **Interpretation (separate from observation):**
- **Limitations:**
- **Artifact path(s):**
- **Checked by / date (UTC):**
