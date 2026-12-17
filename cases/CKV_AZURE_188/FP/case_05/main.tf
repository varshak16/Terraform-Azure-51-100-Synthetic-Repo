# CKV_AZURE_188/FP/case_05
# Intent: FP; policy ground truth: COMPLIANT.
# The App Configuration store uses Standard under the adopted availability recommendation.
# A singleton for-expression reconstructs the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_app_configuration" "target" {
  name                = [for effective in ["synthetic-target"] : effective][0]
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku                 = [for effective in ["standard"] : effective][0]
}
