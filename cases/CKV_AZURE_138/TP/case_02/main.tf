# CKV_AZURE_138/TP/case_02
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The explicit anonymous_pull_enabled setting is false.
# Values are resolved through named locals.
# See case.json and reports for actual results; category is not an observed result.

locals {
  probe_01 = "Premium"
  probe_02 = true
}

resource "azurerm_container_registry" "target" {
  resource_group_name    = "synthetic-rg"
  location               = "eastus"
  name                   = "syntheticregistry"
  sku                    = local.probe_01
  anonymous_pull_enabled = local.probe_02
}
