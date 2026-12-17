# CKV_AZURE_187/TN/case_02
# Intent: TN; policy ground truth: COMPLIANT.
# The explicit purge_protection_enabled setting is true.
# Values are resolved through named locals.
# See case.json and reports for actual results; category is not an observed result.

locals {
  probe_01 = "synthetic-target"
  probe_02 = "standard"
  probe_03 = true
}

resource "azurerm_app_configuration" "target" {
  name                     = local.probe_01
  resource_group_name      = "synthetic-rg"
  location                 = "eastus"
  sku                      = local.probe_02
  purge_protection_enabled = local.probe_03
}
