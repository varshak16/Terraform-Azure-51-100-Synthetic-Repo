# CKV_AZURE_174/TP/case_01
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The explicit public_network_access_enabled setting is false.
# Direct literal declarations establish the baseline.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_api_management" "target" {
  name                          = "synthetic-target"
  resource_group_name           = "synthetic-rg"
  location                      = "eastus"
  publisher_name                = "Synthetic"
  publisher_email               = "owner@example.invalid"
  sku_name                      = "Developer_1"
  public_network_access_enabled = true
}
