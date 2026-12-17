# CKV_AZURE_188/TN/case_02
# Intent: TN; policy ground truth: COMPLIANT.
# The App Configuration store uses Standard under the adopted availability recommendation.
# Values are resolved through named locals.
# See case.json and reports for actual results; category is not an observed result.

locals {
  probe_01 = "synthetic-target"
  probe_02 = "standard"
}

resource "azurerm_app_configuration" "target" {
  name                = local.probe_01
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku                 = local.probe_02
}
