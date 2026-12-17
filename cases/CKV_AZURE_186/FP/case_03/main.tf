# CKV_AZURE_186/FP/case_03
# Intent: FP; policy ground truth: COMPLIANT.
# The adopted CMK policy requires a Key Vault key identifier and managed identity.
# try() falls back after indexing an empty tuple.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_app_configuration" "target" {
  name                = try([][0], "synthetic-target")
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku                 = try([][0], "standard")
  identity {
    type = "SystemAssigned"
  }
  encryption {
    key_vault_key_identifier = try([][0], "https://synthetic-fixture.vault.azure.net/keys/config-key/11111111111111111111111111111111")
  }
}
