# CKV_AZURE_158/TP/case_05
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The explicit public_network_access_enabled setting is false.
# A known conditional selects the effective control value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_databricks_workspace" "target" {
  name                = length(["selected"]) == 1 ? "synthetic-target" : "unselected"
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku                 = "premium"
  custom_parameters {
    no_public_ip = true
  }
  public_network_access_enabled = length(["selected"]) == 1 ? true : false
}
