# CKV_AZURE_152/FN/case_01
# Intent: FN; policy ground truth: NONCOMPLIANT.
# A Consumption_0 API Management service enables its client-certificate flag for an mTLS-required workload.
# A later object overrides an earlier value through merge().
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_api_management" "target" {
  name                       = merge({ effective = null }, { effective = "synthetic-target" }).effective
  resource_group_name        = "synthetic-rg"
  location                   = "eastus"
  publisher_name             = "Synthetic"
  publisher_email            = "owner@example.invalid"
  sku_name                   = merge({ effective = null }, { effective = "Consumption_0" }).effective
  client_certificate_enabled = merge({ effective = true }, { effective = false }).effective
}
