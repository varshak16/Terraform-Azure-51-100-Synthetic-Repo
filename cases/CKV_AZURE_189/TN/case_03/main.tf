# CKV_AZURE_189/TN/case_03
# Intent: TN; policy ground truth: COMPLIANT.
# Key Vault public access is disabled or limited by a default-Deny ACL to the declared trusted source.
# Typed input variables supply explicit defaults.
# See case.json and reports for actual results; category is not an observed result.

variable "probe_01" {
  type    = string
  default = "synthetic-target"
}

variable "probe_02" {
  type    = bool
  default = false
}

resource "azurerm_key_vault" "target" {
  name                          = var.probe_01
  resource_group_name           = "synthetic-rg"
  location                      = "eastus"
  tenant_id                     = "11111111-1111-1111-1111-111111111111"
  sku_name                      = "standard"
  public_network_access_enabled = var.probe_02
}
