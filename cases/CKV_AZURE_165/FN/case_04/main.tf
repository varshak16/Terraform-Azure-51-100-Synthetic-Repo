# CKV_AZURE_165/FN/case_04
# Intent: FN; policy ground truth: NONCOMPLIANT.
# A Premium registry serving eastus and westus2 has a westus2 replica.
# jsonencode()/jsondecode() preserve the control value and its type.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_container_registry" "target" {
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  name                = "syntheticregistry"
  sku                 = jsondecode(jsonencode("Premium"))
}
