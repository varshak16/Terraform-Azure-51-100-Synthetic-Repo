# CKV_AZURE_187/FP/case_05
# Intent: FP; policy ground truth: COMPLIANT.
# The explicit purge_protection_enabled setting is true.
# A singleton for-expression reconstructs the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_app_configuration" "target" {
  name                     = [for effective in ["synthetic-target"] : effective][0]
  resource_group_name      = "synthetic-rg"
  location                 = "eastus"
  sku                      = [for effective in ["standard"] : effective][0]
  purge_protection_enabled = [for effective in [true] : effective][0]
}
