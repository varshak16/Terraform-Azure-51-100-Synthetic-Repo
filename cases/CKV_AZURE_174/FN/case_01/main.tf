# CKV_AZURE_174/FN/case_01
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The explicit public_network_access_enabled setting is false.
# A later object overrides an earlier value through merge().
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_api_management" "target" {
  name                          = merge({ effective = null }, { effective = "synthetic-target" }).effective
  resource_group_name           = "synthetic-rg"
  location                      = "eastus"
  publisher_name                = "Synthetic"
  publisher_email               = "owner@example.invalid"
  sku_name                      = "Developer_1"
  public_network_access_enabled = merge({ effective = false }, { effective = true }).effective
}
