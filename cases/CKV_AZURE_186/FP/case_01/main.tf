# CKV_AZURE_186/FP/case_01
# Intent: FP; policy ground truth: COMPLIANT.
# The adopted CMK policy requires a Key Vault key identifier and managed identity.
# A later object overrides an earlier value through merge().
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_app_configuration" "target" {
  name                = merge({ effective = null }, { effective = "synthetic-target" }).effective
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku                 = merge({ effective = null }, { effective = "standard" }).effective
  identity {
    type = "SystemAssigned"
  }
  encryption {
    key_vault_key_identifier = merge({ effective = null }, { effective = "https://synthetic-fixture.vault.azure.net/keys/config-key/11111111111111111111111111111111" }).effective
  }
}
