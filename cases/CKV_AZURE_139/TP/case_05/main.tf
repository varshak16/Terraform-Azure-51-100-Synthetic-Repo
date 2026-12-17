# CKV_AZURE_139/TP/case_05
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The explicit public_network_access_enabled setting is false.
# A known conditional selects the effective control value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_container_registry" "target" {
  resource_group_name           = "synthetic-rg"
  location                      = "eastus"
  name                          = "syntheticregistry"
  sku                           = length(["selected"]) == 1 ? "Premium" : "unselected"
  public_network_access_enabled = length(["selected"]) == 1 ? true : false
}
