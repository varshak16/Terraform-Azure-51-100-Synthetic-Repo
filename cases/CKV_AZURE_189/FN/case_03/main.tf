# CKV_AZURE_189/FN/case_03
# Intent: FN; policy ground truth: NONCOMPLIANT.
# Key Vault public access is disabled or limited by a default-Deny ACL to the declared trusted source.
# try() falls back after indexing an empty tuple.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_key_vault" "target" {
  name                          = try([][0], "synthetic-target")
  resource_group_name           = "synthetic-rg"
  location                      = "eastus"
  tenant_id                     = "11111111-1111-1111-1111-111111111111"
  sku_name                      = "standard"
  public_network_access_enabled = try([][0], true)
  network_acls {
    default_action = try([][0], "Allow")
    bypass         = "None"
    ip_rules       = try([][0], ["203.0.113.10/32"])
  }
}
