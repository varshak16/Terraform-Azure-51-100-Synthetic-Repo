# CKV_AZURE_152/FP/case_04
# Intent: FP; policy ground truth: COMPLIANT.
# A Consumption_0 API Management service enables its client-certificate flag for an mTLS-required workload.
# jsonencode()/jsondecode() preserve the control value and its type.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_api_management" "target" {
  name                       = jsondecode(jsonencode("synthetic-target"))
  resource_group_name        = "synthetic-rg"
  location                   = "eastus"
  publisher_name             = "Synthetic"
  publisher_email            = "owner@example.invalid"
  sku_name                   = jsondecode(jsonencode("Consumption_0"))
  client_certificate_enabled = jsondecode(jsonencode(true))
}
