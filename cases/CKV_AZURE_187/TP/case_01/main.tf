# CKV_AZURE_187/TP/case_01
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The explicit purge_protection_enabled setting is true.
# Direct literal declarations establish the baseline.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_app_configuration" "target" {
  name                     = "synthetic-target"
  resource_group_name      = "synthetic-rg"
  location                 = "eastus"
  sku                      = "standard"
  purge_protection_enabled = false
}
