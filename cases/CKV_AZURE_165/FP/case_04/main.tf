# CKV_AZURE_165/FP/case_04
# Intent: FP; policy ground truth: COMPLIANT.
# A Premium registry serving eastus and westus2 has a westus2 replica.
# jsonencode()/jsondecode() preserve the control value and its type.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_container_registry" "target" {
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  name                = "syntheticregistry"
  sku                 = jsondecode(jsonencode("Premium"))
  georeplications {
    location                = jsondecode(jsonencode("westus2"))
    zone_redundancy_enabled = true
  }
}
