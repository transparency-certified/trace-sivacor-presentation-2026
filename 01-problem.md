# The Problem

## Computational Reproducibility in the Social Sciences {.smaller}

::: {.pane .current}

- Research communities increasingly require sharing of **data, code, and methods**
- Trend is clear: *any data* that can reasonably be shared, and all code, *should be made available*
- Consumers combine data and code, **re-run it**, and validate the analysis

:::

## But what makes this hard in practice? {.long-only .smaller}

:::: {.panes}
::: {.pane .risk .wide}

- Data withheld for *ethical*, legal, or contractual reasons

:::
::: {.pane .no-label}

![](./figs/imprivata-privacy.png)

:::
::::

## But what makes this hard in practice? {.long-only .smaller}

:::: {.panes}
::: {.pane .risk .wide}

- Data withheld for ethical, legal, or contractual reasons
- Processing is time-consuming or requires *rare computing* resources

:::
::: {.pane .no-label}

![](./figs/Cray-Supercomputer-1233168151.png)

:::
::::

## But what makes this hard in practice? {.smaller}

:::: {.panes}
::: {.pane .risk .wide}

- Data withheld for ethical, legal, or contractual reasons
- Processing is time-consuming or requires rare computing resources
- Raw data, software, services may be transient, ephemeral, or *deleted*

:::
::: {.pane .no-label}

![](./figs/whitehouse-404.jpg)

:::
::::

## Recent Evidence {.smaller .long-only}

:::: {.panes}
::: {.pane .evidence .wide}

April 2026 issue of *Nature* on social science reproducibility:

- Headline: **"Half of social-science studies fail replication test"**
  - But: only *30% of articles yielded data*

:::
::: {.pane .no-label}

![Fig 2, @miskeInvestigatingReproducibilitySocial2026](figs/Screenshot%202026-04-21%20at%2019-44-25%20Fig.%202%20Data%20and%20code%20availability%20by%20field.%20Nature.png)

:::
::::

## Recent Evidence {.smaller .long-only}

:::: {.panes}
::: {.pane .evidence .wide}

April 2026 issue of *Nature* on social science reproducibility:

- Headline: **"Half of social-science studies fail replication test"**
  - But: only 30% of articles yielded data; *only 24% were attempted*

:::
::: {.pane .no-label}

![Fig 2, @miskeInvestigatingReproducibilitySocial2026](figs/Screenshot%202026-04-21%20at%2019-44-25%20Fig.%202%20Data%20and%20code%20availability%20by%20field.%20Nature.png)

:::
::::

## Conditional reproducibility fair {.smaller}

:::: {.panes}
::: {.pane .evidence .wide}

April 2026 issue of *Nature* on social science reproducibility:

- Headline: **"Half of social-science studies fail replication test"**
  - *74% of those attempted* were exactly or approximately *reproducible*

:::
::: {.pane .no-label}

![Fig 2, @miskeInvestigatingReproducibilitySocial2026](figs/Screenshot%202026-04-21%20at%2019-44-25%20Fig.%202%20Data%20and%20code%20availability%20by%20field.%20Nature.png)

:::
::::

## Enormous effort {.smaller}

:::: {.panes}
::: {.pane .evidence .wide}

@brodeur2026, crowdsourced with Sloan funding:

- Required **80 replication games** and **3,500+ researchers**

:::
::: {.pane .no-label}

![Fig 2, @brodeur2026](figs/Screenshot%202026-04-21%20at%2019-47-18%20Fig.%202%20Statistical%20significance%20of%20publication%20and%20reanalysis.%20Nature.png)

:::
::::

## Conditional reproducibility fair {.smaller}

:::: {.panes}
::: {.pane .evidence .wide}

@brodeur2026, crowdsourced with Sloan funding:

- Required **80 replication games** and **3,500+ researchers**
- *85% of 110 articles* (2022–2023) were reproducible

:::
::: {.pane .no-label}

![Fig 2, @brodeur2026](figs/Screenshot%202026-04-21%20at%2019-47-18%20Fig.%202%20Statistical%20significance%20of%20publication%20and%20reanalysis.%20Nature.png)

:::
::::

## But: Restricted Data Remains Unassessed

::: {.pane .risk}

**None** of these studies even attempted papers whose data cannot be published — entire swaths of the social science literature remain outside scope.

:::

## This is not new {.smaller .long-only}

:::: {.panes}
::: {.pane .evidence}

In leading economics journals, **68–75%** of articles are based on microdata that cannot be freely redistributed [@chetty2012a; @aeadataeditor_report2025; @aeadataeditor_report2026].

:::
::: {.pane .no-label}

![Figure 2 in @chetty2012a, as reproduced by @Vilhuber2018-zq](figs/chetty_admin_data_trends.png){.white-bg}

:::
::::

## The Scale of the Challenge {.smaller}

:::: {.panes}
::: {.pane .evidence}

AEA Data Editor, Dec 2025 – Nov 2026 (443 manuscripts assessed):

- **30%** (131) used data with *no access restrictions* — in scope for replication studies
- **70%** (311) used data subject to access and re-publication restrictions

:::
::: {.pane .no-label .wide}

![Access categories, and whether private access was obtained [@aeadataeditor_report2026]](figs/figure_access_provision_2026.png){.white-bg}

:::
::::

## The Scale of the Challenge {.smaller}

:::: {.panes}
::: {.pane .evidence}

Of the restricted papers:

- The AEA team obtained private access to **40%** (125), and checked computational reproducibility itself
- But that is an *assertion by the data editor*: trustworthy, perhaps, but verifiable by others only with substantial effort

:::
::: {.pane .no-label .wide}

![Access categories, and whether private access was obtained [@aeadataeditor_report2026]](figs/figure_access_provision_2026.png){.white-bg}

:::
::::

# An information and trust problem

## An information and trust problem {.smaller}

::: {.pane .stakes}

- Verification at large cannot ascertain whether replication packages are reproducible.
- Yet many of those same packages are reproducible.
- That fact might rely on trust in data editors, or others.

:::

## The Key Question

::: {.pane .new .no-label}

*What if it were possible to credibly demonstrate that the* **original execution of the computational artifacts** *occurred in a transparent fashion, even when* **data cannot be published**, *and is consistent with the deposited computational artifacts (code) and outputs (figures and tables)?*

:::

## The Key Question {.long-only}

::: {.pane .new .no-label}

*What if it were not necessary to re-run the code?*

:::

## Certification {.smaller}

::: {.pane .remedy}

If reproducibility can be **certified at the source**, then:

- Readers can trust results and focus on **robustness**, not reproduction
- Researchers can convey *credibility* even when data cannot be shared
- The **scale** of verification effort **shrinks** dramatically

:::
