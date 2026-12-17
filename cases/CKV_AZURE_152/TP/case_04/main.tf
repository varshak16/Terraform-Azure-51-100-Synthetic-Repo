# CKV_AZURE_152/TP/case_04
# Intent: TP; policy ground truth: NONCOMPLIANT.
# A Consumption_0 API Management service enables its client-certificate flag for an mTLS-required workload.
# A map lookup selects the effective control value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_api_management" "target" {
  name                       = lookup({ effective = "synthetic-target" }, "effective", "unselected")
  resource_group_name        = "synthetic-rg"
  location                   = "eastus"
  publisher_name             = "Synthetic"
  publisher_email            = "owner@example.invalid"
  sku_name                   = lookup({ effective = "Consumption_0" }, "effective", "unselected")
  client_certificate_enabled = lookup({ effective = false }, "effective", true)
}
