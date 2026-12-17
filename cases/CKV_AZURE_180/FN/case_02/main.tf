# CKV_AZURE_180/FN/case_02
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The Kusto cluster uses a production SKU with an SLA.
# A null scalar fallback or list concatenation preserves the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_kusto_cluster" "target" {
  name                = coalesce(null, "synthetic-target")
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku {
    name     = coalesce(null, "Dev(No SLA)_Standard_E2a_v4")
    capacity = 1
  }
}
