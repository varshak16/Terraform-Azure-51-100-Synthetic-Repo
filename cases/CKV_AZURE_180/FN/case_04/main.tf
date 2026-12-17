# CKV_AZURE_180/FN/case_04
# Intent: FN; policy ground truth: NONCOMPLIANT.
# The Kusto cluster uses a production SKU with an SLA.
# jsonencode()/jsondecode() preserve the control value and its type.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_kusto_cluster" "target" {
  name                = jsondecode(jsonencode("synthetic-target"))
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku {
    name     = jsondecode(jsonencode("Dev(No SLA)_Standard_E2a_v4"))
    capacity = 1
  }
}
