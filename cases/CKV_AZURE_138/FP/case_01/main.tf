# CKV_AZURE_138/FP/case_01
# Intent: FP; policy ground truth: COMPLIANT.
# The explicit anonymous_pull_enabled setting is false.
# A later object overrides an earlier value through merge().
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_container_registry" "target" {
  resource_group_name    = "synthetic-rg"
  location               = "eastus"
  name                   = "syntheticregistry"
  sku                    = merge({ effective = null }, { effective = "Premium" }).effective
  anonymous_pull_enabled = merge({ effective = true }, { effective = false }).effective
}
