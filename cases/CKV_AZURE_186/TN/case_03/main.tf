# CKV_AZURE_186/TN/case_03
# Intent: TN; policy ground truth: COMPLIANT.
# The adopted CMK policy requires a Key Vault key identifier and managed identity.
# Typed input variables supply explicit defaults.
# See case.json and reports for actual results; category is not an observed result.

variable "probe_01" {
  type    = string
  default = "synthetic-target"
}

variable "probe_02" {
  type    = string
  default = "standard"
}

variable "probe_03" {
  type    = string
  default = "https://synthetic-fixture.vault.azure.net/keys/config-key/11111111111111111111111111111111"
}

resource "azurerm_app_configuration" "target" {
  name                = var.probe_01
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku                 = var.probe_02
  identity {
    type = "SystemAssigned"
  }
  encryption {
    key_vault_key_identifier = var.probe_03
  }
}
