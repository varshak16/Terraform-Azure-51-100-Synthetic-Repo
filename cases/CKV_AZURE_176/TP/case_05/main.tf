# CKV_AZURE_176/TP/case_05
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The resource declares a managed identity for the fixture's required identity-based integration.
# A known conditional selects the effective control value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_web_pubsub" "target" {
  name                = length(["selected"]) == 1 ? "synthetic-target" : "unselected"
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku                 = "Standard_S1"
  capacity            = 1
}
