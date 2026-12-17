# CKV_AZURE_181/FP/case_03
# Intent: FP; policy ground truth: COMPLIANT.
# The resource declares a managed identity for the fixture's required identity-based integration.
# try() falls back after indexing an empty tuple.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_kusto_cluster" "target" {
  name                = try([][0], "synthetic-target")
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku {
    name     = try([][0], "Standard_D13_v2")
    capacity = 2
  }
  identity {
    type = try([][0], "SystemAssigned")
  }
}
