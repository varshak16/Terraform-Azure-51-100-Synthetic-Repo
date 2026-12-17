# CKV_AZURE_180/FN/case_01
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The Kusto cluster uses a production SKU with an SLA.
# A later object overrides an earlier value through merge().
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_kusto_cluster" "target" {
  name                = merge({ effective = null }, { effective = "synthetic-target" }).effective
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku {
    name     = merge({ effective = null }, { effective = "Dev(No SLA)_Standard_D11_v2" }).effective
    capacity = 1
  }
}
