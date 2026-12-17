# CKV_AZURE_137/TP/case_01
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The explicit admin_enabled setting is false.
# Direct literal declarations establish the baseline.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_container_registry" "target" {
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  name                = "syntheticregistry"
  sku                 = "Premium"
  admin_enabled       = true
}
