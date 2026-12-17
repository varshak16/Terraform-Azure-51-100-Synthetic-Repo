# CKV_AZURE_137/FP/case_04
# Intent: FP; policy ground truth: COMPLIANT.
# The explicit admin_enabled setting is false.
# jsonencode()/jsondecode() preserve the control value and its type.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_container_registry" "target" {
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  name                = "syntheticregistry"
  sku                 = jsondecode(jsonencode("Premium"))
  admin_enabled       = jsondecode(jsonencode(false))
}
