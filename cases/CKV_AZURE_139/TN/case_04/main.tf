# CKV_AZURE_139/TN/case_04
# Intent: TN; policy ground truth: COMPLIANT.
# The explicit public_network_access_enabled setting is false.
# A map lookup selects the effective control value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_container_registry" "target" {
  resource_group_name           = "synthetic-rg"
  location                      = "eastus"
  name                          = "syntheticregistry"
  sku                           = lookup({ effective = "Premium" }, "effective", "unselected")
  public_network_access_enabled = lookup({ effective = false }, "effective", true)
}
