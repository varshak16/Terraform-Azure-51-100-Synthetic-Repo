"""Validate fixture integrity and run the unchanged local Checkov Terraform runner.

Use --structure-only for counts, HCL parsing, source fingerprints and manifest QA.
Use --rule ID to scan one rule. Full results go to reports/validation.json and CSV.
Exit 0 means the suite ran without infrastructure/parsing errors, NOT that Checkov
matched every policy expectation. --strict-oracle also fails on disagreements or
unreported targets. FP/FN folder names are test intent, not observed outcomes.
"""
from __future__ import annotations

import argparse
import collections
import csv
import hashlib
import importlib.metadata
import json
import logging
import os
import sys
import time
from datetime import datetime, timezone
from pathlib import Path

sys.dont_write_bytecode = True
from catalog import DEFAULT_CHECKOV, ROOT, WORKBOOK, VALIDATION_HOME, select_rules, sha256


def preflight(checkov_root):
    import hcl2

    selected = json.loads((ROOT / "manifests/selected_rules.json").read_text())
    manifest = json.loads((ROOT / "manifests/cases.json").read_text())
    errors = []
    current = select_rules(checkov_root)
    if [r["rule_id"] for r in current] != [r["rule_id"] for r in selected["rules"]]:
        errors.append("Saved Excel selection differs from the generated manifest")
    if sha256(WORKBOOK) != selected["workbook_sha256"]:
        errors.append("Workbook fingerprint changed")
    for r in selected["rules"]:
        if sha256(checkov_root / "checkov" / r["checkov_source"]) != r["source_sha256"]:
            errors.append("Checkov source changed: " + r["rule_id"])
    case_count = len(current) * 20
    if len(manifest) != case_count or len({c["case_id"] for c in manifest}) != case_count:
        errors.append(f"Expected exactly {case_count} unique case IDs")
    groups = collections.Counter((c["rule_id"], c["category"]) for c in manifest)
    expected = {(r["rule_id"], cat) for r in selected["rules"] for cat in ("TP", "TN", "FP", "FN")}
    if set(groups) != expected or any(count != 5 for count in groups.values()):
        errors.append("Every selected rule must have exactly five cases in each of TP/TN/FP/FN")
    actual = set(ROOT.joinpath("cases").glob("*/*/case_*/main.tf"))
    expected_paths = {ROOT / c["relative_path"] / "main.tf" for c in manifest}
    if actual != expected_paths:
        errors.append("Filesystem cases do not match the manifest")
    parsed = 0
    for c in manifest:
        path = ROOT / c["relative_path"]
        if json.loads((path / "case.json").read_text()) != c:
            errors.append(c["case_id"] + ": case.json differs from manifest")
        if sha256(path / "main.tf") != c["hcl_sha256"]:
            errors.append(c["case_id"] + ": main.tf differs from manifest fingerprint")
        try:
            with (path / "main.tf").open() as f:
                doc = hcl2.load(f)
            addresses = {kind + "." + label for item in doc.get("resource", []) for kind, instances in item.items() for label in instances}
            if c["target_resource"] not in addresses:
                errors.append(c["case_id"] + ": target resource is absent")
            parsed += 1
        except Exception as exc:
            errors.append(c["case_id"] + ": " + str(exc))
    summary = {"rule_count": len(selected["rules"]), "case_count": len(manifest), "parsed_hcl_files": parsed,
               "category_counts": dict(collections.Counter(c["category"] for c in manifest)),
               "workbook_unchanged": sha256(WORKBOOK) == selected["workbook_sha256"],
               "source_fingerprints_match": not any("Checkov source changed" in e for e in errors),
               "errors": errors, "status": "PASSED" if not errors else "FAILED",
               "provider_schema_validated": False, "azure_resources_deployed": False}
    return selected, manifest, summary


