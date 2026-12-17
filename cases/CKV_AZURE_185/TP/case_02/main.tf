# CKV_AZURE_185/TP/case_02
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The App Configuration store explicitly disables public network access.
# Values are resolved through named locals.
# See case.json and reports for actual results; category is not an observed result.

locals {
  probe_01 = "synthetic-target"
  probe_02 = "standard"
  probe_03 = "Enabled"
}

resource "azurerm_app_configuration" "target" {
  name                  = local.probe_01
  resource_group_name   = "synthetic-rg"
  location              = "eastus"
  sku                   = local.probe_02
  public_network_access = local.probe_03
}
