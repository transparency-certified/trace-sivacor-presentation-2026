# Checking a TRO

<!-- All output on these slides was produced on 2026-12-13 with tro-utils 0.6.1,
     on the package downloaded from https://doi.org/10.3886/E259616V1 (TZ=UTC).
     The reports were produced with make-report.py and the templates
     human-readable-report.jinja2 (pure TRACE) and human-readable-report-sivacor.jinja2
     (adds the SIVACOR vocabulary, marked ‡), in contrib/human-readable-report/
     on the issue1 branch of SIVACOR/tro-report (see SIVACOR/tro-report issue 1).
     Commands follow https://transparency-certified.github.io/docs/consumers -->

## Who checks a TRO? {.smaller}

:::: {.panes}
::: {.pane .current}

The **consumers** of a TRO:

- a *journal*, verifying compliance with its policy
- a *reader*, assessing the credibility of the research
- a *researcher*, deciding whether to build on the package

:::
::: {.pane .remedy}

Three levels of verification:

1. **Who** signed it?
2. **When** was it signed?
3. Was it **manipulated**?

None of them requires **re-running the code**.

:::
::::

## The example {.smaller}

:::: {.panes}
::: {.pane .example}

@Bleemer2026, *JEP* 40(4)

Replication package [@Bleemer2026b]: <https://doi.org/10.3886/E259616V1>

- run on SIVACOR on **13 October 2026**
- uses restricted **College Board** data

:::
::: {.pane .no-label}

```text
259616-V1.zip
├── tro/
│   ├── tro-6ace1f5f94d09ede0a87cf07.jsonld
│   ├── tro-6ace1f5f94d09ede0a87cf07.sig
│   └── tro-6ace1f5f94d09ede0a87cf07.tsr
├── project/
│   └── ...
├── stderr-6ace1f5f94d09ede0a87cf07
└── stdout-6ace1f5f94d09ede0a87cf07
```

`.jsonld`: declaration · `.sig`: signature · `.tsr`: trusted timestamp

:::
::::

## 0. Get the tools {.smaller}

::: {.pane .howto .full}

```bash
python3 -m venv tro-venv && . tro-venv/bin/activate
pip install tro-utils          # 0.5.3 or later for verify-signature
```

Get SIVACOR's key list from **outside** the TRO (its [Signing key](https://docs.sivacor.org/docs/keys/) page):

```bash
curl -fsSO https://docs.sivacor.org/keys/sivacor-trs-keys.json
```

From the top folder of the unpacked package:

```bash
TRO=tro/tro-6ace1f5f94d09ede0a87cf07.jsonld
```

:::

## 1. Who signed it? {.smaller}

::: {.pane .howto .full}

```bash
tro-utils verify-signature $TRO --trs-keys sivacor-trs-keys.json
```

```text
Signature: OK
Signed by: Admin SIVACOR <admin@sivacor.org>
Key fingerprint: F7DB48539F207AD4612DC408D8BB2071862AFF4A
Key listed in: sivacor-trs-keys.json (current)
Timestamp: 2026-10-13T12:46:52+00:00
```

:::

::: {.pane .risk}

Do not rely on the key **embedded** in the TRO alone: a forged TRO can embed its own key. Compare the *fingerprint* with the one the organization publishes.

:::

## 1. Who signed it? GnuPG alone {.smaller .long-only}

::: {.pane .howto .full}

No TRACE tooling needed:

```bash
curl -fsSO https://docs.sivacor.org/keys/sivacor-trs.asc
gpg --dearmor < sivacor-trs.asc > sivacor-trs.gpg
gpgv --keyring ./sivacor-trs.gpg \
     tro/tro-6ace1f5f94d09ede0a87cf07.sig $TRO
```

```text
gpgv: Signature made Tue 13 Oct 2026 12:46:51 PM UTC
gpgv:                using EDDSA key F7DB48539F207AD4612DC408D8BB2071862AFF4A
gpgv: Good signature from "Admin SIVACOR <admin@sivacor.org>"
gpgv:                 aka "SIVACOR TRS <editors@sivacor.org>"
```