def classify(truth, status):
    if status not in ("PASSED", "FAILED"):
        return "UNCLASSIFIED"
    if truth == "COMPLIANT":
        return "FP" if status == "FAILED" else "TN"
    return "TP" if status == "FAILED" else "FN"


def run_case(case, Runner, RunnerFilter):
    start = time.monotonic()
    result = {k: case[k] for k in ("case_id", "rule_id", "category", "scenario", "ground_truth", "expected_correct_result", "target_resource", "relative_path")}
    result["records"] = []
    check_errors = []

    class CheckErrorCapture(logging.Handler):
        def emit(self, record):
            if record.levelno >= logging.ERROR:
                check_errors.append(self.format(record))

    capture = CheckErrorCapture(level=logging.ERROR)
    logging.getLogger().addHandler(capture)
    try:
        report = Runner().run(root_folder=str(ROOT / case["relative_path"]),
                              runner_filter=RunnerFilter(checks=[case["rule_id"]], show_progress_bar=False,
                                                         download_external_modules=False, run_image_referencer=False))
        if isinstance(report, list):
            raise RuntimeError("Unexpected multi-framework result")
        raw_path = ROOT / "reports/raw" / case["rule_id"] / case["category"] / (f'case_{case["case_number"]:02d}.json')
        raw_path.parent.mkdir(parents=True, exist_ok=True)
        raw_path.write_text(report.get_json() + "\n")
        result["raw_report"] = str(raw_path.relative_to(ROOT))
        relevant = [r for r in report.get_all_records() if r.check_id == case["rule_id"]]
        result["records"] = [{"check_id": r.check_id, "resource": r.resource,
                              "result": r.check_result["result"].name, "line_range": r.file_line_range,
                              "evaluated_keys": r.check_result.get("evaluated_keys", [])} for r in relevant]
        target = [r for r in relevant if r.resource == case["target_resource"] or r.resource.startswith(case["target_resource"] + "[")]
        statuses = {r.check_result["result"].name for r in target}
        if check_errors:
            # Checkov catches exceptions inside checks and may omit their
            # records. Preserve that evidence instead of calling it UNKNOWN.
            status = "CHECK_ERROR"
            result["check_errors"] = check_errors
        elif report.parsing_errors:
            status = "PARSE_ERROR"
            result["error"] = report.parsing_errors
        elif not target:
            # Checkov's Report omits UNKNOWN. An absent record is not proof of
            # either compliance or noncompliance, even for an FN-targeting case.
            status = "NOT_EVALUATED_OR_UNKNOWN"
        elif len(statuses) != 1:
            status = "CONFLICTING_RESULTS"
        else:
            status = next(iter(statuses))
        result["scanner_result"] = status
    except Exception as exc:
        result["scanner_result"] = "ERROR"
        result["error"] = f"{type(exc).__name__}: {exc}"
    finally:
        logging.getLogger().removeHandler(capture)
    result["observed_classification"] = classify(case["ground_truth"], result["scanner_result"])
    result["matches_policy_expectation"] = result["scanner_result"] == case["expected_correct_result"]
    result["matches_requested_category"] = result["observed_classification"] == case["category"]
    result["elapsed_seconds"] = round(time.monotonic() - start, 3)
    return result


def summarize(results):
    groups = {}
    for r in results:
        groups.setdefault(r["rule_id"], []).append(r)
    return {
        "scanned_cases": len(results),
        "scanner_results": dict(collections.Counter(r["scanner_result"] for r in results)),
        "observed_classifications": dict(collections.Counter(r["observed_classification"] for r in results)),
        "policy_expectation_matches": sum(r["matches_policy_expectation"] for r in results),
        "requested_category_matches": sum(r["matches_requested_category"] for r in results),
        "by_requested_category": {cat: dict(collections.Counter(r["observed_classification"] for r in results if r["category"] == cat)) for cat in ("TP", "TN", "FP", "FN")},
        "by_rule": {rule: {"cases": len(items), "observed_classifications": dict(collections.Counter(r["observed_classification"] for r in items)),
                           "scanner_results": dict(collections.Counter(r["scanner_result"] for r in items))} for rule, items in groups.items()},
    }


