# CKV_AZURE_166/FP/case_04
# Intent: FP; policy ground truth: COMPLIANT.
# The explicit quarantine_policy_enabled setting is true.
# jsonencode()/jsondecode() preserve the control value and its type.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_container_registry" "target" {
  resource_group_name       = "synthetic-rg"
  location                  = "eastus"
  name                      = "syntheticregistry"
  sku                       = jsondecode(jsonencode("Premium"))
  quarantine_policy_enabled = jsondecode(jsonencode(true))
}
