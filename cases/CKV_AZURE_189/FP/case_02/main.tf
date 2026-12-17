# CKV_AZURE_189/FP/case_02
# Intent: FP; policy ground truth: COMPLIANT.
# Key Vault public access is disabled or limited by a default-Deny ACL to the declared trusted source.
# A null scalar fallback or list concatenation preserves the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_key_vault" "target" {
  name                          = coalesce(null, "synthetic-target")
  resource_group_name           = "synthetic-rg"
  location                      = "eastus"
  tenant_id                     = "11111111-1111-1111-1111-111111111111"
  sku_name                      = "standard"
  public_network_access_enabled = coalesce(null, true)
  network_acls {
    default_action = coalesce(null, "Deny")
    bypass         = "None"
    ip_rules       = concat([], ["203.0.113.10/32"])
  }
}
