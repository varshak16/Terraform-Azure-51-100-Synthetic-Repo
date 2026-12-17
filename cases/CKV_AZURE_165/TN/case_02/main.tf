# CKV_AZURE_165/TN/case_02
# Intent: TN; policy ground truth: COMPLIANT.
# A Premium registry serving eastus and westus2 has a westus2 replica.
# Values are resolved through named locals.
# See case.json and reports for actual results; category is not an observed result.

locals {
  probe_01 = "Premium"
  probe_02 = "westus2"
}

resource "azurerm_container_registry" "target" {
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  name                = "syntheticregistry"
  sku                 = local.probe_01
  georeplications {
    location                = local.probe_02
    zone_redundancy_enabled = true
  }
}
