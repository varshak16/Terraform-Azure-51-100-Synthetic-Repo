# CKV_AZURE_167/TP/case_03
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The Premium registry has enabled retention of untagged manifests.
# Typed input variables supply explicit defaults.
# See case.json and reports for actual results; category is not an observed result.

variable "probe_01" {
  type    = string
  default = "Premium"
}

resource "azurerm_container_registry" "target" {
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  name                = "syntheticregistry"
  sku                 = var.probe_01
}
