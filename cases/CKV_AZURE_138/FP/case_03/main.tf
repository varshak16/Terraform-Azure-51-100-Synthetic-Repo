# CKV_AZURE_138/FP/case_03
# Intent: FP; policy ground truth: COMPLIANT.
# The explicit anonymous_pull_enabled setting is false.
# try() falls back after indexing an empty tuple.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_container_registry" "target" {
  resource_group_name    = "synthetic-rg"
  location               = "eastus"
  name                   = "syntheticregistry"
  sku                    = try([][0], "Premium")
  anonymous_pull_enabled = try([][0], false)
}
