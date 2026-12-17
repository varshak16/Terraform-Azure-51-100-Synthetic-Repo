# CKV_AZURE_165/TN/case_01
# Intent: TN; policy ground truth: COMPLIANT.
# A Premium registry serving eastus and westus2 has a westus2 replica.
# Direct literal declarations establish the baseline.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_container_registry" "target" {
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  name                = "syntheticregistry"
  sku                 = "Premium"
  georeplications {
    location                = "westus2"
    zone_redundancy_enabled = true
  }
}
