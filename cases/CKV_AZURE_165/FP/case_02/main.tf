# CKV_AZURE_165/FP/case_02
# Intent: FP; policy ground truth: COMPLIANT.
# A Premium registry serving eastus and westus2 has a westus2 replica.
# A null scalar fallback or list concatenation preserves the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_container_registry" "target" {
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  name                = "syntheticregistry"
  sku                 = coalesce(null, "Premium")
  georeplications {
    location                = coalesce(null, "westus2")
    zone_redundancy_enabled = true
  }
}
