# CKV_AZURE_152/FN/case_02
# Intent: FN; policy ground truth: NONCOMPLIANT.
# A Consumption_0 API Management service enables its client-certificate flag for an mTLS-required workload.
# A null scalar fallback or list concatenation preserves the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_api_management" "target" {
  name                       = coalesce(null, "synthetic-target")
  resource_group_name        = "synthetic-rg"
  location                   = "eastus"
  publisher_name             = "Synthetic"
  publisher_email            = "owner@example.invalid"
  sku_name                   = coalesce(null, "Consumption_0")
  client_certificate_enabled = coalesce(null, false)
}
