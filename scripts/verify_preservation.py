"""Compare original input fingerprints; write evidence only in this repository."""
import hashlib
import json
from pathlib import Path

from catalog import ROOT, sha256


def verify():
    before = json.loads((ROOT / "manifests/protected_inputs_before.json").read_text())
    results = {}
    for name, baseline in before.items():
        if name == "workbook":
            path = Path(baseline["path"])
            after = sha256(path)
            results[name] = {"path": str(path), "unchanged": after == baseline["sha256"],
                             "before_sha256": baseline["sha256"], "after_sha256": after}
            continue
        directory = Path(baseline["root"])
        actual = {}
        for path in sorted(directory.rglob("*")):
            relative = path.relative_to(directory)
            if any(part in (".git", "__pycache__", ".DS_Store") for part in relative.parts):
                continue
            if path.is_file():
                actual[str(relative)] = sha256(path)
        expected = baseline["files"]
        added = sorted(set(actual) - set(expected))
        removed = sorted(set(expected) - set(actual))
        changed = sorted(p for p in set(expected) & set(actual) if expected[p] != actual[p])
        tree_hash = hashlib.sha256(json.dumps(actual, sort_keys=True).encode()).hexdigest()
        results[name] = {"root": str(directory), "files_verified": len(expected),
                         "unchanged": not (added or removed or changed), "added": added,
                         "removed": removed, "changed": changed, "tree_sha256": tree_hash}
    report = {"status": "PASSED" if all(r["unchanged"] for r in results.values()) else "FAILED",
              "scope": "Workbook bytes, all Checkov package source files, and existing synthetic repository files; Git metadata, Python bytecode caches, and Finder metadata excluded.",
              "inputs": results}
    (ROOT / "reports/preservation.json").write_text(json.dumps(report, indent=2) + "\n")
    print(json.dumps(report, indent=2))
    return 0 if report["status"] == "PASSED" else 1


if __name__ == "__main__":
    raise SystemExit(verify())
