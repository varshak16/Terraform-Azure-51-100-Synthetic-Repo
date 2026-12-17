# CKV_AZURE_139/FN/case_02
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The explicit public_network_access_enabled setting is false.
# A null scalar fallback or list concatenation preserves the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_container_registry" "target" {
  resource_group_name           = "synthetic-rg"
  location                      = "eastus"
  name                          = "syntheticregistry"
  sku                           = coalesce(null, "Premium")
  public_network_access_enabled = coalesce(null, true)
}
