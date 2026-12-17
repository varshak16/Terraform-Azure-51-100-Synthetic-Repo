# CKV_AZURE_187/TN/case_05
# Intent: TN; policy ground truth: COMPLIANT.
# The explicit purge_protection_enabled setting is true.
# A known conditional selects the effective control value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_app_configuration" "target" {
  name                     = length(["selected"]) == 1 ? "synthetic-target" : "unselected"
  resource_group_name      = "synthetic-rg"
  location                 = "eastus"
  sku                      = length(["selected"]) == 1 ? "standard" : "unselected"
  purge_protection_enabled = length(["selected"]) == 1 ? true : false
}
