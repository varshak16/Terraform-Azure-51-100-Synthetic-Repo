# CKV_AZURE_187/TP/case_02
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The explicit purge_protection_enabled setting is true.
# Values are resolved through named locals.
# See case.json and reports for actual results; category is not an observed result.

locals {
  probe_01 = "synthetic-target"
  probe_02 = "standard"
  probe_03 = false
}

resource "azurerm_app_configuration" "target" {
  name                     = local.probe_01
  resource_group_name      = "synthetic-rg"
  location                 = "eastus"
  sku                      = local.probe_02
  purge_protection_enabled = local.probe_03
}
