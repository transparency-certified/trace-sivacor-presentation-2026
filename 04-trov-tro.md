# TROV, TRO, and TRS

## The Three Core Concepts {.smaller}

::: {.pane .new .no-label}

| Acronym | Name | Description |
|---------|------|-------------|
| **TROV** | TRO Vocabulary | Controlled vocabulary for describing computational processes |
| **TRO** | Transparent Research Object | A replication package described using TROV |
| **TRS** | Transparent Research System | The system or process used to create a TRO |

:::

## What is a TRO? {.smaller}

::: {.pane .new}

A **TRO** is a replication package that contains:

- All **code** used in the analysis
- All **outputs** produced
- A **system description** (core features of the environment)
- Information about **how files changed** across arrangements
- **Organizational signatures** — cryptographically signed affirmations

:::

## What is a TRO? {.smaller}

::: {.pane .risk}

**Important limitation**

The organization only asserts that *its process was followed* — it does **not** assert scientific correctness or endorse findings.

:::

## The Trust Chain {.smaller}

![](figs/trust-chain.svg){.white-bg width="100%" fig-alt="An organization running a TRS signs a TRO, which is submitted to Journal A. (1) Journal A verifies the organization's process once. (2) Journal A publishes the TRO, which now carries both the organization's and the journal's credibility. (3) Journal B, researchers, and repositories rely on it without further verification."}

::: {.notes}

TROs must be issued by **organizations** (not individuals):

1. A journal accepts its first TRO → verifies the producing organization's process meets its standards
2. Journal publishes the TRO → adds another layer of credibility
3. Other journals and researchers can rely on that credibility **without further verification**

:::

## The Trust Chain {.long-only .smaller}

::: {.pane .remedy}

This mirrors:

- **PGP** "circle of trust"
- **Web PKI** — chain of certificate authorities down to root CA

Institutions emitting TROs have strong incentives to **maintain trust** — their credibility depends on it.

:::

## Warrant chains {.long-only .smaller}

::: {.pane .new}

A TRS publishes a certificate describing its **capabilities**. Every claim in a TRO must be *warranted by* one of them:

- "isolated from the internet" (`trov:InternetIsolation`) ← "can provide internet isolation" (`trov:CanProvideInternetIsolation`)
- "no author intervention" (`trov:NonInteractiveExecution`) ← "can prevent author intervention"

TROV specifies **what**, not how.

:::

## Example {.long-only}

![](figs/trace-arrangements.png){.white-bg}

## What TROs Do and Don't Do {.smaller}

:::: {.panes}
::: {.pane .remedy}

**TROs can:**

- *Confirm* that artifacts not present initially were created by the provided code
- *Enable* principled compliance checking for data/code availability policies
- *Allow* human and automated comparison across services
- *Provide* file checksums that detect unauthorized modification

:::
::: {.pane .risk .no-label}

**TROs cannot:**

- *Confirm* completeness of the replication package
- *Confirm* correctness of the analysis
- *Replace* journal inspection for policy compliance
- *Guarantee* scientific validity

:::
::::
