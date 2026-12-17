# CKV_AZURE_185/TP/case_03
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The App Configuration store explicitly disables public network access.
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
  type    = string
  default = "Enabled"
}

resource "azurerm_app_configuration" "target" {
  name                  = var.probe_01
  resource_group_name   = "synthetic-rg"
  location              = "eastus"
  sku                   = var.probe_02
  public_network_access = var.probe_03
}
