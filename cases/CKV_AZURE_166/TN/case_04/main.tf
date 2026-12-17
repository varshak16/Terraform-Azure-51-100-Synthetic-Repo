# CKV_AZURE_166/TN/case_04
# Intent: TN; policy ground truth: COMPLIANT.
# The explicit quarantine_policy_enabled setting is true.
# A map lookup selects the effective control value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_container_registry" "target" {
  resource_group_name       = "synthetic-rg"
  location                  = "eastus"
  name                      = "syntheticregistry"
  sku                       = lookup({ effective = "Premium" }, "effective", "unselected")
  quarantine_policy_enabled = lookup({ effective = true }, "effective", false)
}
