# CKV_AZURE_180/TP/case_05
# Intent: TP; policy ground truth: NONCOMPLIANT.
# The Kusto cluster uses a production SKU with an SLA.
# A known conditional selects the effective control value.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_kusto_cluster" "target" {
  name                = length(["selected"]) == 1 ? "synthetic-target" : "unselected"
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku {
    name     = length(["selected"]) == 1 ? "Dev(No SLA)_Standard_D11_v2" : "unselected"
    capacity = 1
  }
}
