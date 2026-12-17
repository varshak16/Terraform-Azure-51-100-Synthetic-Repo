"""Verify all probe values with Terraform's own evaluator, with no provider or Azure calls.

This constructs a provider-free module from the same expressions found in the
actual fixture files, using isolated names, then compares Terraform console
results to the case metadata. It does not validate AzureRM resource schemas.
"""
import argparse
import json
import os
import subprocess
from pathlib import Path

import hcl2

from catalog import ROOT, VALIDATION_HOME, TERRAFORM
from generate_cases import Probe, Renderer, model, literal


def semantic_tree(value):
    if isinstance(value, dict):
        return {k: semantic_tree(v) for k, v in value.items() if k not in ("__start_line__", "__end_line__")}
    if isinstance(value, list):
        return [semantic_tree(v) for v in value]
    return value


def verify(terraform):
    cases = json.loads((ROOT / "manifests/cases.json").read_text())
    variables = []
    local_values = []
    result_lines = []
    expected = {}
    total_probes = 0
    for index, case in enumerate(cases):
        variant = case["case_number"] - 1 + (5 if case["category"] in ("FP", "FN") else 0)
        scenario = model(case["rule_id"], case["ground_truth"] == "COMPLIANT", case["case_number"], case["category"])
        renderer = Renderer(variant)
        expressions = []
        oracle_values = []
        original_value = renderer.value

        def capture(value, path):
            rendered = original_value(value, path)
            if isinstance(value, Probe):
                expressions.append(rendered)
                oracle_values.append(value.value)
            return rendered

        renderer.value = capture
        regenerated = renderer.render(scenario)
        actual = (ROOT / case["relative_path"] / "main.tf").read_text()
        if semantic_tree(hcl2.loads(regenerated)) != semantic_tree(hcl2.loads(actual)):
            raise ValueError("Fixture differs from oracle model: " + case["case_id"])
        if oracle_values != [p["effective_value"] for p in case["semantic_inputs"]]:
            raise ValueError("Metadata oracle differs from model: " + case["case_id"])
        prefix = f"case_{index:04d}_"
        for name, value in renderer.variables.items():
            typ = "bool" if isinstance(value, bool) else "number" if isinstance(value, (int, float)) else "list(string)" if isinstance(value, list) else "string"
            variables.append(f'variable "{prefix}{name}" {{\n  type = {typ}\n  default = {literal(value)}\n}}')
        for name, value in renderer.locals.items():
            local_values.append(f"  {prefix}{name} = {literal(value)}")
        isolated = [e.replace("var.probe_", "var." + prefix + "probe_").replace("local.probe_", "local." + prefix + "probe_") for e in expressions]
        result_lines.append("    " + json.dumps(case["case_id"]) + " = [" + ", ".join(isolated) + "]")
        expected[case["case_id"]] = oracle_values
        total_probes += len(oracle_values)
    work = VALIDATION_HOME / "oracle"
    work.mkdir(parents=True, exist_ok=True)
    content = "\n\n".join(variables) + "\n\nlocals {\n" + "\n".join(local_values) + "\n  oracle_results = {\n" + "\n".join(result_lines) + "\n  }\n}\n"
    (work / "main.tf").write_text(content)
    env = dict(os.environ, CHECKPOINT_DISABLE="1", TF_IN_AUTOMATION="1", TF_INPUT="0")
    proc = subprocess.run([str(terraform), "console", "-no-color"], input="jsonencode(local.oracle_results)\n", text=True,
                          cwd=work, env=env, capture_output=True, timeout=90)
    if proc.returncode:
        raise RuntimeError(proc.stderr)
    actual = json.loads(json.loads(proc.stdout.strip()))
    errors = [case_id for case_id, values in expected.items() if actual.get(case_id) != values]
    version = subprocess.run([str(terraform), "version", "-json"], env=env, capture_output=True, text=True, check=True)
    report = {"status": "PASSED" if not errors else "FAILED", "terraform_version": json.loads(version.stdout)["terraform_version"],
              "cases_verified": len(cases), "effective_values_verified": total_probes, "mismatches": errors,
              "method": "Terraform console evaluates exact fixture expression semantics in a provider-free module; every parsed fixture is compared with the captured model first.",
              "provider_schema_validated": False, "azure_resources_deployed": False}
    (ROOT / "reports/oracle_verification.json").write_text(json.dumps(report, indent=2) + "\n")
    print(json.dumps(report, indent=2))
    return 1 if errors else 0


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--terraform-bin", type=Path, default=TERRAFORM)
    args = parser.parse_args()
    raise SystemExit(verify(args.terraform_bin.resolve()))
