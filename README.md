# Canton vs Ethereum for Banks: Where Does Rayls Fit?

Independent research comparing Canton Network, Ethereum, and Rayls for institutional banking workflows.

> **Research question:** [Canton vs Ethereum for banks: which is better?](research/RESEARCH_PLAN.md)

## Why this research exists

Banks evaluating blockchain infrastructure face a practical question: which network model best fits the way they need to move assets, coordinate with other institutions, protect sensitive information, and meet audit and compliance requirements?

There is no single answer for every bank or workflow. A network designed for shared financial applications may make different trade-offs from a public blockchain or a private EVM environment.

This project compares those trade-offs using technical documentation, source code, on-chain evidence where available, and documented independent checks. It compares Canton and Ethereum first, then assesses where Rayls may fit—and where another approach may be more suitable.

The goal is not to declare a marketing winner. It is to produce a fair, evidence-led analysis that a technically informed reader or financial-institution professional can inspect and challenge.

## What the research examines

- **Privacy and data visibility:** What information is visible, to whom, and under which conditions?
- **Governance and control:** Who can participate, operate infrastructure, and authorize activity?
- **Auditability and compliance:** What can an auditor or other authorized party inspect?
- **Smart contracts and execution:** What programming and execution models are available?
- **Interoperability:** How can institutions and applications coordinate across networks?
- **Settlement and operations:** What assumptions, dependencies, and operational responsibilities does each design introduce?
- **Evidence and maturity:** Which capabilities are documented, independently observed, or still unverified?

The analysis distinguishes Ethereum Mainnet from private or permissioned EVM deployments, and distinguishes Rayls' different networks and products rather than treating them as interchangeable.

## How Rayls is evaluated

Rayls is included as a third architectural option, not as the predetermined winner. Relevant claims will be checked against primary documentation, source code, deployed contracts, explorers, and reproducible tests where accessible.

Product and environment boundaries matter:

The research will keep these Rayls components and environments distinct:

- **Rayls Sovereign**
- **Rayls Private Network**
- **Rayls Public Chain**
- **Enygma Sovereign**
- **Enygma Public** — treated as a testnet pilot, not represented as a production mainnet system.

These names define the research scope; their architecture, roles, and capabilities still need to be established from primary evidence. In particular, Rayls Public Chain must not be conflated with Enygma Public.

Privacy claims will be described precisely. Where relevant, the guiding distinction is: **“shielded from the public, not from the auditor.”** The research will specify what an auditor can see and what the available evidence does—and does not—demonstrate.

## Research principles

1. **Primary sources first.** Prefer protocol specifications, technical documentation, source code, deployed contracts, and explorers.
2. **Traceable claims.** Important facts and numbers must link to the evidence supporting them.
3. **Separate evidence from interpretation.** Do not present project statements, inference, or assumptions as independently verified facts.
4. **Record uncertainty.** Missing, ambiguous, or conflicting evidence stays visible in the research record.
5. **Compare like with like.** Explain when systems operate at different architectural layers or solve different problems.
6. **Document independent checks.** Record the method, environment, result, and limitations of each inspection or experiment.
7. **No predetermined winner.** Conclusions must follow from the use case and evidence.

Evidence uses six labels: `VERIFIED FACT`, `OFFICIAL CLAIM`, `INDEPENDENT OBSERVATION`, `INFERENCE`, `UNKNOWN / NOT VERIFIED`, and `CONTRADICTION`. A terminal output captured by the helper starts as `PENDING REVIEW`; it is not automatically a verified finding.

## Repository structure

```text
.
├── README.md
├── research/
│   ├── RESEARCH_PLAN.md
│   └── DECISION_LOG.md
├── sources/
│   └── SOURCE_REGISTER.md
├── evidence/
│   ├── EVIDENCE_REGISTER.md
│   └── raw-data/
│       └── README.md
├── analysis/
│   ├── COMPARISON_MATRIX.md
│   ├── FINDINGS_LOG.md
│   ├── PENDING_FINDINGS.md
│   ├── OPEN_QUESTIONS.md
│   └── VERIFICATION_STATUS.md
├── experiments/
│   └── EXPERIMENT_LOG.md
├── drafts/
│   └── ARTICLE_OUTLINE.md
├── publication/
│   ├── PUBLICATION_LOG.md
│   └── DISCOVERABILITY_CHECKS.md
└── scripts/
    └── capture-evidence.sh
```

