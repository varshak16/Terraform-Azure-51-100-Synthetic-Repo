# CKV_AZURE_134/FN/case_03
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The explicit public_network_access_enabled setting is false.
# try() falls back after indexing an empty tuple.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_cognitive_account" "target" {
  name                          = try([][0], "synthetic-target")
  resource_group_name           = "synthetic-rg"
  location                      = "eastus"
  kind                          = "CognitiveServices"
  sku_name                      = "S0"
  public_network_access_enabled = try([][0], true)
}
