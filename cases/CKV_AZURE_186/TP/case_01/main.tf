# CKV_AZURE_186/TP/case_01
# Intent: TP; policy ground truth: NONCOMPLIANT.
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
}
