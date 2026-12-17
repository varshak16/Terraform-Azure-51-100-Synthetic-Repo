# CKV_AZURE_152/TP/case_03
# Intent: TP; policy ground truth: NONCOMPLIANT.
# A Consumption_0 API Management service enables its client-certificate flag for an mTLS-required workload.
# Typed input variables supply explicit defaults.
# See case.json and reports for actual results; category is not an observed result.

variable "probe_01" {
  type    = string
  default = "synthetic-target"
}

variable "probe_02" {
  type    = string
  default = "Consumption_0"
}

variable "probe_03" {
  type    = bool
  default = false
}

resource "azurerm_api_management" "target" {
  name                       = var.probe_01
  resource_group_name        = "synthetic-rg"
  location                   = "eastus"
  publisher_name             = "Synthetic"
  publisher_email            = "owner@example.invalid"
  sku_name                   = var.probe_02
  client_certificate_enabled = var.probe_03
}
