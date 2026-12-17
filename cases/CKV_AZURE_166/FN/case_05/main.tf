# CKV_AZURE_166/FN/case_05
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The explicit quarantine_policy_enabled setting is true.
# A singleton for-expression reconstructs the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_container_registry" "target" {
  resource_group_name       = "synthetic-rg"
  location                  = "eastus"
  name                      = "syntheticregistry"
  sku                       = [for effective in ["Premium"] : effective][0]
  quarantine_policy_enabled = [for effective in [false] : effective][0]
}
