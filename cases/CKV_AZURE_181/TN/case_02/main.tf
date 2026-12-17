# CKV_AZURE_181/TN/case_02
# Intent: TN; policy ground truth: COMPLIANT.
# The resource declares a managed identity for the fixture's required identity-based integration.
# Values are resolved through named locals.
# See case.json and reports for actual results; category is not an observed result.

locals {
  probe_01 = "synthetic-target"
  probe_02 = "Standard_D13_v2"
  probe_03 = "SystemAssigned"
}

resource "azurerm_kusto_cluster" "target" {
  name                = local.probe_01
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku {
    name     = local.probe_02
    capacity = 2
  }
  identity {
    type = local.probe_03
  }
}
