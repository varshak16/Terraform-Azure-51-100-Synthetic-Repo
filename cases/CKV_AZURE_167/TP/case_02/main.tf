# CKV_AZURE_167/TP/case_02
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The Premium registry has enabled retention of untagged manifests.
# Values are resolved through named locals.
# See case.json and reports for actual results; category is not an observed result.

locals {
  probe_01 = "Premium"
  probe_02 = false
  probe_03 = 14
}

resource "azurerm_container_registry" "target" {
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  name                = "syntheticregistry"
  sku                 = local.probe_01
  retention_policy {
    enabled = local.probe_02
    days    = local.probe_03
  }
}
