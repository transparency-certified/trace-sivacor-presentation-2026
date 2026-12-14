# SIVACOR {#sivacor}

## The Reference Implementation {.smaller}

:::: {.panes}
::: {.pane .remedy}

**SIVACOR** (Scalable Infrastructure for Validation of Computational Social Science Research) is the open-source reference implementation of a TRACE-compliant TRS.

:::
::: {.pane .no-label .wide}

![](figs/sivacor-flowchart-simple.png){.white-bg}

:::
::::

## Live {.long-only}

:::: {.panes}
::: {.pane .no-label .wide}

[![](figs/sivacor-login.png){height="470"}](https://submit.sivacor.org)

:::
::: {.pane .no-label}

[![](figs/qrcode-sivacor.png){.white-bg fig-alt="QR code linking to submit.sivacor.org"}](https://submit.sivacor.org)

[submit.sivacor.org](https://submit.sivacor.org)

:::
::::

## Sample Code {.smaller}

[![](figs/docs-sivacor-samples.png){height="440" fig-alt="SIVACOR documentation: minimal sample code repositories for Stata, R, MATLAB/Dynare and Julia"}](https://docs.sivacor.org/docs/step0-prepare/#dependencies)

[docs.sivacor.org/docs/step0-prepare/](https://docs.sivacor.org/docs/step0-prepare/#dependencies)

## Upload {.long-only}

![](figs/sivacor-upload-page.png)

## Completed {.long-only}

![](figs/sivacor-completed-run.png)

## Who runs SIVACOR?

::: {.pane .current}

A SIVACOR instance can be run by a **trusted organization**

- journal
- university
- research institution hosting other researchers

:::

## What SIVACOR Provides {.smaller}

:::: {.panes}
::: {.pane .remedy}

**For authors:**

1. Demonstrate **push-button reproducibility** in a transparent environment
2. Fix minor bugs **before submission** — without journal resources
3. Receive a **TRACE-compliant TRO** with organizational signature

:::
::: {.pane .remedy .no-label}

**For journals:**

- Packages arrive **already verified**
- TRACE metadata is machine-readable and comparable
- Works for journals **with and without** dedicated data editors

:::
::::

## The Bigger Picture {.long-only}

::: {.fragment}
::: {.pane .stakes}
Universities, research data centers, and compute facilities become **producers of credibility** — not just reproducibility services.
:::
:::

## SIVACOR at the AEA {.smaller}

::: {.pane .status}

The AEA [invites authors](https://aeadataeditor.github.io/aea-de-guidance/preparing-replication-package.html) to demonstrate reproducibility using SIVACOR, when their software stack is supported and their data use agreement allows it.

- Launched **November 2025**
- **77** manuscripts deemed eligible (Dec 2025 – Nov 2026)
- **20** AEA articles' replication packages run on SIVACOR
- **5** published, **15** forthcoming (as of 18 Nov 2026)

:::

## Eligible manuscripts {.smaller .long-only}

:::: {.panes}
::: {.pane .status}

| Latest eligibility value | Manuscripts | Percent |
|---|--:|--:|
| Yes | 42 | 54.5 |
| Yes – Proxied | 17 | 22.1 |
| Yes – Failed | 1 | 1.3 |
| Yes – Author declined | 15 | 19.5 |
| No | 2 | 2.6 |
| **Total** | **77** | |

:::
::: {.pane .status .no-label}

**Forthcoming**, by journal:

| Journal | Forthcoming |
|---|--:|
| *AER* | 6 |
| *AEJ: Macro* | 3 |
| *AEJ: Micro* | 3 |
| *JEL* | 2 |
| *AEJ: Policy* | 1 |
| **Total** | **15** |

:::
::::

::: aside
Manuscripts with requests between 2025-12-01 and 2026-11-30, by the value recorded for the most recent round. Source: AEA Data Editor, 2026 annual report (internal draft, 2026-12-12).
:::

## Published TROs {.smaller}

::: {.pane .evidence .no-label}

| Journal | Article | Replication package | TRO created |
|---|---|---|---|
| *AER: Insights* | [10.1257/aeri.20250426](https://www.aeaweb.org/articles?id=10.1257/aeri.20250426) | [E240721V1](https://doi.org/10.3886/E240721V1) | 2025-12-10 |
| *AEJ: Economic Policy* | [10.1257/pol.20240903](https://www.aeaweb.org/articles?id=10.1257/pol.20240903) | [E238606V1](https://doi.org/10.3886/E238606V1) | 2026-01-27 |
| *American Economic Review* | [10.1257/aer.20240850](https://doi.org/10.1257/aer.20240850) | [E241261V1](https://doi.org/10.3886/E241261V1) | 2026-01-30 |
| *American Economic Review* | [10.1257/aer.20241001](https://doi.org/10.1257/aer.20241001) | [E241205V1](https://doi.org/10.3886/E241205V1) | 2026-05-14 |
| *Journal of Economic Perspectives* | [10.1257/jep.20251487](https://doi.org/10.1257/jep.20251487) | [E259616V1](https://doi.org/10.3886/E259616V1) | 2026-10-13 |

:::

::: aside
From the [Applications](https://transparency-certified.github.io/docs/applications) page of the TRACE website; first published TRO: December 2025.
:::

## SIVACOR and restricted data {.smaller}

::: {.pane .new}

"The Meritocratic Consensus and Stratification in Higher Education" [@Bleemer2026], *JEP*:

- uses **College Board data** that cannot be redistributed
- code ran on SIVACOR **with** the restricted data
- the restricted files were then **removed** from the released package [@Bleemer2026b]
- the TRO still identifies them **by their checksums**

:::

Let's check it!
