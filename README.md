# Azure Terraform synthetic suite: rules 51–100

This repository contains **1,000 isolated cases for 50 Azure rules**: five cases
in each of `TP`, `TN`, `FP`, and `FN` for every selected rule. Each case includes
`main.tf` and `case.json`. These are static scanner fixtures, not a deployable
Azure environment.

Start with [validation results](reports/validation_summary.md),
[CSV results](reports/validation.csv), or the
[ordered rule list](manifests/selected_rules.csv).

## Selection

The source workbook is `Moole_IAC_Rules_Consolidated.xlsx`, sheet `Terraform Rules`.
Selection preserves the saved Excel row visibility and original row order, keeps
provider `AZURE`, and excludes every status containing `REJECT`, including mixed
statuses. Positions **51 through 100 of that eligible list** are selected.
These are not Excel row numbers or numeric Checkov ID suffixes.

The first selected rule is `CKV_AZURE_132` at Excel row 648. The last is
`CKV_AZURE_19` at row 711. The selection includes 21 `ACCEPTED WITH MODIFICATION`
and 29 `RECOMMENDATION` entries. No rule was dropped to meet a file or line limit.
All 50 implementations are mapped by ID to the supplied Checkov checkout.
[Selection metadata](manifests/selected_rules.json) includes workbook analysis,
source locations, and SHA-256 fingerprints.

## Intent and observed classifications

Folder names describe the intended test category. Actual classifications compare
the target check's observed decision with each fixture's declared policy oracle.
Recommendation fixtures explicitly assume that the recommendation is required
for that workload. Noncompliance is not a claim of exploitability.

| Folder | Fixture policy ground truth | Correct result | Purpose |
|---|---|---|---|
| TP | Noncompliant | FAILED | Ordinary violation scenarios |
| TN | Compliant | PASSED | Ordinary compliant scenarios |
| FP | Compliant | PASSED | Scenarios that challenge false-positive handling |
| FN | Noncompliant | FAILED | Scenarios that challenge false-negative handling |

A passing FP-folder case is an observed TN. A failing FN-folder case is an
observed TP. No results are forced through changed rules or skip comments.
Unknown or missing target records, skipped checks, parser failures, conflicting
decisions, and internal check exceptions remain **UNCLASSIFIED**. In particular,
an absent result is not counted as a false negative.

`case.json` holds the case definition with `classification_status: UNVERIFIED`.
The authoritative observed classifications are in `reports/validation.json`
and `reports/validation.csv`, with original Checkov JSON under `reports/raw/`.
Internal scanner exceptions are captured separately in the validation JSON.

## Case variation

Each rule has an explicit resource model and compliant/noncompliant configuration.
Where applicable, cases vary resource types, legacy/renamed fields, TLS versions,
NSG shapes, retention forms, or subscription resource types. Absent-block cases
retain the intentional absence while varying surrounding expressions.

| Case number | TP and TN expression form | FP and FN expression form |
|---|---|---|
| 01 | Literal values | Object merge with the effective value last |
| 02 | Named locals | Null fallback or list concatenation |
| 03 | Typed variables with defaults | `try()` fallback after an invalid index |
| 04 | Map lookup | JSON encode/decode round trip |
| 05 | Known conditional | Singleton for-expression |

The `semantic_inputs` in each case definition list the explicit effective values.
Terraform's own evaluator verifies these expression values independently of
Checkov. The oracle verifier first compares every parsed fixture to its model,
then evaluates the captured expressions in a provider-free module.

## Notable policy assumptions

- `CKV_AZURE_152` uses the documented `Consumption_0` SKU. The fixture checks
  the client-certificate flag for a workload requiring that flag; it does not
  establish effective certificate trust-policy enforcement. The local rule's
  `Consumption` comparison leaves these valid-SKU cases without target records.
- `CKV_AZURE_163` declares Defender CSPM container-registry vulnerability
  assessment settings in the same subscription scope. The noncompliant cases
  explicitly select Free with no alternative scanning integration declared.
  Registry SKU alone does not establish this scanning configuration.
- `CKV_AZURE_170` treats both Standard and Premium as satisfying the adopted
  AKS uptime-SLA policy. The FP group exercises Premium.
- `CKV_AZURE_165` explicitly assumes deployments need eastus and westus2.
  `CKV_AZURE_178` assumes a static SSH key is required and no alternative Entra
  SSH authentication is configured. `CKV_AZURE_186` assumes customer-managed
  encryption keys are required; absent CMK configuration does not mean absent
  platform encryption.