`Good signature` means the declaration is exactly as signed — a single changed byte makes the check fail.

:::

## 2. When was it signed? {.smaller}

::: {.pane .howto .full}

```bash
tro-utils verify-timestamp $TRO
```

```text
Warning: certificate from '.../freetsa-tsa.pem' ... has expired
Warning: certificate from '.../freetsa-tsa.pem' ... is not a CA cert
Warning: certificate from '.../freetsa-tsa.pem' ... is not a CA cert
Verification: OK
```

(certificate paths and subjects shortened)

:::

::: {.pane .new .no-label}

Timestamp by [FreeTSA](https://freetsa.org), **13 October 2026, 12:46:52 UTC**. The timestamp keeps the TRO verifiable even after the signing key is retired. (The warnings are harmless.)

:::

## 3. Was it manipulated? {.smaller}

::: {.pane .howto .full}

```bash
tro-utils verify-package $TRO project/
```

```text
Verifying that arrangement 'arrangement/0' matches package contents of 'project/' ✗
Verifying that arrangement 'arrangement/1' matches package contents of 'project/' ✗
Verifying that arrangement 'arrangement/2' matches package contents of 'project/' ✓
```

:::

::: {.pane .new .no-label}

Only the **final, releasable** arrangement matches the downloaded package — as it should.

:::

## Three arrangements, two performances {.smaller}

::: {.pane .howto .full}

```bash
tro-utils --declaration $TRO arrangement list
```

```text
Arrangement(id=arrangement/0): Before executing workflow
Arrangement(id=arrangement/1): After executing workflow step 1
Arrangement(id=arrangement/2): After executing workflow step 2
```

With [`jq`](https://jqlang.org) ([commands](https://transparency-certified.github.io/docs/consumers#when-files-have-been-removed)):

```text
arrangement/0: 618 files
arrangement/1: 3688 files
arrangement/2: 611 files
trp/0: arrangement/0 -> arrangement/1 (SIVACOR workflow execution (00_Master.R) step 1)
trp/1: arrangement/1 -> arrangement/2 (SIVACOR Workspace pruning step)
```

:::

## What was removed? {.smaller .smallest}

::: {.pane .howto .full}

```bash
tro-utils verify-package $TRO project/ -a arrangement/0 -v
```

```text
                  Extra Files Found
┌───────────────────────────────────────────────────┐
│ Data_Restricted/AnnualSurveyColleges.Rda          │
│ Data_Restricted/AnnualSurveyColleges/cbcnvt83.txt │
│ Data_Restricted/AnnualSurveyColleges/cbcnvt85     │
│ Data_Restricted/AnnualSurveyColleges/cbcnvt88     │
│ Data_Restricted/AnnualSurveyColleges/tapea93.txt  │
│ Data_Restricted/AnnualSurveyColleges/tapea96.txt  │
│ Data_Restricted/AnnualSurveyColleges/tapea98.txt  │
└───────────────────────────────────────────────────┘
                       Mismatched Files Found
[... 552 files, not shown]
```


:::

::: {.pane .new .no-label}

The **7 restricted files** were present when the code ran, then removed, as the authors' `.sivacorignore` (`Data_Restricted/`) asked. The 552 "mismatched" files are output the run **regenerated**.

:::

## Removed, but still identified {.smaller}

::: {.pane .new}

The TRO records the **SHA-256 hash** of every removed file. The authors also list them in `project/Data_Restricted_sha256.txt`:

```text
d0a013aaef19bcfc7b69fe11a02255826b3bbeea2d0296d257d52cfec802bd0d  Data_Restricted/AnnualSurveyColleges/cbcnvt83.txt
```

The TRO's `arrangement/0` has the **same** hash for that file.

:::

::: {.pane .remedy}

A replicator who obtains the data from the College Board can confirm that it is **the data the code ran on**.

:::

## When a file has been modified {.smaller .long-only}

::: {.pane .risk}

A single number changed in an output table:

![](figs/tro-verify-modified.png){.white-bg}

:::

## A human-readable report {.smaller .smallest}

::: {.pane .howto .full}

Not everyone reads JSON-LD. A report template for `tro-utils report` (in development) checks the signature first, then summarizes the TRO. **Two templates:** pure TRACE (works for any TRS), and one that adds SIVACOR's own vocabulary, marked ‡.

```bash
python make-report.py $TRO -t human-readable-report.jinja2 -o REPORT-E259616V1.md \
  --trs-keys sivacor-trs-keys.json \
  --fingerprint F7DB48539F207AD4612DC408D8BB2071862AFF4A
```

```text
signature check: OK (tro-utils verify-signature --trs-keys sivacor-trs-keys.json --fingerprint F7DB48539F207AD4612DC408D8BB2071862AFF4A tro/tro-6ace1f5f94d09ede0a87cf07.jsonld)
```

(second run: `-t human-readable-report-sivacor.jinja2 -o REPORT-E259616V1-sivacor.md`)

:::

Full reports for E259616V1 (1.5 MB of Markdown each: every file, every step): [pure TRACE](example/REPORT-E259616V1.md) · [with SIVACOR vocabulary ‡](example/REPORT-E259616V1-sivacor.md)

## The report: at a glance {.smaller .smallest}

::: {.pane .example .full}

- **2 workflow steps**, from 2026-10-13 12:11:24 to 2026-10-13 12:46:48 (35 min 23 s).
- **Files:** 618 in the submitted package, 611 at the end.
- **Signature:** ✓ valid, checked against the TRS's public key taken from the TRS keys file `sivacor-trs-keys.json`, whose fingerprint matches the one given
- **Step 1** (“SIVACOR workflow execution (00_Master.R) step 1”): 35 min 7 s; internet isolation not attested, so not enforced.

:::

::: {.pane .risk}

This system *can* cut steps off from the internet, but it did not attest doing so for any step. Results may depend on material downloaded during the run (for example software packages) that is not part of this archive.

:::

## The report: what was attested {.smaller}

::: {.pane .example .full}

Step 1, from the SIVACOR template (‡ = SIVACOR vocabulary):

- **Command** ‡: `/usr/local/bin/R --no-save --no-restore -f 00_Master.R`, started in `/workspace/project/.`
- **Environment** ‡: Docker container `rocker/geospatial:4.4.1`
- **Resources used** ‡: container ran 34 min 24 s; 36.4 CPU-minutes; peak 7.2 cores busy; peak memory 6.0 GiB; peak disk 2.6 GiB

:::

## The report: what was attested (cont.) {.smaller}

::: {.pane .example .full}

Step 1, attestations:

- ✓ Ran in an isolated environment (`EnvironmentIsolation`, warranted by `CanIsolateEnvironment`)
- ✓ Ran without intervention by the author (`NonInteractiveExecution`, warranted by `CanPreventAuthorIntervention`)
- ✓ The above were enforced technically (`CapabilitiesTechnicallyEnforced`, warranted by `CanEnforceCapabilitiesTechnically`)
- ✗ Internet isolation: not attested, so, by inference, not enforced (`CanProvideInternetIsolation` not invoked). The run settings ‡ also record network access as enabled (`network_disabled: false`).

Summary, start → end: 🟦 ＋ **0** added · 🟧 ≠ **552** changed · 🟥 ✕ **7** removed · ⬜ = 59 unchanged

:::

## What the checks do not tell you

::: {.pane .risk}

A TRO that passes all three checks shows that the organization ran **the process it describes**, on **the files it lists**, at **the time it states**.

It does *not* assert that the analysis is scientifically correct, nor that the package is complete relative to the article.

:::
