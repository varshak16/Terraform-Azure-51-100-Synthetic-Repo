# CKV_AZURE_180/FP/case_04
# Intent: FP; policy ground truth: COMPLIANT.
# The Kusto cluster uses a production SKU with an SLA.
# jsonencode()/jsondecode() preserve the control value and its type.
# See case.json and reports for actual results; category is not an observed result.

resource "azurerm_kusto_cluster" "target" {
  name                = jsondecode(jsonencode("synthetic-target"))
  resource_group_name = "synthetic-rg"
  location            = "eastus"
  sku {
    name     = jsondecode(jsonencode("Standard_D13_v2"))
    capacity = 2
  }
}
