# CKV_AZURE_176/FN/case_05
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The resource declares a managed identity for the fixture's required identity-based integration.
# A singleton for-expression reconstructs the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_web_pubsub" "target" {
  name                = [for effective in ["synthetic-target"] : effective][0]
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku                 = "Standard_S1"
  capacity            = 1
}
