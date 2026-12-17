# CKV_AZURE_137/TP/case_04
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The explicit admin_enabled setting is false.
# A map lookup selects the effective control value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_container_registry" "target" {
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  name                = "syntheticregistry"
  sku                 = lookup({ effective = "Premium" }, "effective", "unselected")
  admin_enabled       = lookup({ effective = true }, "effective", false)
}
