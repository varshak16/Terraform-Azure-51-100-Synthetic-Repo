# CKV_AZURE_186/TN/case_01
# Intent: TN; policy ground truth: COMPLIANT.
# The adopted CMK policy requires a Key Vault key identifier and managed identity.
# Direct literal declarations establish the baseline.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_app_configuration" "target" {
  name                = "synthetic-target"
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku                 = "standard"
  identity {
    type = "SystemAssigned"
  }
  encryption {
    key_vault_key_identifier = "https://synthetic-fixture.vault.azure.net/keys/config-key/11111111111111111111111111111111"
  }
}
