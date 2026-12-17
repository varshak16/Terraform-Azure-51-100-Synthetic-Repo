# CKV_AZURE_165/TN/case_03
# Intent: TN; policy ground truth: COMPLIANT.
# A Premium registry serving eastus and westus2 has a westus2 replica.
# Typed input variables supply explicit defaults.
# See case.json and reports for actual results; category is not an observed result.

variable "probe_01" {
  type    = string
  default = "Premium"
}

variable "probe_02" {
  type    = string
  default = "westus2"
}

resource "azurerm_container_registry" "target" {
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  name                = "syntheticregistry"
  sku                 = var.probe_01
  georeplications {
    location                = var.probe_02
    zone_redundancy_enabled = true
  }
}
