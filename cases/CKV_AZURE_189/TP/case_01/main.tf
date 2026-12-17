# CKV_AZURE_189/TP/case_01
# Intent: TP; policy ground truth: NONCOMPLIANT.
# Key Vault public access is disabled or limited by a default-Deny ACL to the declared trusted source.
# Direct literal declarations establish the baseline.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_key_vault" "target" {
  name                          = "synthetic-target"
  resource_group_name           = "synthetic-rg"
  location                      = "eastus"
  tenant_id                     = "11111111-1111-1111-1111-111111111111"
  sku_name                      = "standard"
  public_network_access_enabled = true
}