| Location | Purpose |
| --- | --- |
| `research/` | Research scope, methodology, and decisions. |
| `sources/` | Register of primary and secondary sources, with exact locators and checked dates. |
| `evidence/` | Evidence index and raw command/document outputs. |
| `analysis/` | Comparison matrix, reviewed findings, pending claims, and unresolved questions. |
| `experiments/` | Reproducible checks, procedures, results, and limitations. |
| `drafts/` | Article outline and later draft revisions. |
| `publication/` | Canonical publication links and post-publication discoverability checks. |
| `scripts/` | Small tools that preserve repeatable evidence-capture workflows. |

Folders and files are created as the work requires them; empty placeholder directories are avoided.

## Capturing Bash results automatically

The capture helper runs a command (or imports an existing output file), preserves its output, and appends an evidence entry to both the evidence register and pending-findings inbox.

Run commands from a local clone of this repository:

```bash
git clone https://github.com/akira01111/rayls-canton-ethereum-banks-research.git
cd rayls-canton-ethereum-banks-research
```

Example: execute and capture a check in one step.

```bash
bash scripts/capture-evidence.sh \
  --id ETH-RPC-001 \
  --project ethereum \
  --title "Read chain ID from RPC" \
  --claim "Check which chain the configured RPC endpoint reports" \
  --source-url "https://ethereum.org/en/developers/docs/" \
  -- cast chain-id --rpc-url "$RPC_URL"
```

To register a command that was already run and saved to a file:

```bash
bash scripts/capture-evidence.sh \
  --id CAN-DOC-001 \
  --project canton \
  --title "Capture documentation inspection" \
  --claim "Record the extracted text used to inspect transaction visibility" \
  --from-file /path/to/inspection-output.txt
```

Each capture creates:

- `evidence/raw-data/YYYY-MM-DD/EVIDENCE-ID/stdout.txt`
- `evidence/raw-data/YYYY-MM-DD/EVIDENCE-ID/stderr.txt`
- `evidence/raw-data/YYYY-MM-DD/EVIDENCE-ID/metadata.json`

The metadata records the command arguments, source URLs, UTC timestamps, exit code, duration, byte counts, and SHA-256 hashes. The helper appends a linked entry to `evidence/EVIDENCE_REGISTER.md` and `analysis/PENDING_FINDINGS.md`.

**Important:** the helper does not verify the claim, assign a final evidence classification, or commit/push anything. Review the raw output and source before promoting a conclusion to `analysis/FINDINGS_LOG.md`. Inspect all captured files for secrets, tokens, private keys, and personal data before committing them. Do not store secrets in this repository.

## Current status

**Repository setup is in place; evidence collection and technical verification are still pending.**

The research question, methodology, source/evidence registers, comparison matrix, review workflow, experiment log, and article outline have been created. Technical claims, comparison results, and independent experiments have not yet been adjudicated. No winner has been selected.

Start with the [research plan](research/RESEARCH_PLAN.md), use the [source register](sources/SOURCE_REGISTER.md) and [evidence register](evidence/EVIDENCE_REGISTER.md), track check completion in [verification status](analysis/VERIFICATION_STATUS.md), and record unresolved issues in [open questions](analysis/OPEN_QUESTIONS.md).

## Intended output

The final output will be a long-form article answering:

**Canton vs Ethereum for banks: which is better?**

It will present a qualified answer by institutional use case, explain the trade-offs, show where Rayls fits, link factual claims to inspectable sources, and disclose methodological limits. Search discoverability and AI citation are quality goals to measure—not outcomes this research can guarantee.

---

*Independent, evidence-led research into blockchain infrastructure for institutional banking.*
