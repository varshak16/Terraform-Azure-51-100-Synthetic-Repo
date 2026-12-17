# CKV_AZURE_152/TP/case_05
# Intent: TP; policy ground truth: NONCOMPLIANT.
# A Consumption_0 API Management service enables its client-certificate flag for an mTLS-required workload.
# A known conditional selects the effective control value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_api_management" "target" {
  name                       = length(["selected"]) == 1 ? "synthetic-target" : "unselected"
  resource_group_name        = "synthetic-rg"
  location                   = "eastus"
  publisher_name             = "Synthetic"
  publisher_email            = "owner@example.invalid"
  sku_name                   = length(["selected"]) == 1 ? "Consumption_0" : "unselected"
  client_certificate_enabled = length(["selected"]) == 1 ? false : true
}
