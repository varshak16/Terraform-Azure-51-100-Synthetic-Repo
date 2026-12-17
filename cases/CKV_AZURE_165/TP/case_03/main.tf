# CKV_AZURE_165/TP/case_03
# Intent: TP; policy ground truth: NONCOMPLIANT.
# A Premium registry serving eastus and westus2 has a westus2 replica.
# Typed input variables supply explicit defaults.
# See case.json and reports for actual results; category is not an observed result.

variable "probe_01" {
  type    = string
  default = "Premium"
}

resource "azurerm_container_registry" "target" {
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  name                = "syntheticregistry"
  sku                 = var.probe_01
}
