# CKV_AZURE_187/TP/case_04
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The explicit purge_protection_enabled setting is true.
# A map lookup selects the effective control value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_app_configuration" "target" {
  name                     = lookup({ effective = "synthetic-target" }, "effective", "unselected")
  resource_group_name      = "synthetic-rg"
  location                 = "eastus"
  sku                      = lookup({ effective = "standard" }, "effective", "unselected")
  purge_protection_enabled = lookup({ effective = false }, "effective", true)
}
