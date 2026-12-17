# CKV_AZURE_158/FN/case_04
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The explicit public_network_access_enabled setting is false.
# jsonencode()/jsondecode() preserve the control value and its type.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_databricks_workspace" "target" {
  name                = jsondecode(jsonencode("synthetic-target"))
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku                 = "premium"
  custom_parameters {
    no_public_ip = true
  }
  public_network_access_enabled = jsondecode(jsonencode(true))
}
