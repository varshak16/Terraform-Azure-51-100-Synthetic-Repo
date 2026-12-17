# CKV_AZURE_186/TN/case_04
# Intent: TN; policy ground truth: COMPLIANT.
# The adopted CMK policy requires a Key Vault key identifier and managed identity.
# A map lookup selects the effective control value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_app_configuration" "target" {
  name                = lookup({ effective = "synthetic-target" }, "effective", "unselected")
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku                 = lookup({ effective = "standard" }, "effective", "unselected")
  identity {
    type = "SystemAssigned"
  }
  encryption {
    key_vault_key_identifier = lookup({ effective = "https://synthetic-fixture.vault.azure.net/keys/config-key/11111111111111111111111111111111" }, "effective", "unselected")
  }
}
