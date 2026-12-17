# CKV_AZURE_134/TP/case_04
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The explicit public_network_access_enabled setting is false.
# A map lookup selects the effective control value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_cognitive_account" "target" {
  name                          = lookup({ effective = "synthetic-target" }, "effective", "unselected")
  resource_group_name           = "synthetic-rg"
  location                      = "eastus"
  kind                          = "CognitiveServices"
  sku_name                      = "S0"
  public_network_access_enabled = lookup({ effective = true }, "effective", false)
}
