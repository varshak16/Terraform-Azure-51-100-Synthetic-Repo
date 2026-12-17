# CKV_AZURE_185/TN/case_01
# Intent: TN; policy ground truth: COMPLIANT.
# The App Configuration store explicitly disables public network access.
# Direct literal declarations establish the baseline.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_app_configuration" "target" {
  name                  = "synthetic-target"
  resource_group_name   = "synthetic-rg"
  location              = "eastus"
  sku                   = "standard"
  public_network_access = "Disabled"
}
