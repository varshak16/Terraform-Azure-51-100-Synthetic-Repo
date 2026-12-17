# CKV_AZURE_166/TP/case_02
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The explicit quarantine_policy_enabled setting is true.
# Values are resolved through named locals.
# See case.json and reports for actual results; category is not an observed result.

locals {
  probe_01 = "Premium"
  probe_02 = false
}

resource "azurerm_container_registry" "target" {
  resource_group_name       = "synthetic-rg"
  location                  = "eastus"
  name                      = "syntheticregistry"
  sku                       = local.probe_01
  quarantine_policy_enabled = local.probe_02
}
