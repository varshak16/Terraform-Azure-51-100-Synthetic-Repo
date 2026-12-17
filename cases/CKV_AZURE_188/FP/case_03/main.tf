# CKV_AZURE_188/FP/case_03
# Intent: FP; policy ground truth: COMPLIANT.
# The App Configuration store uses Standard under the adopted availability recommendation.
# try() falls back after indexing an empty tuple.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_app_configuration" "target" {
  name                = try([][0], "synthetic-target")
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku                 = try([][0], "standard")
}
