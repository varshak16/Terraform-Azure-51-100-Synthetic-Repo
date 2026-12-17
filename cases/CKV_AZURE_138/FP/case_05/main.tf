# CKV_AZURE_138/FP/case_05
# Intent: FP; policy ground truth: COMPLIANT.
# The explicit anonymous_pull_enabled setting is false.
# A singleton for-expression reconstructs the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_container_registry" "target" {
  resource_group_name    = "synthetic-rg"
  location               = "eastus"
  name                   = "syntheticregistry"
  sku                    = [for effective in ["Premium"] : effective][0]
  anonymous_pull_enabled = [for effective in [false] : effective][0]
}
