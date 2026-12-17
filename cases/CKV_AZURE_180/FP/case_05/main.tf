# CKV_AZURE_180/FP/case_05
# Intent: FP; policy ground truth: COMPLIANT.
# The Kusto cluster uses a production SKU with an SLA.
# A singleton for-expression reconstructs the effective value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_kusto_cluster" "target" {
  name                = [for effective in ["synthetic-target"] : effective][0]
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku {
    name     = [for effective in ["Standard_D13_v2"] : effective][0]
    capacity = 2
  }
}
