# The TRACE Framework

## What is TRACE?

::: {.pane .remedy}

**TRACE** = Transparency Certified: *certify the run, not only the result*

A framework that allows inquiry into the reproducibility workflow **at any stage** — without requiring re-running the code.

:::

## Key insight

::: {.pane .new}

Document the *process*, not just the *outputs*

- **File arrangements** (manifests with checksums)
- **Processing steps** (software, timing, method, isolation)
- **Cryptographic signatures** by certifying organizations

:::

## Result

::: {.pane .remedy}

**TRACE-compliant packages can be:**

- Compared across services (Codeocean vs. World Bank)
- Inspected both by humans and automated scripts
- Trusted via organizational credibility chains

:::

## Generic Workflow (Before TRACE) {.smaller .smallest}

:::: {.panes}
::: {.pane .current}

Consider a researcher using confidential data in a Restricted Access Data Center (RADC):

1. Researcher gets environment with confidential data, writes code

:::
::: {.pane .no-label .wide}

![Generic workflow with confidential data](figs/TRACE-before-step1.png){.white-bg}

:::
::::

## Generic Workflow (Before TRACE) {.smaller .smallest}

:::: {.panes}
::: {.pane .current}

Consider a researcher using confidential data in a Restricted Access Data Center (RADC):

1. Researcher gets environment with confidential data, writes code
2. Code is executed (a) → output produced

:::
::: {.pane .no-label .wide}

![Generic workflow with confidential data](figs/TRACE-before-step2.png){.white-bg}

:::
::::

## Generic Workflow (Before TRACE) {.smaller .smallest}

:::: {.panes}
::: {.pane .current}

Consider a researcher using confidential data in a Restricted Access Data Center (RADC):

1. Researcher gets environment with confidential data, writes code
2. Code is executed (a) → output produced
3. Data custodian inspects, removes confidential data (b)
4. Researcher receives code + output only (arrangement 3)

:::
::: {.pane .no-label .wide}

![Generic workflow with confidential data](figs/TRACE-before.png){.white-bg}

:::
::::

## Generic Workflow (Before TRACE) {.smaller .smallest}

:::: {.panes}
::: {.pane .risk}

- The World Bank certificate states in English that this process was followed.
- Codeocean points to an FAQ.

**Neither is verifiable or machine-readable.**

:::
::: {.pane .no-label .wide}

![Generic workflow with confidential data](figs/TRACE-before.png){.white-bg}

:::
::::

# Making a Workflow TRACE-Compliant

## Making a Workflow TRACE-Compliant {.smaller}

:::: {.panes}
::: {.pane .remedy}

Add a few computationally easy steps:

1. Document each **file arrangement** (1, 2, 3) with manifests + checksums
2. Describe each **processing step** (software-driven or manual) with salient info

:::
::: {.pane .no-label .wide}

![Example Trusted Research System](figs/TRACE-generic.png){.white-bg}

:::
::::

## Making a Workflow TRACE-Compliant {.smaller}

:::: {.panes}
::: {.pane .remedy}

Add a few computationally easy steps:

3. Express in a **controlled vocabulary** (TROV)
4. Wrap everything into a package with a **cryptographic signature** → creates a **TRO**

:::
::: {.pane .no-label .wide}

![Example Trusted Research System](figs/TRACE-generic.png){.white-bg}

:::
::::

# Scenarios TRACE Addresses {.long-only}

## SCN1 — Restricted access data environments {.long-only .smaller}

::: {.pane .action}

Research data centers have no stake in any individual paper — they satisfy the **arm's-length** requirement. Many already have formal, hands-off job processing.

:::

Partners at **central banks** (Banca d'Italia, Bundesbank, Banco de Portugal) are implementing TRACE-compliant capabilities.

## SCN2 — Transient resources {.long-only .smaller}

::: {.pane .action}

Datasets are removed, commercial APIs and compute services are discontinued. A TRACE-compliant package is credible evidence that the code ran **when the data or services were still available**.

:::

For instance, **deprecated commercial LLM APIs!**

## SCN3 — Certification at the source {.long-only .smaller}

::: {.pane .action}

Long-running jobs on university clusters: job schedulers such as **SLURM** can be configured with TRACE-compliant queues.

:::

**Universities become producers of TROs**, providing enhanced credibility to affiliated researchers.

## SCN4 — Journal reproducibility checks {.long-only .smaller}

::: {.pane .action}

Authors use SIVACOR to demonstrate push-button reproducibility before submission. Journals with and without data editors can rely on the TRACE-compliant package.

:::

Estimated **20–40%** of AEA submissions are amenable to this — see the [SIVACOR numbers](#sivacor-at-the-aea).

## SCN5 — Comparing reproducibility services {.long-only .smaller}

::: {.pane .action}

TRACE provides a systematic, standardized vocabulary — machine- and human-readable — to compare Codeocean, cascad, World Bank, and others.

:::
