# Appendix: the human-readable report

Excerpts from the report for E259616V1, in report order ([pure TRACE](example/REPORT-E259616V1.md) · [with SIVACOR vocabulary ‡](example/REPORT-E259616V1-sivacor.md))

## Report: legend and the ‡ mark {.smaller}

::: {.pane .example .full}

```text
Legend. Status of a file relative to the arrangement before it:
🟦 ＋ added · 🟧 ≠ changed (same path, different content) · 🟥 ✕ removed (shown as a struck-through gap) · ⬜ = unchanged.
Colour is always paired with a symbol and a word.
‡ marks information recorded in the TRO in the SIVACOR vocabulary (`sivacor:` fields), not in the TRACE vocabulary.
Arrangements are numbered as in the TRO (`arrangement/0`, `arrangement/1`, …).
```

:::

::: {.pane .new .no-label}

Every status has a colour, a symbol and a word, so it reads without colour. ‡ appears only in the SIVACOR template; the pure TRACE template shows ‡ fields as recorded, without interpretation.

:::

## Report: at a glance {.smaller}

::: {.pane .example .full}

```text
- 2 workflow steps, from 2026-10-13 12:11:24 to 2026-10-13 12:46:48 (35 min 23 s).
- Files: 618 in the submitted package, 611 at the end.
- Signature: ✓ valid, checked against the TRS's public key taken from the TRS keys file
  `sivacor-trs-keys.json`, whose fingerprint matches the one given
- Step 2 (“SIVACOR Workspace pruning step”): 0.4 s; internet isolation not attested, so not enforced.
```

:::

::: {.pane .new .no-label}

The overview a journal editor needs: how many steps, how long, how many files, and whether the signature and the key can be trusted. The warning about internet access is repeated here on purpose.

:::

## Report 1: system description {.smaller}

::: {.pane .example .full}

```text
- System: sivacor
- Description: SIVACOR AEA Infrastructure
- Owner: SIVACOR Team
- Contact: admin@sivacor.org
- URL: https://sivacor.org/
- Profile: SIVACOR TRO profile
- stackVersion ‡ (`sivacor:stackVersion`): 0.3.0
- TRO declared by: SIVACOR/tro_utils, on 2026-10-13 12:11:22 (with tro-utils 0.5.1)
- TRACE vocabulary version: 0.1
```

:::

::: {.pane .new .no-label}

The *Trusted Research System* (TRS) is the party that vouches for what happened. These fields come from the TRO as recorded.

:::

## Report 1: declared capabilities {.smaller}

::: {.pane .example .full}

```text
Declared capabilities (TRACE vocabulary, as encoded in the TRO). These are what the system can do;
what it applied to each step is listed under that step in section 3.

- `CanIsolateEnvironment`: Runs each step in an isolated environment
- `CanProvideInternetIsolation`: Can cut the step off from the internet
- `CanPreventAuthorIntervention`: Prevents the author from intervening while a step runs
- `CanEnforceCapabilitiesTechnically`: Enforces the above by technical means, not by policy
```

:::

::: {.pane .new .no-label}

A capability is what the system *can* do. Whether it was used for a given step is a separate statement (the attestations in section 3).

:::

## Report 2: contents of the submitted package {.smaller .smallest}

::: {.pane .example .full}

```text
Arrangement 0 “Before executing workflow” held 618 files (615 distinct content hashes).

File types (inferred from the MIME type recorded for each file in the TRO): 542 PNG image, 34 CSV,
19 plain text (possibly code, logs or data), 8 unknown (type not recorded correctly), 7 PDF,
5 binary (possibly data), 2 application/json, 1 text/x-c.
```

:::

::: {.pane .new .no-label}

Types come from the MIME types in the TRO. "Possibly code, logs or data" marks types that cannot tell code from data; a collapsed table in the report lists those files (32 here) by extension, e.g. `.r` plain text: 5, `.rds` binary: 3.

:::

## Report 3: step 1, what ran {.smaller .smallest}

::: {.pane .example .full}

```text
- Ran: 2026-10-13 12:11:24 to 2026-10-13 12:46:32 (35 min 7 s, as recorded by the TRS)
- Input: arrangement 0 “Before executing workflow” → Output: arrangement 1 “After executing workflow step 1”
- Command ‡: `/usr/local/bin/R --no-save --no-restore -f 00_Master.R`, started in `/workspace/project/.`
- Environment ‡: Docker container `rocker/geospatial:4.4.1`; host system Ubuntu 24.04.5 LTS, x86_64,
  AMD EPYC-Milan Processor, 8 CPUs, 29.4 GiB RAM (30 GB requested for the step)
- Resources used ‡: container ran 34 min 24 s; 36.4 CPU-minutes; peak 7.2 cores busy; peak memory 6.0 GiB; peak disk 2.6 GiB
```

:::

::: {.pane .new .no-label}

Command, environment and resources are SIVACOR vocabulary (‡), so only the SIVACOR template shows them. The pure TRACE template says only that the TRO records 21 more fields for this step.

:::

## Report 3: step 1, system details {.smaller .smallest}

::: {.pane .example .full}

