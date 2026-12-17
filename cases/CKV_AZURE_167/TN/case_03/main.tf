# CKV_AZURE_167/TN/case_03
# Intent: TN; policy ground truth: COMPLIANT.
# The Premium registry has enabled retention of untagged manifests.
# Typed input variables supply explicit defaults.
# See case.json and reports for actual results; category is not an observed result.

variable "probe_01" {
  type    = string
  default = "Premium"
}

variable "probe_02" {
  type    = number
  default = 21
}

resource "azurerm_container_registry" "target" {
  resource_group_name      = "synthetic-rg"
  location                 = "eastus"
  name                     = "syntheticregistry"
  sku                      = var.probe_01
  retention_policy_in_days = var.probe_02
}
