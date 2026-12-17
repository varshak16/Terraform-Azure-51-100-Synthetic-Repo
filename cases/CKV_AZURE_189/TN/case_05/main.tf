# CKV_AZURE_189/TN/case_05
# Intent: TN; policy ground truth: COMPLIANT.
# Key Vault public access is disabled or limited by a default-Deny ACL to the declared trusted source.
# A known conditional selects the effective control value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_key_vault" "target" {
  name                          = length(["selected"]) == 1 ? "synthetic-target" : "unselected"
  resource_group_name           = "synthetic-rg"
  location                      = "eastus"
  tenant_id                     = "11111111-1111-1111-1111-111111111111"
  sku_name                      = "standard"
  public_network_access_enabled = length(["selected"]) == 1 ? false : true
}
