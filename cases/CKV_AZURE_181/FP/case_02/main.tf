# CKV_AZURE_181/FP/case_02
# Intent: FP; policy ground truth: COMPLIANT.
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
  identity {
    type = coalesce(null, "SystemAssigned")
  }
}
