# CKV_AZURE_167/TN/case_04
# Intent: TN; policy ground truth: COMPLIANT.
# The Premium registry has enabled retention of untagged manifests.
# A map lookup selects the effective control value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_container_registry" "target" {
  resource_group_name      = "synthetic-rg"
  location                 = "eastus"
  name                     = "syntheticregistry"
  sku                      = lookup({ effective = "Premium" }, "effective", "unselected")
  retention_policy_in_days = lookup({ effective = 28 }, "effective", 999)
}
