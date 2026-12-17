# CKV_AZURE_152/FP/case_05
# Intent: FP; policy ground truth: COMPLIANT.
# A Consumption_0 API Management service enables its client-certificate flag for an mTLS-required workload.
# A singleton for-expression reconstructs the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_api_management" "target" {
  name                       = [for effective in ["synthetic-target"] : effective][0]
  resource_group_name        = "synthetic-rg"
  location                   = "eastus"
  publisher_name             = "Synthetic"
  publisher_email            = "owner@example.invalid"
  sku_name                   = [for effective in ["Consumption_0"] : effective][0]
  client_certificate_enabled = [for effective in [true] : effective][0]
}
