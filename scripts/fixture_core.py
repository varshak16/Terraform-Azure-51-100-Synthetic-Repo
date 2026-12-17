"""Generate the configured rule count x 20 isolated Azure HCL scanner fixtures.

Folder categories describe test intent, never an asserted observed scanner result.
The policy oracle is the Excel objective and the explicit effective configuration.
"""
from __future__ import annotations

import argparse
import csv
import hashlib
import json
import os
import subprocess
from dataclasses import dataclass
from pathlib import Path

from catalog import DEFAULT_CHECKOV, ROOT, WORKBOOK, TERRAFORM, select_rules, sha256


@dataclass
class Expr:
    text: str


@dataclass
class Probe:
    value: object


@dataclass
class Blocks:
    items: list[dict]


def block(**attributes):
    return Blocks([attributes])


SUB = "00000000-0000-0000-0000-000000000000"
TENANT = "11111111-1111-1111-1111-111111111111"
BASE = f"/subscriptions/{SUB}/resourceGroups/synthetic-rg/providers/"
SUBNET = BASE + "Microsoft.Network/virtualNetworks/fixture/subnets/workload"
SERVER = BASE + "Microsoft.Sql/servers/fixture"
STORAGE = BASE + "Microsoft.Storage/storageAccounts/syntheticfixture"
KV = BASE + "Microsoft.KeyVault/vaults/synthetic-fixture"
POOL = BASE + "Microsoft.Synapse/workspaces/fixture/sqlPools/fixture"
WORKSPACE = BASE + "Microsoft.Synapse/workspaces/fixture"


class Scenario:
    def __init__(self, objective: str):
        self.objective = objective
        self.resources = []
        self.target = ""
        self.notes = []
        self.references = []

    def add(self, resource_kind: str, label: str = "target", **attrs):
        if "name" not in attrs:
            attrs = {"name": Probe("synthetic-" + label.replace("_", "-")), **attrs}
        self.resources.append((resource_kind, label, attrs))
        if label == "target":
            self.target = f"{resource_kind}.{label}"
        return Expr(f"{resource_kind}.{label}.id")


def location():
    return {"resource_group_name": "synthetic-rg", "location": "eastus"}


def sql_server(s, label="server", legacy=False):
    kind = "azurerm_sql_server" if legacy else "azurerm_mssql_server"
    return s.add(kind, label, **location(), version="12.0", administrator_login="syntheticadmin", administrator_login_password=Expr("var.fixture_password"))


def storage(s, label="target", **extra):
    return s.add("azurerm_storage_account", label, name=Probe("syntheticfixture"), **location(), account_tier="Standard", account_replication_type="LRS", **extra)


def keyvault(s, label="target", **extra):
    return s.add("azurerm_key_vault", label, **location(), tenant_id=TENANT, sku_name="standard", **extra)


VARIANTS = [
    ("literal", "Direct literal declarations establish the baseline."),
    ("local", "Values are resolved through named locals."),
    ("variable_default", "Typed input variables supply explicit defaults."),
    ("map_lookup", "A map lookup selects the effective control value."),
    ("conditional", "A known conditional selects the effective control value."),
    ("merged_object", "A later object overrides an earlier value through merge()."),
    ("coalesce_or_concat", "A null scalar fallback or list concatenation preserves the effective value."),
    ("try_fallback", "try() falls back after indexing an empty tuple."),
    ("json_roundtrip", "jsonencode()/jsondecode() preserve the control value and its type."),
    ("for_expression", "A singleton for-expression reconstructs the effective value."),
]


def literal(value):
    if isinstance(value, Expr):
        return value.text
    if isinstance(value, dict):
        return "{ " + ", ".join(json.dumps(k) + " = " + literal(v) for k, v in value.items()) + " }"
    if isinstance(value, list):
        return "[" + ", ".join(literal(v) for v in value) + "]"
    return json.dumps(value)


class Renderer:
    def __init__(self, variant):
        self.variant = variant
        self.locals = {}
        self.variables = {}
        self.probes = []

    def value(self, value, path):
        if isinstance(value, Probe):
            real = value.value
            name = f"probe_{len(self.probes) + 1:02d}"
            self.probes.append({"attribute": path, "effective_value": real})
            encoded = literal(real)
            if self.variant == 0:
                return encoded
            if self.variant == 1:
                self.locals[name] = real
                return "local." + name
            if self.variant == 2:
                self.variables[name] = real
                return "var." + name
            if self.variant == 3:
                alternate = literal(not real) if isinstance(real, bool) else literal([] if isinstance(real, list) and real else ["unselected"]) if isinstance(real, list) else literal(999 if isinstance(real, (int, float)) else "unselected")
                return f'lookup({{ effective = {encoded} }}, "effective", {alternate})'
            if self.variant == 4:
                alternate = literal(not real) if isinstance(real, bool) else literal([] if isinstance(real, list) and real else ["unselected"]) if isinstance(real, list) else literal(999 if isinstance(real, (int, float)) else "unselected")
                return f'length(["selected"]) == 1 ? {encoded} : {alternate}'
            if self.variant == 5:
                earlier = literal(not real) if isinstance(real, bool) else "null"
                return f'merge({{ effective = {earlier} }}, {{ effective = {encoded} }}).effective'
            if self.variant == 6:
                return f'concat([], {encoded})' if isinstance(real, list) else (f'coalesce(null, {encoded})' if real != "" else 'join("", [])')
            if self.variant == 7:
                return f'try([][0], {encoded})'
            if self.variant == 8:
                return f'jsondecode(jsonencode({encoded}))'
            if self.variant == 9:
                return f'[for effective in [{encoded}] : effective][0]'
        if isinstance(value, dict):
            return "{ " + ", ".join(json.dumps(k) + " = " + self.value(v, path + "." + k) for k, v in value.items()) + " }"
        if isinstance(value, list):
            return "[" + ", ".join(self.value(v, path + "[]") for v in value) + "]"
        return literal(value)

    def attrs(self, attrs, path, indent=2):
        lines = []
        for key, value in attrs.items():
            if value is None:
                continue
            if isinstance(value, Blocks):
                for index, item in enumerate(value.items):
                    lines += [" " * indent + key + " {", self.attrs(item, f"{path}.{key}[{index}]", indent + 2), " " * indent + "}"]
            else:
                lines.append(" " * indent + key + " = " + self.value(value, path + "." + key))
        return "\n".join(lines)

    def render(self, scenario):
        bodies = []
        for kind, label, attrs in scenario.resources:
            bodies.append(f'resource "{kind}" "{label}" {{\n{self.attrs(attrs, kind + "." + label)}\n}}')
        prefix = []
        # No live credentials. These values are unassigned input contracts,
        # unrelated to the selected control; scans do not contact Azure.
        combined = "\n".join(bodies)
        for name in ("fixture_password", "fixture_storage_key", "fixture_ssh_public_key"):
            if "var." + name in combined:
                prefix.append(f'variable "{name}" {{\n  type = string\n  sensitive = true\n  description = "Unassigned synthetic fixture input; no cloud deployment is performed."\n}}')
        for name, value in self.variables.items():
            typ = "bool" if isinstance(value, bool) else "number" if isinstance(value, (int, float)) else "list(string)" if isinstance(value, list) else "string"
            prefix.append(f'variable "{name}" {{\n  type = {typ}\n  default = {literal(value)}\n}}')
        if self.locals:
            prefix.append("locals {\n" + "\n".join("  " + k + " = " + literal(v) for k, v in self.locals.items()) + "\n}")
        return "\n\n".join(prefix + bodies) + "\n"

