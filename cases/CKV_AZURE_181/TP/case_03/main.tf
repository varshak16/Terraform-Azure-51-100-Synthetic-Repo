# CKV_AZURE_181/TP/case_03
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The resource declares a managed identity for the fixture's required identity-based integration.
# Typed input variables supply explicit defaults.
# See case.json and reports for actual results; category is not an observed result.

variable "probe_01" {
  type    = string
  default = "synthetic-target"
}

variable "probe_02" {
  type    = string
  default = "Standard_D13_v2"
}

resource "azurerm_kusto_cluster" "target" {
  name                = var.probe_01
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku {
    name     = var.probe_02
    capacity = 2
  }
}
