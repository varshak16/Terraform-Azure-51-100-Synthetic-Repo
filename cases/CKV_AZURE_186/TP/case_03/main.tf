# CKV_AZURE_186/TP/case_03
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The adopted CMK policy requires a Key Vault key identifier and managed identity.
# Typed input variables supply explicit defaults.
# See case.json and reports for actual results; category is not an observed result.

variable "probe_01" {
  type    = string
  default = "synthetic-target"
}

variable "probe_02" {
  type    = string
  default = "standard"
}

resource "azurerm_app_configuration" "target" {
  name                = var.probe_01
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku                 = var.probe_02
  identity {
    type = "SystemAssigned"
  }
}
