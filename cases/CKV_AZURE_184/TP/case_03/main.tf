# CKV_AZURE_184/TP/case_03
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The explicit local_auth_enabled setting is false.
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

variable "probe_03" {
  type    = bool
  default = true
}

resource "azurerm_app_configuration" "target" {
  name                = var.probe_01
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku                 = var.probe_02
  local_auth_enabled  = var.probe_03
}
