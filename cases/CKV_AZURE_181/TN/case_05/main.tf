# CKV_AZURE_181/TN/case_05
# Intent: TN; policy ground truth: COMPLIANT.
# The resource declares a managed identity for the fixture's required identity-based integration.
# A known conditional selects the effective control value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_kusto_cluster" "target" {
  name                = length(["selected"]) == 1 ? "synthetic-target" : "unselected"
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku {
    name     = length(["selected"]) == 1 ? "Standard_D13_v2" : "unselected"
    capacity = 2
  }
  identity {
    type = length(["selected"]) == 1 ? "SystemAssigned" : "unselected"
  }
}
