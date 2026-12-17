# CKV_AZURE_158/FN/case_05
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The explicit public_network_access_enabled setting is false.
# A singleton for-expression reconstructs the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_databricks_workspace" "target" {
  name                = [for effective in ["synthetic-target"] : effective][0]
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku                 = "premium"
  custom_parameters {
    no_public_ip = true
  }
  public_network_access_enabled = [for effective in [true] : effective][0]
}
