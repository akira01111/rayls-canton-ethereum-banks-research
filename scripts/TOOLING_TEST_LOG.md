# Tooling Test Log

This file records tests of research tooling. These are not blockchain protocol findings.

## Classification rule

A tooling test may be marked PASS only for the behavior actually exercised and preserved in its artifacts. It must not be promoted into the research findings log.

## SCRIPT-SMOKE-001 — Capture helper smoke test

- **Result:** PASS — bounded to capture of the supplied command's stdout/stderr and metadata.
- **Captured (UTC):** 2026-12-09T10:59:49Z
- **Exit code:** 0
- **Recorded command:** `printf 'capture pipeline works\\n'`
- **stdout SHA-256:** `369702703a58eb71ca9f019d5e795228aad95f92f549e73a0bccb6d8e282bccf`
- **stderr SHA-256:** `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`
- **Artifacts:** [stdout](../evidence/raw-data/2026-12-09/SCRIPT-SMOKE-001/stdout.txt) · [stderr](../evidence/raw-data/2026-12-09/SCRIPT-SMOKE-001/stderr.txt) · [metadata](../evidence/raw-data/2026-12-09/SCRIPT-SMOKE-001/metadata.json)

**Captured stdout:**

```text
capture pipeline works
```

**Limitations:** This is a tooling smoke test only. It does not establish any fact about Canton, Ethereum or Rayls.

## SCRIPT-SMOKE-002 — Second capture-helper stdout test (not link-generation validation)

- **Recorded metadata title:** "Verify evidence link generation".
- **Result:** PASS — bounded to capture of the supplied command's stdout/stderr and metadata.
- **Captured (UTC):** 2026-12-09T11:09:17Z
- **Exit code:** 0
- **Recorded command:** `printf 'second capture test\\n'`
- **stdout SHA-256:** `9a5dab89a40da8f953fa1751fabf7821b2de9e8a054470f30bdefbc934bd1b0c`
- **stderr SHA-256:** `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`
- **Artifacts:** [stdout](../evidence/raw-data/2026-12-09/SCRIPT-SMOKE-002/stdout.txt) · [stderr](../evidence/raw-data/2026-12-09/SCRIPT-SMOKE-002/stderr.txt) · [metadata](../evidence/raw-data/2026-12-09/SCRIPT-SMOKE-002/metadata.json)

**Captured stdout:**

```text
second capture test
```

**Limitations:** The recorded command only prints text. No link was opened or resolved in this test. The original metadata is retained unchanged, but its title overstates what the command demonstrates. This test does not establish any fact about Canton, Ethereum or Rayls.
