# CKV_AZURE_181/TN/case_04
# Intent: TN; policy ground truth: COMPLIANT.
# The resource declares a managed identity for the fixture's required identity-based integration.
# A map lookup selects the effective control value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_kusto_cluster" "target" {
  name                = lookup({ effective = "synthetic-target" }, "effective", "unselected")
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku {
    name     = lookup({ effective = "Standard_D13_v2" }, "effective", "unselected")
    capacity = 2
  }
  identity {
    type = lookup({ effective = "SystemAssigned" }, "effective", "unselected")
  }
}
