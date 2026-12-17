# CKV_AZURE_184/FN/case_01
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The explicit local_auth_enabled setting is false.
# A later object overrides an earlier value through merge().
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_app_configuration" "target" {
  name                = merge({ effective = null }, { effective = "synthetic-target" }).effective
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku                 = merge({ effective = null }, { effective = "standard" }).effective
  local_auth_enabled  = merge({ effective = false }, { effective = true }).effective
}
