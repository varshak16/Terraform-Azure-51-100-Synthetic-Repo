# CKV_AZURE_180/FN/case_05
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The Kusto cluster uses a production SKU with an SLA.
# A singleton for-expression reconstructs the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_kusto_cluster" "target" {
  name                = [for effective in ["synthetic-target"] : effective][0]
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku {
    name     = [for effective in ["Dev(No SLA)_Standard_D11_v2"] : effective][0]
    capacity = 1
  }
}
