# CKV_AZURE_167/FN/case_01
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The Premium registry has enabled retention of untagged manifests.
# A later object overrides an earlier value through merge().
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_container_registry" "target" {
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  name                = "syntheticregistry"
  sku                 = merge({ effective = null }, { effective = "Premium" }).effective
  retention_policy {
    enabled = merge({ effective = true }, { effective = false }).effective
    days    = merge({ effective = null }, { effective = 7 }).effective
  }
}
