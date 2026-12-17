# CKV_AZURE_187/FN/case_05
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The explicit purge_protection_enabled setting is true.
# A singleton for-expression reconstructs the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_app_configuration" "target" {
  name                     = [for effective in ["synthetic-target"] : effective][0]
  resource_group_name      = "synthetic-rg"
  location                 = "eastus"
  sku                      = [for effective in ["standard"] : effective][0]
  purge_protection_enabled = [for effective in [false] : effective][0]
}