def write_summary(payload, destination):
    summary = payload["summary"]
    counts = summary["observed_classifications"]
    lines = ["# Validation results", "",
             f'Checkov {payload["checkov_version"]} was imported directly from `{payload["checkov_source"]}`.',
             f'Run time (UTC): {payload["generated_at_utc"]}.', "",
             f'{summary["scanned_cases"]} isolated cases were scanned. All {payload["structure"]["case_count"]} HCL files passed structural parsing and source-fingerprint checks.', "",
             "| Observed classification | Cases |", "|---|---:|"]
    lines += [f'| {name} | {counts.get(name, 0)} |' for name in ("TP", "TN", "FP", "FN", "UNCLASSIFIED")]
    lines += ["", "FP/FN counts compare definite scanner results with the declared fixture policy oracle. Folder labels are scenario intent, not a promise of actual scanner errors. Unreported/unknown targets remain unclassified. Provider-schema validity and deployed Azure behavior were not tested.", "",
              "## Results by requested category", "", "| Folder | Observed TP | Observed TN | Observed FP | Observed FN | Unclassified |", "|---|---:|---:|---:|---:|---:|"]
    for category, data in summary["by_requested_category"].items():
        lines.append("| " + category + " | " + " | ".join(str(data.get(k, 0)) for k in ("TP", "TN", "FP", "FN", "UNCLASSIFIED")) + " |")
    lines += ["", "## Results by rule", "", "| Rule | Cases | TP | TN | FP | FN | Unclassified |", "|---|---:|---:|---:|---:|---:|---:|"]
    for rule, item in summary["by_rule"].items():
        data = item["observed_classifications"]
        lines.append(f'| {rule} | {item["cases"]} | ' + " | ".join(str(data.get(k, 0)) for k in ("TP", "TN", "FP", "FN", "UNCLASSIFIED")) + " |")
    lines += ["", "## Baseline discrepancies", "", "These TP/TN baseline groups did not match their fixture oracles; rule implementations were not changed.", ""]
    mismatches = collections.defaultdict(list)
    for result in payload["results"]:
        if result["category"] in ("TP", "TN") and not result["matches_policy_expectation"]:
            mismatches[(result["rule_id"], result["category"], result["scanner_result"])].append(result)
    for (rule, category, status), group in mismatches.items():
        case = group[0]
        lines.append(f'- `{rule}`: {len(group)} `{category}` cases returned `{status}`. [Representative case](../{case["relative_path"]}/main.tf).')
    lines += ["", "See [CSV results](validation.csv), [full JSON evidence](validation.json), [structural checks](structure.json), and [Terraform expression verification](oracle_verification.json). Raw Checkov results are under `raw/`.", ""]
    check_failures = [r for r in payload["results"] if r["scanner_result"] == "CHECK_ERROR"]
    if check_failures:
        lines += ["## Scanner check errors", "", "Checkov logged internal check exceptions for these cases. They remain unclassified and do not count as scanner passes or false negatives.", ""]
        for r in check_failures:
            lines.append(f'- `{r["case_id"]}`: {r["check_errors"][0].splitlines()[-1]}. [Fixture](../{r["relative_path"]}/main.tf).')
    destination.write_text("\n".join(lines))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--checkov-root", type=Path, default=DEFAULT_CHECKOV)
    parser.add_argument("--structure-only", action="store_true")
    parser.add_argument("--rule", action="append", default=[])
    parser.add_argument("--strict-oracle", action="store_true")
    args = parser.parse_args()
    checkov_root = args.checkov_root.resolve()
    os.environ.update({"PYTHONDONTWRITEBYTECODE": "1", "BC_SKIP_MAPPING": "TRUE", "CHECKOV_SKIP_PACKAGE_SCAN": "true",
                       "CHECKOV_ENABLE_MODULES_FOREACH_HANDLING": "true", "CHECKOV_ENABLE_MODULES_COUNT_HANDLING": "true",
                       "XDG_CACHE_HOME": str(VALIDATION_HOME / ".cache"), "LOG_LEVEL": "ERROR", "ENABLE_SECRETS_SCAN_ALL_FILES": "false"})
    sys.path.insert(0, str(checkov_root))
    reports = ROOT / "reports"
    reports.mkdir(exist_ok=True)
    selected, cases, structure = preflight(checkov_root)
    (reports / "structure.json").write_text(json.dumps(structure, indent=2) + "\n")
    print("Structure:", json.dumps(structure), flush=True)
    if structure["errors"]:
        return 2
    if args.structure_only:
        return 0
    valid_ids = {r["rule_id"] for r in selected["rules"]}
    if set(args.rule) - valid_ids:
        parser.error("--rule must be among the configured selected IDs")
    from checkov.terraform.runner import Runner
    from checkov.runner_filter import RunnerFilter
    from checkov.version import version
    import checkov
    if Path(checkov.__file__).resolve() != checkov_root / "checkov/__init__.py":
        raise RuntimeError("Validation must import the selected local Checkov source")
    logging.basicConfig(level=logging.ERROR)
    logging.getLogger().setLevel(logging.ERROR)
    chosen = [c for c in cases if not args.rule or c["rule_id"] in args.rule]
    results = []
    for c in chosen:
        results.append(run_case(c, Runner, RunnerFilter))
        if len(results) % 20 == 0:
            recent = results[-20:]
            print(f'{len(results)}/{len(chosen)} {c["rule_id"]}: ' + json.dumps(dict(collections.Counter(r["observed_classification"] for r in recent))), flush=True)
    summary = summarize(results)
    payload = {"generated_at_utc": datetime.now(timezone.utc).isoformat(), "checkov_version": version,
               "checkov_source": str(checkov_root), "checkov_import_path": checkov.__file__,
               "workbook_sha256": sha256(WORKBOOK), "source_hashes": {r["rule_id"]: r["source_sha256"] for r in selected["rules"]},
               "structure": structure, "summary": summary,
               "classification_note": "Observed FP/FN compare a definite scanner result with the declared fixture policy oracle. NOT_EVALUATED_OR_UNKNOWN, skipped, errors, and parsing failures are unclassified. No deployed behavior or provider-schema validation is asserted.",
               "results": results}
    stem = "validation" if not args.rule else "validation_" + "_".join(args.rule)
    (reports / (stem + ".json")).write_text(json.dumps(payload, indent=2) + "\n")
    write_summary(payload, reports / (stem + "_summary.md"))
    columns = ["case_id", "rule_id", "category", "scenario", "ground_truth", "expected_correct_result", "scanner_result", "observed_classification", "matches_policy_expectation", "matches_requested_category", "target_resource", "raw_report"]
    with (reports / (stem + ".csv")).open("w", newline="") as f:
        writer = csv.DictWriter(f, fieldnames=columns, extrasaction="ignore")
        writer.writeheader()
        writer.writerows(results)
    (reports / "runtime-packages.txt").write_text("\n".join(sorted(f'{d.metadata["Name"]}=={d.version}' for d in importlib.metadata.distributions())) + "\n")
    print("Summary:", json.dumps({k: v for k, v in summary.items() if k != "by_rule"}), flush=True)
    execution_errors = any(r["scanner_result"] in ("ERROR", "CHECK_ERROR", "PARSE_ERROR", "CONFLICTING_RESULTS") for r in results)
    oracle_failure = args.strict_oracle and any(not r["matches_policy_expectation"] for r in results)
    return 1 if execution_errors or oracle_failure else 0


if __name__ == "__main__":
    raise SystemExit(main())
