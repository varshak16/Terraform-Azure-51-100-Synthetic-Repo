# CKV_AZURE_167/TP/case_01
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The Premium registry has enabled retention of untagged manifests.
# Direct literal declarations establish the baseline.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_container_registry" "target" {
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  name                = "syntheticregistry"
  sku                 = "Premium"
  retention_policy {
    enabled = false
    days    = 7
  }
}
