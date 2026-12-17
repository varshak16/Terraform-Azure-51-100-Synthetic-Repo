# CKV_AZURE_174/FN/case_04
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The explicit public_network_access_enabled setting is false.
# jsonencode()/jsondecode() preserve the control value and its type.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_api_management" "target" {
  name                          = jsondecode(jsonencode("synthetic-target"))
  resource_group_name           = "synthetic-rg"
  location                      = "eastus"
  publisher_name                = "Synthetic"
  publisher_email               = "owner@example.invalid"
  sku_name                      = "Developer_1"
  public_network_access_enabled = jsondecode(jsonencode(true))
}
