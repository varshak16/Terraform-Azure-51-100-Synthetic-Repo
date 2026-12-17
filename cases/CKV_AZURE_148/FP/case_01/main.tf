# CKV_AZURE_148/FP/case_01
# Intent: FP; policy ground truth: COMPLIANT.
# The resource explicitly requires TLS 1.2 rather than TLS 1.0 or 1.1.
# A later object overrides an earlier value through merge().
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_redis_cache" "target" {
  name                = merge({ effective = null }, { effective = "synthetic-target" }).effective
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  capacity            = 1
  family              = "C"
  sku_name            = "Standard"
  minimum_tls_version = merge({ effective = null }, { effective = "1.2" }).effective
}
