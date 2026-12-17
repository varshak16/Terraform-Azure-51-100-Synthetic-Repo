# CKV_AZURE_174/FN/case_05
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The explicit public_network_access_enabled setting is false.
# A singleton for-expression reconstructs the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_api_management" "target" {
  name                          = [for effective in ["synthetic-target"] : effective][0]
  resource_group_name           = "synthetic-rg"
  location                      = "eastus"
  publisher_name                = "Synthetic"
  publisher_email               = "owner@example.invalid"
  sku_name                      = "Developer_1"
  public_network_access_enabled = [for effective in [true] : effective][0]
}
