# CKV_AZURE_167/FN/case_02
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The Premium registry has enabled retention of untagged manifests.
# A null scalar fallback or list concatenation preserves the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_container_registry" "target" {
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  name                = "syntheticregistry"
  sku                 = coalesce(null, "Premium")
  retention_policy {
    enabled = coalesce(null, false)
    days    = coalesce(null, 14)
  }
}
