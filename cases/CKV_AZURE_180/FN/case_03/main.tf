# CKV_AZURE_180/FN/case_03
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The Kusto cluster uses a production SKU with an SLA.
# try() falls back after indexing an empty tuple.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_kusto_cluster" "target" {
  name                = try([][0], "synthetic-target")
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku {
    name     = try([][0], "Dev(No SLA)_Standard_D11_v2")
    capacity = 1
  }
}
