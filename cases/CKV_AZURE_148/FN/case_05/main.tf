# CKV_AZURE_148/FN/case_05
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The resource explicitly requires TLS 1.2 rather than TLS 1.0 or 1.1.
# A singleton for-expression reconstructs the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_redis_cache" "target" {
  name                = [for effective in ["synthetic-target"] : effective][0]
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  capacity            = 1
  family              = "C"
  sku_name            = "Standard"
  minimum_tls_version = [for effective in ["1.0"] : effective][0]
}
