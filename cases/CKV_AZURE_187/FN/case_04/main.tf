# CKV_AZURE_187/FN/case_04
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The explicit purge_protection_enabled setting is true.
# jsonencode()/jsondecode() preserve the control value and its type.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_app_configuration" "target" {
  name                     = jsondecode(jsonencode("synthetic-target"))
  resource_group_name      = "synthetic-rg"
  location                 = "eastus"
  sku                      = jsondecode(jsonencode("standard"))
  purge_protection_enabled = jsondecode(jsonencode(false))
}