- `CKV_AZURE_189` treats disabled public access or a restricted default-Deny ACL
  as compliant. A populated allowlist combined with default Allow is still
  noncompliant with this fixture objective.

Primary references supporting these distinctions:
[API Management SKU and certificate flag](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management),
[Defender pricing and scanning extension](https://registry.terraform.io/providers/hashicorp/azurerm/4.66.0/docs/resources/security_center_subscription_pricing),
[AKS SLA tiers](https://learn.microsoft.com/en-us/azure/aks/free-standard-pricing-tiers),
[ACR policy fields](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/container_registry),
[legacy ACR retention block](https://registry.terraform.io/providers/hashicorp/azurerm/3.115.0/docs/resources/container_registry).

## Layout

```text
cases/<rule_id>/<TP|TN|FP|FN>/case_01..05/
  main.tf
  case.json
manifests/
  selected_rules.json / selected_rules.csv
  cases.json / cases.csv
  protected_inputs_before.json
scripts/
  catalog.py
  fixture_core.py
  rule_models.py
  generate_cases.py
  validate_cases.py
  verify_oracles.py
  verify_preservation.py
  fixture_ssh_key.pub
  checkov-runtime-requirements.txt
reports/
  structure.json
  validation.json / validation.csv / validation_summary.md
  oracle_verification.json
  preservation.json
  runtime-packages.txt
  raw/<rule_id>/<category>/case_01..05.json
```

## Reproduce validation

Run these commands from this repository. The existing validation environment is
used read-only for dependencies. Checkov is imported directly from the supplied
`../../checkov` source tree, and its import path is verified. The scanner's
reported version is 3.4.5; source fingerprints identify the actual local code.

```sh
VALIDATION_PYTHON=../../.synthetic-validation/terraform-azure/.validation-venv/bin/python

# Selection, exact counts, fingerprints, metadata, targets, and HCL parsing.
"$VALIDATION_PYTHON" -B scripts/validate_cases.py --structure-only

# All 1,000 isolated cases against their individual target checks.
"$VALIDATION_PYTHON" -B scripts/validate_cases.py

# A focused run writes a separate aggregate report.
"$VALIDATION_PYTHON" -B scripts/validate_cases.py --rule CKV_AZURE_160

# Terraform 1.9.8 expression evaluation without provider initialization.
"$VALIDATION_PYTHON" -B scripts/verify_oracles.py

# Original input preservation evidence.
"$VALIDATION_PYTHON" -B scripts/verify_preservation.py
```

The validator returns nonzero for an execution/parser/check error. The current
suite exposes an internal NSG check exception, so the full scan is expected to
return 1 while still writing all 1,000 results. Policy disagreements alone do not
fail the default command. Add `--strict-oracle` to also fail on any disagreement
or unreported target. The reports distinguish the causes.

Use `--checkov-root /absolute/path/to/checkov` to choose a moved checkout, or
`--terraform-bin /absolute/path/to/terraform` with the oracle verifier. The
dependency requirements and observed package versions are included for
rebuilding an environment elsewhere. No installed PyPI Checkov is substituted
for the supplied code.

`generate_cases.py` regenerates this repository's owned fixtures and manifests.
Run it only when regeneration is intended, and rerun validation afterward.
All new runtime cache and oracle work files default to this repository's ignored
`.validation/` directory. External module downloads and image scans are disabled.
Python bytecode writes are disabled by `-B`.

## Validation scope and input preservation

All 1,000 files are Terraform-formatted and parsed. Terraform verified 2,056
effective probe values with zero mismatches. Checkov scans are isolated per case,
so resources in another case cannot affect a result. The raw reports preserve
the supplied scanner's actual decisions.

AzureRM provider-schema validation, Terraform plans, Azure deployment, remote
state, and live cloud behavior are outside this static suite. Some selected
checks target legacy resource schemas; the fixtures do not claim one common
AzureRM version across every legacy and modern resource. Unassigned credential
inputs are unrelated to the selected controls. The included SSH key is public
only, generated for these fixtures; no private key was retained.

The workbook, all 2,763 files in the Checkov package source tree, and all 1,160
non-metadata files in the earlier synthetic repository are fingerprinted before
and after validation. See [preservation evidence](reports/preservation.json).
No Checkov rule implementation was added or modified.
