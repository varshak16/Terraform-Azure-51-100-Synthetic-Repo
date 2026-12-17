# CKV_AZURE_166/FN/case_03
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The explicit quarantine_policy_enabled setting is true.
# try() falls back after indexing an empty tuple.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_container_registry" "target" {
  resource_group_name       = "synthetic-rg"
  location                  = "eastus"
  name                      = "syntheticregistry"
  sku                       = try([][0], "Premium")
  quarantine_policy_enabled = try([][0], false)
}
