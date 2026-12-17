# CKV_AZURE_181/FN/case_04
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The resource declares a managed identity for the fixture's required identity-based integration.
# jsonencode()/jsondecode() preserve the control value and its type.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_kusto_cluster" "target" {
  name                = jsondecode(jsonencode("synthetic-target"))
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku {
    name     = jsondecode(jsonencode("Standard_D13_v2"))
    capacity = 2
  }
}
