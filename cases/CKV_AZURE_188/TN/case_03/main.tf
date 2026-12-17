# CKV_AZURE_188/TN/case_03
# Intent: TN; policy ground truth: COMPLIANT.
# The App Configuration store uses Standard under the adopted availability recommendation.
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
}
