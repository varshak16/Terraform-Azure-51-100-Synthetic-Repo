# CKV_AZURE_139/TN/case_01
# Intent: TN; policy ground truth: COMPLIANT.
# The explicit public_network_access_enabled setting is false.
# Direct literal declarations establish the baseline.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_container_registry" "target" {
  resource_group_name           = "synthetic-rg"
  location                      = "eastus"
  name                          = "syntheticregistry"
  sku                           = "Premium"
  public_network_access_enabled = false
}
