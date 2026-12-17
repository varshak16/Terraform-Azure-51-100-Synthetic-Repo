# CKV_AZURE_180/TN/case_01
# Intent: TN; policy ground truth: COMPLIANT.
# The Kusto cluster uses a production SKU with an SLA.
# Direct literal declarations establish the baseline.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_kusto_cluster" "target" {
  name                = "synthetic-target"
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku {
    name     = "Standard_D13_v2"
    capacity = 2
  }
}
