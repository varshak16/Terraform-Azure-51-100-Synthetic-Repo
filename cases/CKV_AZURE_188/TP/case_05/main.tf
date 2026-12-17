# CKV_AZURE_188/TP/case_05
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The App Configuration store uses Standard under the adopted availability recommendation.
# A known conditional selects the effective control value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_app_configuration" "target" {
  name                = length(["selected"]) == 1 ? "synthetic-target" : "unselected"
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku                 = length(["selected"]) == 1 ? "free" : "unselected"
}
