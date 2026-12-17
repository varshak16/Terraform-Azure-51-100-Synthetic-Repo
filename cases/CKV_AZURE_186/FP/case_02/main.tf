# CKV_AZURE_186/FP/case_02
# Intent: FP; policy ground truth: COMPLIANT.
# The adopted CMK policy requires a Key Vault key identifier and managed identity.
# A null scalar fallback or list concatenation preserves the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_app_configuration" "target" {
  name                = coalesce(null, "synthetic-target")
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku                 = coalesce(null, "standard")
  identity {
    type = "SystemAssigned"
  }
  encryption {
    key_vault_key_identifier = coalesce(null, "https://synthetic-fixture.vault.azure.net/keys/config-key/11111111111111111111111111111111")
  }
}
