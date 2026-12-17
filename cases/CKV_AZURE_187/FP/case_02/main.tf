# CKV_AZURE_187/FP/case_02
# Intent: FP; policy ground truth: COMPLIANT.
# The explicit purge_protection_enabled setting is true.
# A null scalar fallback or list concatenation preserves the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_app_configuration" "target" {
  name                     = coalesce(null, "synthetic-target")
  resource_group_name      = "synthetic-rg"
  location                 = "eastus"
  sku                      = coalesce(null, "standard")
  purge_protection_enabled = coalesce(null, true)
}
