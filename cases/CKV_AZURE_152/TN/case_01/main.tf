# CKV_AZURE_152/TN/case_01
# Intent: TN; policy ground truth: COMPLIANT.
# A Consumption_0 API Management service enables its client-certificate flag for an mTLS-required workload.
# Direct literal declarations establish the baseline.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_api_management" "target" {
  name                       = "synthetic-target"
  resource_group_name        = "synthetic-rg"
  location                   = "eastus"
  publisher_name             = "Synthetic"
  publisher_email            = "owner@example.invalid"
  sku_name                   = "Consumption_0"
  client_certificate_enabled = true
}
