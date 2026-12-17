# CKV_AZURE_166/FP/case_01
# Intent: FP; policy ground truth: COMPLIANT.
# The explicit quarantine_policy_enabled setting is true.
# A later object overrides an earlier value through merge().
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_container_registry" "target" {
  resource_group_name       = "synthetic-rg"
  location                  = "eastus"
  name                      = "syntheticregistry"
  sku                       = merge({ effective = null }, { effective = "Premium" }).effective
  quarantine_policy_enabled = merge({ effective = false }, { effective = true }).effective
}
