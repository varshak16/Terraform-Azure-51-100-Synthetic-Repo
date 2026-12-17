# CKV_AZURE_189/FN/case_05
# Intent: FN; policy ground truth: NONCOMPLIANT.
# Key Vault public access is disabled or limited by a default-Deny ACL to the declared trusted source.
# A singleton for-expression reconstructs the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_key_vault" "target" {
  name                          = [for effective in ["synthetic-target"] : effective][0]
  resource_group_name           = "synthetic-rg"
  location                      = "eastus"
  tenant_id                     = "11111111-1111-1111-1111-111111111111"
  sku_name                      = "standard"
  public_network_access_enabled = [for effective in [true] : effective][0]
  network_acls {
    default_action = [for effective in ["Allow"] : effective][0]
    bypass         = "None"
    ip_rules       = [for effective in [["203.0.113.10/32"]] : effective][0]
  }
}
