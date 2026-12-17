# CKV_AZURE_189/TP/case_03
# Intent: TP; policy ground truth: NONCOMPLIANT.
# Key Vault public access is disabled or limited by a default-Deny ACL to the declared trusted source.
# Typed input variables supply explicit defaults.
# See case.json and reports for actual results; category is not an observed result.

variable "probe_01" {
  type    = string
  default = "synthetic-target"
}

variable "probe_02" {
  type    = bool
  default = true
}

variable "probe_03" {
  type    = string
  default = "Allow"
}

variable "probe_04" {
  type    = list(string)
  default = ["203.0.113.10/32"]
}

resource "azurerm_key_vault" "target" {
  name                          = var.probe_01
  resource_group_name           = "synthetic-rg"
  location                      = "eastus"
  tenant_id                     = "11111111-1111-1111-1111-111111111111"
  sku_name                      = "standard"
  public_network_access_enabled = var.probe_02
  network_acls {
    default_action = var.probe_03
    bypass         = "None"
    ip_rules       = var.probe_04
  }
}
