# CKV_AZURE_165/FP/case_03
# Intent: FP; policy ground truth: COMPLIANT.
# A Premium registry serving eastus and westus2 has a westus2 replica.
# try() falls back after indexing an empty tuple.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_container_registry" "target" {
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  name                = "syntheticregistry"
  sku                 = try([][0], "Premium")
  georeplications {
    location                = try([][0], "westus2")
    zone_redundancy_enabled = true
  }
}
