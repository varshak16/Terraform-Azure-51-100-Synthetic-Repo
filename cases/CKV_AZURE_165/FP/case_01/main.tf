# CKV_AZURE_165/FP/case_01
# Intent: FP; policy ground truth: COMPLIANT.
# A Premium registry serving eastus and westus2 has a westus2 replica.
# A later object overrides an earlier value through merge().
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_container_registry" "target" {
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  name                = "syntheticregistry"
  sku                 = merge({ effective = null }, { effective = "Premium" }).effective
  georeplications {
    location                = merge({ effective = null }, { effective = "westus2" }).effective
    zone_redundancy_enabled = true
  }
}
