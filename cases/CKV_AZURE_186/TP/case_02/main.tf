# CKV_AZURE_186/TP/case_02
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The adopted CMK policy requires a Key Vault key identifier and managed identity.
# Values are resolved through named locals.
# See case.json and reports for actual results; category is not an observed result.

locals {
  probe_01 = "synthetic-target"
  probe_02 = "standard"
}

resource "azurerm_app_configuration" "target" {
  name                = local.probe_01
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku                 = local.probe_02
  identity {
    type = "SystemAssigned"
  }
}
