# CKV_AZURE_189/TP/case_04
# Intent: TP; policy ground truth: NONCOMPLIANT.
# Key Vault public access is disabled or limited by a default-Deny ACL to the declared trusted source.
# A map lookup selects the effective control value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_key_vault" "target" {
  name                          = lookup({ effective = "synthetic-target" }, "effective", "unselected")
  resource_group_name           = "synthetic-rg"
  location                      = "eastus"
  tenant_id                     = "11111111-1111-1111-1111-111111111111"
  sku_name                      = "standard"
  public_network_access_enabled = lookup({ effective = true }, "effective", false)
  network_acls {
    default_action = lookup({ effective = "Allow" }, "effective", "unselected")
    bypass         = "None"
    ip_rules       = lookup({ effective = ["203.0.113.10/32"] }, "effective", [])
  }
}
