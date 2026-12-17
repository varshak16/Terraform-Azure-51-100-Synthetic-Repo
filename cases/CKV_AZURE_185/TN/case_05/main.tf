# CKV_AZURE_185/TN/case_05
# Intent: TN; policy ground truth: COMPLIANT.
# The App Configuration store explicitly disables public network access.
# A known conditional selects the effective control value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_app_configuration" "target" {
  name                  = length(["selected"]) == 1 ? "synthetic-target" : "unselected"
  resource_group_name   = "synthetic-rg"
  location              = "eastus"
  sku                   = length(["selected"]) == 1 ? "standard" : "unselected"
  public_network_access = length(["selected"]) == 1 ? "Disabled" : "unselected"
}
