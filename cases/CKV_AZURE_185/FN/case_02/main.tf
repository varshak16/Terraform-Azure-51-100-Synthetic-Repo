# CKV_AZURE_185/FN/case_02
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The App Configuration store explicitly disables public network access.
# A null scalar fallback or list concatenation preserves the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_app_configuration" "target" {
  name                  = coalesce(null, "synthetic-target")
  resource_group_name   = "synthetic-rg"
  location              = "eastus"
  sku                   = coalesce(null, "standard")
  public_network_access = coalesce(null, "Enabled")
}
