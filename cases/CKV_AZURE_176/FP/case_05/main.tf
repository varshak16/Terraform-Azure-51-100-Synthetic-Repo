# CKV_AZURE_176/FP/case_05
# Intent: FP; policy ground truth: COMPLIANT.
# The resource declares a managed identity for the fixture's required identity-based integration.
# A singleton for-expression reconstructs the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_web_pubsub" "target" {
  name                = [for effective in ["synthetic-target"] : effective][0]
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku                 = "Standard_S1"
  capacity            = 1
  identity {
    type = [for effective in ["SystemAssigned"] : effective][0]
  }
}
