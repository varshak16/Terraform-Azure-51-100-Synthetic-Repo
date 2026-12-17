# CKV_AZURE_165/TN/case_05
# Intent: TN; policy ground truth: COMPLIANT.
# A Premium registry serving eastus and westus2 has a westus2 replica.
# A known conditional selects the effective control value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_container_registry" "target" {
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  name                = "syntheticregistry"
  sku                 = length(["selected"]) == 1 ? "Premium" : "unselected"
  georeplications {
    location                = length(["selected"]) == 1 ? "westus2" : "unselected"
    zone_redundancy_enabled = true
  }
}
