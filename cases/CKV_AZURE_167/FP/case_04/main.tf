# CKV_AZURE_167/FP/case_04
# Intent: FP; policy ground truth: COMPLIANT.
# The Premium registry has enabled retention of untagged manifests.
# jsonencode()/jsondecode() preserve the control value and its type.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_container_registry" "target" {
  resource_group_name      = "synthetic-rg"
  location                 = "eastus"
  name                     = "syntheticregistry"
  sku                      = jsondecode(jsonencode("Premium"))
  retention_policy_in_days = jsondecode(jsonencode(28))
}
