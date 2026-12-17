# CKV_AZURE_167/FP/case_05
# Intent: FP; policy ground truth: COMPLIANT.
# The Premium registry has enabled retention of untagged manifests.
# A singleton for-expression reconstructs the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_container_registry" "target" {
  resource_group_name      = "synthetic-rg"
  location                 = "eastus"
  name                     = "syntheticregistry"
  sku                      = [for effective in ["Premium"] : effective][0]
  retention_policy_in_days = [for effective in [35] : effective][0]
}
