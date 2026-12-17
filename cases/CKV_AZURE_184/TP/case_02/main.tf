# CKV_AZURE_184/TP/case_02
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The explicit local_auth_enabled setting is false.
# Values are resolved through named locals.
# See case.json and reports for actual results; category is not an observed result.

locals {
  probe_01 = "synthetic-target"
  probe_02 = "standard"
  probe_03 = true
}

resource "azurerm_app_configuration" "target" {
  name                = local.probe_01
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku                 = local.probe_02
  local_auth_enabled  = local.probe_03
}
