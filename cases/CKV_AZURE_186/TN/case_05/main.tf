# CKV_AZURE_186/TN/case_05
# Intent: TN; policy ground truth: COMPLIANT.
# The adopted CMK policy requires a Key Vault key identifier and managed identity.
# A known conditional selects the effective control value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_app_configuration" "target" {
  name                = length(["selected"]) == 1 ? "synthetic-target" : "unselected"
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku                 = length(["selected"]) == 1 ? "standard" : "unselected"
  identity {
    type = "SystemAssigned"
  }
  encryption {
    key_vault_key_identifier = length(["selected"]) == 1 ? "https://synthetic-fixture.vault.azure.net/keys/config-key/11111111111111111111111111111111" : "unselected"
  }
}
