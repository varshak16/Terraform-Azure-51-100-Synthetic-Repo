# CKV_AZURE_134/FN/case_02
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The explicit public_network_access_enabled setting is false.
# A null scalar fallback or list concatenation preserves the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_cognitive_account" "target" {
  name                          = coalesce(null, "synthetic-target")
  resource_group_name           = "synthetic-rg"
  location                      = "eastus"
  kind                          = "CognitiveServices"
  sku_name                      = "S0"
  public_network_access_enabled = coalesce(null, true)
}
