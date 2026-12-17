# CKV_AZURE_152/TP/case_02
# Intent: TP; policy ground truth: NONCOMPLIANT.
# A Consumption_0 API Management service enables its client-certificate flag for an mTLS-required workload.
# Values are resolved through named locals.
# See case.json and reports for actual results; category is not an observed result.

locals {
  probe_01 = "synthetic-target"
  probe_02 = "Consumption_0"
  probe_03 = false
}

resource "azurerm_api_management" "target" {
  name                       = local.probe_01
  resource_group_name        = "synthetic-rg"
  location                   = "eastus"
  publisher_name             = "Synthetic"
  publisher_email            = "owner@example.invalid"
  sku_name                   = local.probe_02
  client_certificate_enabled = local.probe_03
}
