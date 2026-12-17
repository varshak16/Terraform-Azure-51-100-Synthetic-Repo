# CKV_AZURE_165/TN/case_04
# Intent: TN; policy ground truth: COMPLIANT.
# A Premium registry serving eastus and westus2 has a westus2 replica.
# A map lookup selects the effective control value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_container_registry" "target" {
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  name                = "syntheticregistry"
  sku                 = lookup({ effective = "Premium" }, "effective", "unselected")
  georeplications {
    location                = lookup({ effective = "westus2" }, "effective", "unselected")
    zone_redundancy_enabled = true
  }
}
