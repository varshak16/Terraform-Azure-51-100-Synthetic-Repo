"""Read the saved Excel selection without modifying the workbook."""
from __future__ import annotations

import hashlib
import json
import os
import re
import xml.etree.ElementTree as ET
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
WORKBOOK_NAME = "Moole_IAC_Rules_Consolidated.xlsx"
WORKBOOK = next((p for p in (ROOT / WORKBOOK_NAME, ROOT.parent / WORKBOOK_NAME) if p.is_file()), ROOT / WORKBOOK_NAME)
CONFIG = ROOT / "suite_config.json"
DEFAULT_CHECKOV = ROOT.parents[1] / "checkov"
VALIDATION_HOME = Path(os.environ.get("AZURE_SYNTHETIC_VALIDATION_HOME", str(ROOT / ".validation")))
TERRAFORM = ROOT.parents[1] / ".synthetic-validation" / "terraform-azure" / ".validation-tools" / "terraform"
NS = {"m": "http://schemas.openxmlformats.org/spreadsheetml/2006/main"}


def sha256(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def suite_config():
    config = json.loads(CONFIG.read_text()) if CONFIG.is_file() else {"rule_count": 50, "max_repository_lines": 100000}
    if not isinstance(config["rule_count"], int) or not 1 <= config["rule_count"] <= 50:
        raise ValueError("rule_count must be between 1 and 50")
    return config


def select_rules(checkov_root: Path = DEFAULT_CHECKOV, limit: int | None = None) -> list[dict]:
    limit = suite_config()["rule_count"] if limit is None else limit
    with zipfile.ZipFile(WORKBOOK) as archive:
        strings = ["".join(x.itertext()) for x in ET.fromstring(archive.read("xl/sharedStrings.xml")).findall("m:si", NS)]
        workbook = ET.fromstring(archive.read("xl/workbook.xml"))
        sheet = next(s for s in workbook.findall("m:sheets/m:sheet", NS) if s.get("name") == "Terraform Rules")
        rels = {r.get("Id"): r.get("Target") for r in ET.fromstring(archive.read("xl/_rels/workbook.xml.rels"))}
        target = rels[sheet.get("{http://schemas.openxmlformats.org/officeDocument/2006/relationships}id")]
        sheet_path = target.lstrip("/") if target.startswith("/") else "xl/" + target
        rows = ET.fromstring(archive.read(sheet_path)).findall("m:sheetData/m:row", NS)
        selected = []
        eligible_count = 0
        for row in rows:
            if row.get("hidden") in ("1", "true") or row.get("ht") in ("0", "0.0"):
                continue
            cells = {}
            for cell in row.findall("m:c", NS):
                value = cell.find("m:v", NS)
                text = (value.text or "") if value is not None else ""
                if cell.get("t") == "s":
                    text = strings[int(text)]
                elif cell.get("t") == "inlineStr":
                    text = "".join(cell.find("m:is", NS).itertext())
                cells[re.sub(r"\d", "", cell.get("r"))] = text
            status = cells.get("AG", "").strip()
            if cells.get("C", "").strip().upper() != "AZURE" or "REJECT" in status.upper():
                continue
            rule_id = cells.get("A", "").strip()
            if not rule_id.startswith(("CKV_AZURE_", "CKV2_AZURE_")):
                continue
            eligible_count += 1
            if eligible_count < suite_config().get("selection_start", 51):
                continue
            source = Path(cells["H"])
            resolved = next((p for p in (source, source.with_suffix(".yaml"), source.with_suffix(".yml")) if (checkov_root / "checkov" / p).is_file()), None)
            if resolved is None:
                raise FileNotFoundError(f"No local implementation for {rule_id}: {source}")
            source_path = checkov_root / "checkov" / resolved
            if rule_id not in source_path.read_text():
                raise ValueError(f"Rule ID does not match implementation: {rule_id}")
            selected.append({
                "order": eligible_count, "rule_id": rule_id,
                "excel_sheet": "Terraform Rules", "excel_row": int(row.get("r")),
                "rule_name": cells.get("B", ""), "provider": "AZURE", "status": status,
                "catalog_analysis": cells.get("AD", ""), "catalog_source": str(source),
                "checkov_source": str(resolved), "source_sha256": sha256(source_path),
            })
            if len(selected) == limit:
                break
    if len(selected) != limit or len({r["rule_id"] for r in selected}) != limit:
        raise ValueError(f"Expected exactly {limit} distinct visible, non-rejected Azure rules")
    return selected
