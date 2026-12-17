# CKV_AZURE_137/TP/case_05
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The explicit admin_enabled setting is false.
# A known conditional selects the effective control value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_container_registry" "target" {
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  name                = "syntheticregistry"
  sku                 = length(["selected"]) == 1 ? "Premium" : "unselected"
  admin_enabled       = length(["selected"]) == 1 ? true : false
}
