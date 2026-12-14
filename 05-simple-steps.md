# A simple TRO process

[skip this section →](#/sivacor){.skip-link}

## A simple TRO process

:::: {.panes}
::: {.pane .howto}

Full walk-through: the [provider tutorial](https://transparency-certified.github.io/example/provider-tutorial) on the TRACE website.

Commands use [`tro-utils`](https://github.com/transparency-certified/tro-utils), the Python reference implementation.

:::
::: {.pane .no-label .wide}

![](figs/tutorial/overview.png){.white-bg}

:::
::::

## 1. Set up the system {.smaller}

:::: {.panes}
::: {.pane .howto}

The organization prepares its **Transparent Research System**:

- Generate a **signing key** (GPG)
- Describe the system's **capabilities** and owner (`trs.jsonld`)
- Install the TRACE tooling (`tro-utils`)

```bash
gpg --full-generate-key
pip install tro-utils
```

:::
::: {.pane .no-label .wide}

![](figs/tutorial/trs-certificate.png){.white-bg}

:::
::::

## 2. Snapshot before {.smaller}

:::: {.panes}
::: {.pane .howto}

Record the **initial state** of the project — code and data exactly as submitted, before anything runs.

```bash
tro-utils --declaration $TROFILE \
  --profile $TRS_LOCATION \
  arrangement add project1234 \
  -m "Before executing workflow"
```

:::
::: {.pane .no-label .wide}

![](figs/tutorial/arrangement0.png){.white-bg}

:::
::::

## 3. Run the workflow {.smaller}

:::: {.panes}
::: {.pane .howto}

Run the **research code**.

- Ideally: unattended, push-button.
- Possible: manual, by non-authors

:::
::: {.pane .no-label .wide}

![](figs/tutorial/run.png){.white-bg}

:::
::::

## 4. Snapshot after {.smaller}

:::: {.panes}
::: {.pane .howto}

Record the **state after the run**: every file the run produced or changed.

```bash
tro-utils --declaration $TROFILE \
  arrangement add project1234 \
  -m "After executing workflow"
```

:::
::: {.pane .no-label .wide}

![](figs/tutorial/arrangement1.png){.white-bg}

:::
::::

## 5. Remove what cannot be released {.smaller}

:::: {.panes}
::: {.pane .howto}

Remove confidential files (disclosure review), then record the **final, releasable state**.

The removed files stay identified in the TRO — by their **hashes**.

:::
::: {.pane .no-label .wide}

![](figs/tutorial/removal.png){.white-bg}

:::
::::

## 6. Add run details {.smaller}

:::: {.panes}
::: {.pane .howto}

Attach **execution metadata**: what ran, on what, and what the system attests.

```bash
tro-utils --declaration $TROFILE \
  performance add \
  -m "Standard workflow" \
  -c trov:NonInteractiveExecution \
  -a arrangement/0 -M arrangement/1
```

:::
::: {.pane .no-label .wide}

![](figs/tutorial/performances.png){.white-bg}

:::
::::

## 7. Sign and publish {.smaller}

:::: {.panes}
::: {.pane .howto}

**Sign** the TRO, with a trusted timestamp; **publish** it, or **send** it to the authors.

```bash
tro-utils --declaration $TROFILE sign
```

:::
::: {.pane .no-label .wide}

![](figs/tutorial/tro.png){.white-bg}

:::
::::
