# CKV_AZURE_186/TN/case_02
# Intent: TN; policy ground truth: COMPLIANT.
# The adopted CMK policy requires a Key Vault key identifier and managed identity.
# Values are resolved through named locals.
# See case.json and reports for actual results; category is not an observed result.

locals {
  probe_01 = "synthetic-target"
  probe_02 = "standard"
  probe_03 = "https://synthetic-fixture.vault.azure.net/keys/config-key/11111111111111111111111111111111"
}

resource "azurerm_app_configuration" "target" {
  name                = local.probe_01
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku                 = local.probe_02
  identity {
    type = "SystemAssigned"
  }
  encryption {
    key_vault_key_identifier = local.probe_03
  }
}
