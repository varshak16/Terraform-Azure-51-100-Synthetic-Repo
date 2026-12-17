# CKV_AZURE_188/FP/case_01
# Intent: FP; policy ground truth: COMPLIANT.
# The App Configuration store uses Standard under the adopted availability recommendation.
# A later object overrides an earlier value through merge().
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_app_configuration" "target" {
  name                = merge({ effective = null }, { effective = "synthetic-target" }).effective
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku                 = merge({ effective = null }, { effective = "standard" }).effective
}
