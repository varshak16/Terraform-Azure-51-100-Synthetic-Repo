# CKV_AZURE_134/TN/case_05
# Intent: TN; policy ground truth: COMPLIANT.
# The explicit public_network_access_enabled setting is false.
# A known conditional selects the effective control value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_cognitive_account" "target" {
  name                          = length(["selected"]) == 1 ? "synthetic-target" : "unselected"
  resource_group_name           = "synthetic-rg"
  location                      = "eastus"
  kind                          = "CognitiveServices"
  sku_name                      = "S0"
  public_network_access_enabled = length(["selected"]) == 1 ? false : true
}
