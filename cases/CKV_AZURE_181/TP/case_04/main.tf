# CKV_AZURE_181/TP/case_04
# Intent: TP; policy ground truth: NONCOMPLIANT.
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
}
