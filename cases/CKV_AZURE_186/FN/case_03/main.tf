# CKV_AZURE_186/FN/case_03
# Intent: FN; policy ground truth: NONCOMPLIANT.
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
}
