# CKV_AZURE_188/FN/case_04
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The App Configuration store uses Standard under the adopted availability recommendation.
# jsonencode()/jsondecode() preserve the control value and its type.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_app_configuration" "target" {
  name                = jsondecode(jsonencode("synthetic-target"))
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku                 = jsondecode(jsonencode("free"))
}
