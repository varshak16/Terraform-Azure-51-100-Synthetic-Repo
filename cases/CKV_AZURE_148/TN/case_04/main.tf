# CKV_AZURE_148/TN/case_04
# Intent: TN; policy ground truth: COMPLIANT.
# The resource explicitly requires TLS 1.2 rather than TLS 1.0 or 1.1.
# A map lookup selects the effective control value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_redis_cache" "target" {
  name                = lookup({ effective = "synthetic-target" }, "effective", "unselected")
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  capacity            = 1
  family              = "C"
  sku_name            = "Standard"
  minimum_tls_version = lookup({ effective = "1.2" }, "effective", "unselected")
}