```text
System details
- Image digest ‡: `rocker/geospatial@sha256:48dad9dc0917ffae05955b6d8c20edc90b32a885ead97bf8ef84153d5620832d`, 1.6 GiB
- Host kernel ‡: linux 7.0.0-38-generic
- Disk ‡: workspace 57.1 GiB
- Container settings ‡: system files read-only; runs as an unprivileged user (`1000:1000`);
  memory capped at 27.4 GiB; network access enabled;
  writable/visible locations: `/workspace` (read-write), `/tmp` (read-write)
```

:::

::: {.pane .new .no-label}

The image **digest** pins the exact container, not just its tag. Environment variables and host paths are deliberately never shown, since they can name licence servers and internal machines.

:::

## Report 3: step 1, attestations {.smaller .smallest}

::: {.pane .example .full}

```text
TRS attestations for this step:
- ✓ Ran in an isolated environment (`EnvironmentIsolation`, warranted by `CanIsolateEnvironment`)
- ✓ Ran without intervention by the author (`NonInteractiveExecution`, warranted by `CanPreventAuthorIntervention`)
- ✓ The above were enforced technically (`CapabilitiesTechnicallyEnforced`, warranted by `CanEnforceCapabilitiesTechnically`)
- ✗ Internet isolation: not attested, so, by inference, not enforced (`CanProvideInternetIsolation` not invoked).
  The run settings ‡ also record network access as enabled (`network_disabled: false`).
```

:::

::: {.pane .new .no-label}

✓ means the TRS attested it for this step. ✗ "not attested, so not enforced": the capability exists but the TRO does not say it was used, so it is treated as not enforced.

:::

## Report 3: step 1, changes {.smaller}

::: {.pane .example .full}

```text
Change relative to the previous arrangement:
🟦 ＋ 3070 added · 🟧 ≠ 553 changed · 🟥 ✕ 0 removed · ⬜ = 65 unchanged
```

:::

::: {.pane .new .no-label}

Counts compare arrangement 1 with arrangement 0. The report lists every added and changed file in collapsed sections (3070 and 553 here), so the run's regenerated output (including installed R packages) is visible.

:::

## Report 3: step 2, pruning {.smaller}

::: {.pane .example .full}

```text
- Ran: 2026-10-13 12:46:47 to 2026-10-13 12:46:48 (0.4 s, as recorded by the TRS)
- Input: arrangement 1 “After executing workflow step 1” → Output: arrangement 2 “After executing workflow step 2”
- Environment: no container recorded for this step
- ✗ Environment isolation: not attested, so, by inference, not enforced (`CanIsolateEnvironment` not invoked)

🟦 ＋ 0 added · 🟧 ≠ 0 changed · 🟥 ✕ 3077 removed · ⬜ = 611 unchanged
```

:::

::: {.pane .new .no-label}

The pruning step removes workspace material not shipped (3077 files relative to arrangement 1; the removed files are listed). It is the TRS's own step, so none of the four capabilities is attested for it.

:::

## Report 4: summary analysis {.smaller}

::: {.pane .example .full}

```text
Comparing the final arrangement 2 “After executing workflow step 2” with the submitted
arrangement 0 “Before executing workflow”.

Start: 618 files. End: 611 files.

🟦 ＋ 0 added · 🟧 ≠ 552 changed · 🟥 ✕ 7 removed · ⬜ = 59 unchanged

- 🟥 ✕ `Data_Restricted/AnnualSurveyColleges.Rda`
- 🟥 ✕ `Data_Restricted/AnnualSurveyColleges/cbcnvt83.txt`
```

:::

::: {.pane .new .no-label}

The net effect for the reader: 552 files regenerated by the run, and the 7 restricted files removed (all 7 are listed in the report).

:::

## Report: how to verify {.smaller .smallest}

::: {.pane .example .full}

```text
✓ The signature is valid. The TRS's public key was taken from the TRS keys file `sivacor-trs-keys.json`.
Checked 2026-12-13 22:34 UTC with tro-utils 0.6.1.

Signature: OK
Signed by: Admin SIVACOR <admin@sivacor.org>
Key fingerprint: F7DB48539F207AD4612DC408D8BB2071862AFF4A
Key confirmed by: the fingerprint you gave
Key listed in: sivacor-trs-keys.json (current)
Timestamp: 2026-10-13T12:46:52+00:00

Fingerprint of all declared file contents (`sha256`): `4697588223fa7d340176dfc14ea7bd37e7408d2e4721bf3b157d0748d9b3a961`.
```

:::

::: {.pane .new .no-label}

The check ran when the report was generated, against a key from **outside** the TRO. The composition fingerprint changes if any declared file's content changes.

:::

## Report: checking it yourself {.smaller}

::: {.pane .howto .full}

```text
# 1. Files: do the delivered files match the final arrangement?
tro-utils verify-package tro/tro-6ace1f5f94d09ede0a87cf07.jsonld <DIRECTORY-WITH-THE-FILES> --arrangement-id arrangement/2 --verbose
# 3. Signature, checked with GnuPG alone ...
gpg --verify tro/tro-6ace1f5f94d09ede0a87cf07.sig tro/tro-6ace1f5f94d09ede0a87cf07.jsonld
# 4. Trusted timestamp
tro-utils verify-timestamp tro/tro-6ace1f5f94d09ede0a87cf07.jsonld
```

:::

::: {.pane .new .no-label}

The report also gives key-retrieval commands (step 2: Web Key Directory, key server or key file), to be compared with the fingerprint the TRS publishes. Only `arrangement/2` is expected to match the delivered files.

:::
