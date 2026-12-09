# Canton vs Ethereum for Banks: Where Does Rayls Fit?

Independent research comparing Canton Network, Ethereum, and Rayls for institutional banking workflows.

> **Research question:** [Canton vs Ethereum for banks: which is better?](research/RESEARCH_PLAN.md)

## Why this research exists

Banks evaluating blockchain infrastructure face a practical question: which network model best fits the way they need to move assets, coordinate with other institutions, protect sensitive information, and meet audit and compliance requirements?

There is no single answer for every bank or workflow. A network that works well for shared financial applications may make different trade-offs from a public blockchain or a private EVM environment.

This project examines those trade-offs using technical documentation, source code, on-chain evidence where available, and clearly documented independent checks. It compares Canton and Ethereum first, then assesses where Rayls may fit—and where another approach may be more suitable.

The goal is not to declare a marketing winner. It is to produce a fair, evidence-led analysis that a technically informed reader or financial-institution professional can inspect and challenge.

## What the research examines

The comparison is organized around questions that matter to institutional use:

- **Privacy and data visibility:** What information is visible, to whom, and under which conditions?
- **Governance and control:** Who can participate, operate infrastructure, and authorize activity?
- **Auditability and compliance:** What can an auditor or other authorized party inspect?
- **Smart contracts and execution:** What programming and execution models are available?
- **Interoperability:** How can institutions and applications coordinate across networks?
- **Settlement and operations:** What assumptions, dependencies, and operational responsibilities does each design introduce?
- **Evidence and maturity:** Which capabilities are documented, independently observed, or still unverified?

The analysis will distinguish Ethereum Mainnet from private or permissioned EVM deployments, and will distinguish Rayls' different networks and products rather than treating them as interchangeable.

## How Rayls is evaluated

Rayls is included as a third architectural option, not as the predetermined winner. The research will examine relevant Rayls components and claims against primary documentation, source code, deployed contracts, explorers, and reproducible tests where accessible.

Product and environment boundaries matter:

- **Rayls Sovereign**
- **Rayls Private Network**
- **Enygma Sovereign**
- **Enygma Public** — treated as a testnet pilot, not represented as a production mainnet system.

Privacy claims will be described precisely. Where relevant, the guiding distinction is: **“shielded from the public, not from the auditor.”** The research will specify what an auditor can see and what the available evidence does—and does not—demonstrate.

## Research principles

Accuracy takes priority over promotion or a forced conclusion.

1. **Primary sources first.** Prefer protocol documentation, technical specifications, source code, deployed contracts, and explorers.
2. **Traceable claims.** Important facts and numbers must link to the evidence supporting them.
3. **Separate evidence from interpretation.** Do not present project statements, inference, or assumptions as independently verified facts.
4. **Record uncertainty.** Missing, ambiguous, or conflicting evidence stays visible in the research record.
5. **Compare like with like.** Explain when systems operate at different architectural layers or solve different problems.
6. **Document independent checks.** Record the method, environment, result, and limitations of each experiment or inspection.
7. **No predetermined winner.** Conclusions must follow from the use case and evidence.

### Evidence labels

| Label | Meaning |
| --- | --- |
| VERIFIED FACT | Supported directly by inspected primary evidence or a reproducible observation. |
| OFFICIAL CLAIM | Stated by a project or operator but not independently verified in this research. |
| INDEPENDENT OBSERVATION | Directly observed during a documented inspection or experiment; scope and environment are stated. |
| INFERENCE | An interpretation drawn from cited evidence, with reasoning made explicit. |
| UNKNOWN / NOT VERIFIED | Evidence is missing, inaccessible, ambiguous, or insufficient. |
| CONTRADICTION | Credible sources conflict; both positions are recorded pending resolution. |

## Repository guide

| Path | Purpose |
| --- | --- |
| research/RESEARCH_PLAN.md | Research scope, questions, comparison dimensions, source hierarchy, and completion criteria. |
| research/DECISION_LOG.md | Decisions made during the project and changes to scope or method. |
| sources/ | Source register and references grouped by project or topic. |
| evidence/ | Claim-level evidence, inspection notes, and supporting artifacts. |
| analysis/ | Comparison matrix and synthesis of findings. |
| experiments/ | Reproducible checks, contract inspections, testnet transactions, and screenshots. |
| drafts/ | Article drafts and editorial revisions. |
| publication/ | Final publication links and post-publication discoverability checks. |

Folders will be added as evidence is collected; planned paths may not exist until they contain material.

## Current status

**Setup in progress — evidence collection has not yet been completed.**

The research question and methodology have been recorded. Technical claims, comparison results, and independent experiments are still to be collected and assessed. No winner has been selected, and no article conclusions should be inferred from this setup document.

See [the research plan](research/RESEARCH_PLAN.md) for the detailed work plan and [the decision log](research/DECISION_LOG.md) for recorded project decisions.

## Intended output

The final output will be a long-form article answering the research question:

**Canton vs Ethereum for banks: which is better?**

It will present a qualified answer by institutional use case, explain the trade-offs, show where Rayls fits, link claims to inspectable sources, and disclose methodological limits. The article will also be structured for clear search discovery and reader comprehension. Search indexing or citation by AI systems is a goal to measure—not an outcome this research can guarantee.

---

*Research repository for an independent, evidence-led comparison of blockchain infrastructure for institutional banking.*
