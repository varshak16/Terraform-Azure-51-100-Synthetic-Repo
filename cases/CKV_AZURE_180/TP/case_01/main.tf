# CKV_AZURE_180/TP/case_01
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The Kusto cluster uses a production SKU with an SLA.
# Direct literal declarations establish the baseline.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_kusto_cluster" "target" {
  name                = "synthetic-target"
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku {
    name     = "Dev(No SLA)_Standard_D11_v2"
    capacity = 1
  }
}
