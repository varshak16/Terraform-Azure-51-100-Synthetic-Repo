# CKV_AZURE_189/TN/case_02
# Intent: TN; policy ground truth: COMPLIANT.
# Key Vault public access is disabled or limited by a default-Deny ACL to the declared trusted source.
# Values are resolved through named locals.
# See case.json and reports for actual results; category is not an observed result.

locals {
  probe_01 = "synthetic-target"
  probe_02 = true
  probe_03 = "Deny"
  probe_04 = ["203.0.113.10/32"]
}

resource "azurerm_key_vault" "target" {
  name                          = local.probe_01
  resource_group_name           = "synthetic-rg"
  location                      = "eastus"
  tenant_id                     = "11111111-1111-1111-1111-111111111111"
  sku_name                      = "standard"
  public_network_access_enabled = local.probe_02
  network_acls {
    default_action = local.probe_03
    bypass         = "None"
    ip_rules       = local.probe_04
  }
}
