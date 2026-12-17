# CKV_AZURE_188/TP/case_02
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The App Configuration store uses Standard under the adopted availability recommendation.
# Values are resolved through named locals.
# See case.json and reports for actual results; category is not an observed result.

locals {
  probe_01 = "synthetic-target"
  probe_02 = "free"
}

resource "azurerm_app_configuration" "target" {
  name                = local.probe_01
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku                 = local.probe_02
}
