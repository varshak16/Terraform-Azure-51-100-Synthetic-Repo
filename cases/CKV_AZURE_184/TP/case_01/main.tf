# CKV_AZURE_184/TP/case_01
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The explicit local_auth_enabled setting is false.
# Direct literal declarations establish the baseline.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_app_configuration" "target" {
  name                = "synthetic-target"
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku                 = "standard"
  local_auth_enabled  = true
}
