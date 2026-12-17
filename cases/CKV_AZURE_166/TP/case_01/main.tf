# CKV_AZURE_166/TP/case_01
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The explicit quarantine_policy_enabled setting is true.
# Direct literal declarations establish the baseline.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_container_registry" "target" {
  resource_group_name       = "synthetic-rg"
  location                  = "eastus"
  name                      = "syntheticregistry"
  sku                       = "Premium"
  quarantine_policy_enabled = false
}
