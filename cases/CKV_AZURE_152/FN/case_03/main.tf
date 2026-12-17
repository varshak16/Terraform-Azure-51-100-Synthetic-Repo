# CKV_AZURE_152/FN/case_03
# Intent: FN; policy ground truth: NONCOMPLIANT.
# A Consumption_0 API Management service enables its client-certificate flag for an mTLS-required workload.
# try() falls back after indexing an empty tuple.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_api_management" "target" {
  name                       = try([][0], "synthetic-target")
  resource_group_name        = "synthetic-rg"
  location                   = "eastus"
  publisher_name             = "Synthetic"
  publisher_email            = "owner@example.invalid"
  sku_name                   = try([][0], "Consumption_0")
  client_certificate_enabled = try([][0], false)
}
