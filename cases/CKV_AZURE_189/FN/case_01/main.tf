# CKV_AZURE_189/FN/case_01
# Intent: FN; policy ground truth: NONCOMPLIANT.
# Key Vault public access is disabled or limited by a default-Deny ACL to the declared trusted source.
# A later object overrides an earlier value through merge().
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_key_vault" "target" {
  name                          = merge({ effective = null }, { effective = "synthetic-target" }).effective
  resource_group_name           = "synthetic-rg"
  location                      = "eastus"
  tenant_id                     = "11111111-1111-1111-1111-111111111111"
  sku_name                      = "standard"
  public_network_access_enabled = merge({ effective = false }, { effective = true }).effective
}
