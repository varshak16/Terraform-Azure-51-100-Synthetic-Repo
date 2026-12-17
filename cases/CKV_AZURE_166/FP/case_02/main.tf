# CKV_AZURE_166/FP/case_02
# Intent: FP; policy ground truth: COMPLIANT.
# The explicit quarantine_policy_enabled setting is true.
# A null scalar fallback or list concatenation preserves the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_container_registry" "target" {
  resource_group_name       = "synthetic-rg"
  location                  = "eastus"
  name                      = "syntheticregistry"
  sku                       = coalesce(null, "Premium")
  quarantine_policy_enabled = coalesce(null, true)
}
