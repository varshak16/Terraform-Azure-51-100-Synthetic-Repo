# CKV_AZURE_139/FN/case_01
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The explicit public_network_access_enabled setting is false.
# A later object overrides an earlier value through merge().
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_container_registry" "target" {
  resource_group_name           = "synthetic-rg"
  location                      = "eastus"
  name                          = "syntheticregistry"
  sku                           = merge({ effective = null }, { effective = "Premium" }).effective
  public_network_access_enabled = merge({ effective = false }, { effective = true }).effective
}
