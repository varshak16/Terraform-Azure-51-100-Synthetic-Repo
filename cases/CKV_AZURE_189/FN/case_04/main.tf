# CKV_AZURE_189/FN/case_04
# Intent: FN; policy ground truth: NONCOMPLIANT.
# Key Vault public access is disabled or limited by a default-Deny ACL to the declared trusted source.
# jsonencode()/jsondecode() preserve the control value and its type.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_key_vault" "target" {
  name                          = jsondecode(jsonencode("synthetic-target"))
  resource_group_name           = "synthetic-rg"
  location                      = "eastus"
  tenant_id                     = "11111111-1111-1111-1111-111111111111"
  sku_name                      = "standard"
  public_network_access_enabled = jsondecode(jsonencode(true))
  network_acls {
    default_action = jsondecode(jsonencode("Allow"))
    bypass         = "None"
    ip_rules       = jsondecode(jsonencode(["203.0.113.10/32"]))
  }
}
