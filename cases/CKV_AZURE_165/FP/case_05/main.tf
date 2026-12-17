# CKV_AZURE_165/FP/case_05
# Intent: FP; policy ground truth: COMPLIANT.
# A Premium registry serving eastus and westus2 has a westus2 replica.
# A singleton for-expression reconstructs the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_container_registry" "target" {
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  name                = "syntheticregistry"
  sku                 = [for effective in ["Premium"] : effective][0]
  georeplications {
    location                = [for effective in ["westus2"] : effective][0]
    zone_redundancy_enabled = true
  }
}
