# CKV_AZURE_158/TN/case_02
# Intent: TN; policy ground truth: COMPLIANT.
# The explicit public_network_access_enabled setting is false.
# Values are resolved through named locals.
# See case.json and reports for actual results; category is not an observed result.

locals {
  probe_01 = "synthetic-target"
  probe_02 = false
}

resource "azurerm_databricks_workspace" "target" {
  name                = local.probe_01
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku                 = "premium"
  custom_parameters {
    no_public_ip = true
  }
  public_network_access_enabled = local.probe_02
}
