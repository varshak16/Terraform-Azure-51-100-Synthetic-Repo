# CKV_AZURE_181/FN/case_02
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The resource declares a managed identity for the fixture's required identity-based integration.
# A null scalar fallback or list concatenation preserves the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_kusto_cluster" "target" {
  name                = coalesce(null, "synthetic-target")
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku {
    name     = coalesce(null, "Standard_D13_v2")
    capacity = 2
  }
}
