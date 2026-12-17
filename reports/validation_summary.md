# Validation results

Checkov 3.4.5 was imported directly from `/Users/varshakawade/IAC/checkov`.
Run time (UTC): 2026-12-17T07:50:26.073762+00:00.

1000 isolated cases were scanned. All 1000 HCL files passed structural parsing and source-fingerprint checks.

| Observed classification | Cases |
|---|---:|
| TP | 428 |
| TN | 364 |
| FP | 125 |
| FN | 62 |
| UNCLASSIFIED | 21 |

FP/FN counts compare definite scanner results with the declared fixture policy oracle. Folder labels are scenario intent, not a promise of actual scanner errors. Unreported/unknown targets remain unclassified. Provider-schema validity and deployed Azure behavior were not tested.

## Results by requested category

| Folder | Observed TP | Observed TN | Observed FP | Observed FN | Unclassified |
|---|---:|---:|---:|---:|---:|
| TP | 235 | 0 | 0 | 10 | 5 |
| TN | 0 | 245 | 0 | 0 | 5 |
| FP | 0 | 119 | 125 | 0 | 6 |
| FN | 193 | 0 | 0 | 52 | 5 |

## Results by rule

| Rule | Cases | TP | TN | FP | FN | Unclassified |
|---|---:|---:|---:|---:|---:|---:|
| CKV_AZURE_132 | 20 | 10 | 6 | 4 | 0 | 0 |
| CKV_AZURE_134 | 20 | 10 | 6 | 4 | 0 | 0 |
| CKV_AZURE_137 | 20 | 6 | 10 | 0 | 4 | 0 |
| CKV_AZURE_138 | 20 | 6 | 10 | 0 | 4 | 0 |
| CKV_AZURE_139 | 20 | 10 | 6 | 4 | 0 | 0 |
| CKV_AZURE_14 | 20 | 10 | 6 | 4 | 0 | 0 |
| CKV_AZURE_140 | 20 | 10 | 6 | 4 | 0 | 0 |
| CKV_AZURE_141 | 20 | 10 | 6 | 4 | 0 | 0 |
| CKV_AZURE_142 | 20 | 10 | 6 | 4 | 0 | 0 |
| CKV_AZURE_143 | 20 | 6 | 10 | 0 | 4 | 0 |
| CKV_AZURE_145 | 20 | 10 | 6 | 4 | 0 | 0 |
| CKV_AZURE_146 | 20 | 6 | 10 | 0 | 4 | 0 |
| CKV_AZURE_147 | 20 | 10 | 6 | 4 | 0 | 0 |
| CKV_AZURE_148 | 20 | 10 | 6 | 4 | 0 | 0 |
| CKV_AZURE_149 | 20 | 6 | 10 | 0 | 4 | 0 |
| CKV_AZURE_15 | 20 | 10 | 6 | 4 | 0 | 0 |
| CKV_AZURE_150 | 20 | 10 | 6 | 4 | 0 | 0 |
| CKV_AZURE_151 | 20 | 10 | 6 | 4 | 0 | 0 |
| CKV_AZURE_152 | 20 | 0 | 0 | 0 | 0 | 20 |
| CKV_AZURE_153 | 20 | 10 | 6 | 4 | 0 | 0 |
| CKV_AZURE_154 | 20 | 10 | 6 | 4 | 0 | 0 |
| CKV_AZURE_155 | 20 | 10 | 6 | 4 | 0 | 0 |
| CKV_AZURE_156 | 20 | 10 | 6 | 4 | 0 | 0 |
| CKV_AZURE_157 | 20 | 10 | 6 | 4 | 0 | 0 |
| CKV_AZURE_158 | 20 | 6 | 10 | 0 | 4 | 0 |
| CKV_AZURE_160 | 20 | 4 | 9 | 0 | 6 | 1 |
| CKV_AZURE_161 | 20 | 10 | 6 | 4 | 0 | 0 |
| CKV_AZURE_162 | 20 | 6 | 10 | 0 | 4 | 0 |
| CKV_AZURE_163 | 20 | 4 | 6 | 4 | 6 | 0 |
| CKV_AZURE_165 | 20 | 10 | 6 | 4 | 0 | 0 |
| CKV_AZURE_166 | 20 | 10 | 6 | 4 | 0 | 0 |
| CKV_AZURE_167 | 20 | 10 | 9 | 1 | 0 | 0 |
| CKV_AZURE_17 | 20 | 10 | 6 | 4 | 0 | 0 |
| CKV_AZURE_170 | 20 | 10 | 5 | 5 | 0 | 0 |
| CKV_AZURE_171 | 20 | 10 | 10 | 0 | 0 | 0 |
| CKV_AZURE_172 | 20 | 10 | 6 | 4 | 0 | 0 |
| CKV_AZURE_174 | 20 | 6 | 10 | 0 | 4 | 0 |
| CKV_AZURE_176 | 20 | 10 | 10 | 0 | 0 | 0 |
| CKV_AZURE_177 | 20 | 10 | 6 | 4 | 0 | 0 |
| CKV_AZURE_178 | 20 | 10 | 10 | 0 | 0 | 0 |
| CKV_AZURE_179 | 20 | 10 | 6 | 4 | 0 | 0 |
| CKV_AZURE_180 | 20 | 6 | 10 | 0 | 4 | 0 |
| CKV_AZURE_181 | 20 | 10 | 10 | 0 | 0 | 0 |
| CKV_AZURE_184 | 20 | 6 | 10 | 0 | 4 | 0 |
| CKV_AZURE_185 | 20 | 6 | 10 | 0 | 4 | 0 |
| CKV_AZURE_186 | 20 | 10 | 10 | 0 | 0 | 0 |
| CKV_AZURE_187 | 20 | 10 | 6 | 4 | 0 | 0 |
| CKV_AZURE_188 | 20 | 10 | 6 | 4 | 0 | 0 |
| CKV_AZURE_189 | 20 | 4 | 7 | 3 | 6 | 0 |
| CKV_AZURE_19 | 20 | 10 | 6 | 4 | 0 | 0 |

## Baseline discrepancies

These TP/TN baseline groups did not match their fixture oracles; rule implementations were not changed.

- `CKV_AZURE_152`: 5 `TP` cases returned `NOT_EVALUATED_OR_UNKNOWN`. [Representative case](../cases/CKV_AZURE_152/TP/case_01/main.tf).
- `CKV_AZURE_152`: 5 `TN` cases returned `NOT_EVALUATED_OR_UNKNOWN`. [Representative case](../cases/CKV_AZURE_152/TN/case_01/main.tf).
- `CKV_AZURE_160`: 2 `TP` cases returned `PASSED`. [Representative case](../cases/CKV_AZURE_160/TP/case_03/main.tf).
- `CKV_AZURE_163`: 5 `TP` cases returned `PASSED`. [Representative case](../cases/CKV_AZURE_163/TP/case_01/main.tf).
- `CKV_AZURE_189`: 3 `TP` cases returned `PASSED`. [Representative case](../cases/CKV_AZURE_189/TP/case_03/main.tf).

See [CSV results](validation.csv), [full JSON evidence](validation.json), [structural checks](structure.json), and [Terraform expression verification](oracle_verification.json). Raw Checkov results are under `raw/`.

## Scanner check errors

Checkov logged internal check exceptions for these cases. They remain unclassified and do not count as scanner passes or false negatives.

- `CKV_AZURE_160/FP/case_05`: AttributeError: 'list' object has no attribute 'lower'. [Fixture](../cases/CKV_AZURE_160/FP/case_05/main.tf).