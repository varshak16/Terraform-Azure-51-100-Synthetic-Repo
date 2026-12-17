"""Generate 1,000 isolated fixtures for eligible Azure rules 51 through 100."""
from fixture_core import *
from rule_models import model

def generate(checkov_root: Path):
    rules = select_rules(checkov_root)
    (ROOT / "manifests").mkdir(exist_ok=True)
    manifest = []
    for rule in rules:
        rule_id = rule["rule_id"]
        for category in ("TP", "TN", "FP", "FN"):
            compliant = category in ("TN", "FP")
            for number in range(1, 6):
                variant = number - 1 + (5 if category in ("FP", "FN") else 0)
                scenario = model(rule_id, compliant, number, category)
                renderer = Renderer(variant)
                hcl = renderer.render(scenario)
                case_id = f"{rule_id}/{category}/case_{number:02d}"
                path = ROOT / "cases" / case_id
                path.mkdir(parents=True, exist_ok=True)
                truth = "COMPLIANT" if compliant else "NONCOMPLIANT"
                header = f"# {case_id}\n# Intent: {category}; policy ground truth: {truth}.\n# {scenario.objective}\n# {VARIANTS[variant][1]}\n# See case.json and reports for actual results; category is not an observed result.\n\n"
                content = header + hcl
                (path / "main.tf").write_text(content)
                record = {
                    "case_id": case_id, "rule_id": rule_id, "category": category, "case_number": number,
                    "scenario": VARIANTS[variant][0], "scenario_description": VARIANTS[variant][1],
                    "objective": scenario.objective, "ground_truth": truth,
                    "expected_correct_result": "PASSED" if compliant else "FAILED",
                    "intended_scanner_result": "FAILED" if category in ("TP", "FP") else "PASSED",
                    "classification_status": "UNVERIFIED", "target_resource": scenario.target,
                    "relative_path": str(path.relative_to(ROOT)), "hcl_sha256": hashlib.sha256(content.encode()).hexdigest(),
                    "semantic_inputs": renderer.probes, "excel_row": rule["excel_row"], "catalog_status": rule["status"],
                    "notes": scenario.notes, "schema_references": scenario.references,
                    "scope": "Static HCL scanner fixture; provider-schema validation and deployment are not asserted.",
                }
                (path / "case.json").write_text(json.dumps(record, indent=2) + "\n")
                manifest.append(record)
    terraform = TERRAFORM
    if terraform.is_file():
        subprocess.run([str(terraform), "fmt", "-recursive", str(ROOT / "cases")],
                       check=True, capture_output=True, env=dict(os.environ, CHECKPOINT_DISABLE="1"))
        for record in manifest:
            path = ROOT / record["relative_path"]
            record["hcl_sha256"] = sha256(path / "main.tf")
            (path / "case.json").write_text(json.dumps(record, indent=2) + "\n")
    (ROOT / "manifests" / "selected_rules.json").write_text(json.dumps({
        "workbook": WORKBOOK.name, "workbook_sha256": sha256(WORKBOOK), "checkov_source": str(checkov_root),
        "selection": "Positions 51–100 after filtering saved-visible AZURE rows in Terraform Rules and excluding statuses containing REJECT; original row order.",
        "rules": rules}, indent=2) + "\n")
    (ROOT / "manifests" / "cases.json").write_text(json.dumps(manifest, indent=2) + "\n")
    with (ROOT / "manifests" / "cases.csv").open("w", newline="") as f:
        columns = ["case_id", "rule_id", "category", "scenario", "ground_truth", "expected_correct_result", "intended_scanner_result", "target_resource", "excel_row", "relative_path", "objective"]
        writer = csv.DictWriter(f, fieldnames=columns, extrasaction="ignore")
        writer.writeheader()
        writer.writerows(manifest)
    with (ROOT / "manifests" / "selected_rules.csv").open("w", newline="") as f:
        columns = ["order", "rule_id", "excel_row", "rule_name", "status", "checkov_source"]
        writer = csv.DictWriter(f, fieldnames=columns, extrasaction="ignore")
        writer.writeheader()
        writer.writerows(rules)
    print(f"Generated {len(manifest)} isolated cases for {len(rules)} rules in {ROOT / 'cases'}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--checkov-root", type=Path, default=DEFAULT_CHECKOV)
    args = parser.parse_args()
    generate(args.checkov_root.resolve())
