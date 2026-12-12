# Development for TRACE / SIVACOR

## TRACE

::: {.pane .stakes}

Implementations bring up issues, which need review and implementation.

> We need you!

:::

## Current known issues {.smaller}

::: {.pane .current}

These are in scope for inclusion in the next release of TRACE:

- **Explicit** rather than implicit disclaimers ([issue 37 ⏳](https://github.com/transparency-certified/trace-specification/issues/37))
- TRO software: what created the TRO? ([issue 11 ✅](https://github.com/transparency-certified/trace-specification/issues/11), included in `0.1`)
- Describe the **software environment** used to create an arrangement ([issue 10 ⏳](https://github.com/transparency-certified/trace-specification/issues/10))

:::

## Tools for consumers {.smaller}

::: {.pane .new}

- `tro-utils verify-signature`: check a TRO against a key list **published by the TRS** (`--trs-keys`), including after key rotation (✅ 0.5.3)
- `tro-utils verify-package`: check a package against any arrangement, file by file
- Human-readable TRO reports (⏳ in development; see the [example](example/REPORT-E259616V1.md))

:::

## SIVACOR

::: {.pane .current}

Allows to demonstrate features that are relevant for TRACE in an open testable environment

:::

## Recent additions {.smaller}

::: {.pane .new}

- Automatic file-level redaction (removing files) ([frontend #27 ⏳](https://github.com/SIVACOR/aea-sivacor/issues/27), [backend #81 ✅](https://github.com/SIVACOR/girder-sivacor/pull/81)) — used by @Bleemer2026b
- Multi-software workflow support ([backend #14 ✅](https://github.com/SIVACOR/girder-sivacor/issues/14))
- Environment variables ("secrets") ([frontend #29 ✅](https://github.com/SIVACOR/aea-sivacor/pull/29), [backend #82 ✅](https://github.com/SIVACOR/girder-sivacor/pull/82))
- Published signing-key list: [docs.sivacor.org/docs/keys](https://docs.sivacor.org/docs/keys/)

:::
