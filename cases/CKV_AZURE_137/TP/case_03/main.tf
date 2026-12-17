# CKV_AZURE_137/TP/case_03
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The explicit admin_enabled setting is false.
# Typed input variables supply explicit defaults.
# See case.json and reports for actual results; category is not an observed result.

variable "probe_01" {
  type    = string
  default = "Premium"
}

variable "probe_02" {
  type    = bool
  default = true
}

resource "azurerm_container_registry" "target" {
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  name                = "syntheticregistry"
  sku                 = var.probe_01
  admin_enabled       = var.probe_02
}
