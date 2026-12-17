# CKV_AZURE_134/FP/case_05
# Intent: FP; policy ground truth: COMPLIANT.
# The explicit public_network_access_enabled setting is false.
# A singleton for-expression reconstructs the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_cognitive_account" "target" {
  name                          = [for effective in ["synthetic-target"] : effective][0]
  resource_group_name           = "synthetic-rg"
  location                      = "eastus"
  kind                          = "CognitiveServices"
  sku_name                      = "S0"
  public_network_access_enabled = [for effective in [false] : effective][0]
}
